import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:saiyome/services/purchase_decision_report_service.dart';
import 'package:saiyome/services/purchase_decision_service.dart';

class MonthlyReportPage extends StatefulWidget {
  final VoidCallback? onTapDetail;
  final DateTime periodStart;
  final DateTime periodEnd;

  const MonthlyReportPage({
    super.key,
    required this.periodStart,
    required this.periodEnd,
    this.onTapDetail,
  });

  @override
  State<MonthlyReportPage> createState() => _MonthlyReportPageState();

  static String yen(int value) {
    final sign = value < 0 ? '-' : '';
    final abs = value.abs();
    final text = abs.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => ',',
    );
    return '$sign$text円';
  }
}

class _MonthlyReportListBundle {
  final List<Map<String, dynamic>> reports;
  final Map<String, dynamic>? profile;

  const _MonthlyReportListBundle({
    required this.reports,
    required this.profile,
  });
}

class _MonthlyReportPageState extends State<MonthlyReportPage> {
  Future<_MonthlyReportListBundle>? _pageFuture;
  int _currentReportIndex = 0;
  int? _selectedCategoryIndex;
  String? _languageOverride; // 'ja' or 'en'

  @override
  void initState() {
    super.initState();
    _loadLanguagePreference();
    _setupFuture();
  }

  Future<void> _loadLanguagePreference() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _languageOverride = prefs.getString('app_language');
    });
  }

  String _currentLang() {
    if (_languageOverride != null) return _languageOverride!;
    final device = Localizations.localeOf(context).languageCode;
    return device == 'ja' ? 'ja' : 'en';
  }

  String _t(String ja, String en) {
    return _currentLang() == 'ja' ? ja : en;
  }

  String _formatMoney(int value) {
    if (_currentLang() == 'ja') {
      return MonthlyReportPage.yen(value);
    }
    final dollars = value / 100.0;
    return '\$${dollars.toStringAsFixed(2)}';
  }

  Color _getCategoryColor(int index) {
    const colors = [
      Colors.red,
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
      Colors.pink,
      Colors.indigo,
    ];
    return colors[index % colors.length];
  }

  @override
  void didUpdateWidget(covariant MonthlyReportPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.periodStart != widget.periodStart ||
        oldWidget.periodEnd != widget.periodEnd) {
      _currentReportIndex = 0;
      _selectedCategoryIndex = null;
      _setupFuture();
    }
  }

  void _setupFuture() {
    _pageFuture = _loadPageData();
  }

  Future<_MonthlyReportListBundle> _loadPageData() async {
    final userId = Supabase.instance.client.auth.currentUser?.id;

    List<Map<String, dynamic>> reports = const [];
    Map<String, dynamic>? profile;

    if (userId != null) {
      final reportsResponse = await Supabase.instance.client
          .from('monthly_reports')
          .select(
            'period_start, period_end, total_budget, total_spent, remaining_amount, summary_text, advice_text, badges_json, rank_json, category_json',
          )
          .eq('user_id', userId)
          .order('period_start', ascending: false);

      reports = (reportsResponse as List)
          .map((item) => Map<String, dynamic>.from(item as Map))
          .toList();

      final profileResponse = await Supabase.instance.client
          .from('profiles')
          .select('current_title, current_title_reason, current_title_rarity')
          .eq('id', userId)
          .maybeSingle();
      if (profileResponse != null) {
        profile = Map<String, dynamic>.from(profileResponse);
      }
    }

    return _MonthlyReportListBundle(reports: reports, profile: profile);
  }

  void _goToPreviousPeriod(int reportCount) {
    if (_currentReportIndex + 1 >= reportCount) return;
    setState(() {
      _currentReportIndex += 1;
      _selectedCategoryIndex = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<_MonthlyReportListBundle>(
      future: _pageFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return _buildLoading(context);
        }

        if (snapshot.hasError) {
          return _buildError(context, snapshot.error.toString());
        }

        final bundle = snapshot.data;
        final reports = bundle?.reports ?? const <Map<String, dynamic>>[];
        final profile = bundle?.profile;
        if (reports.isEmpty) {
          return _buildEmpty(context, isViewingLatest: true, reportCount: 0);
        }

        final safeIndex = _currentReportIndex.clamp(0, reports.length - 1);
        final report = reports[safeIndex];
        final isViewingLatest = safeIndex == 0;

        final totalBudget = (report['total_budget'] as num?)?.toInt() ?? 0;
        final currentTitle = ((profile?['current_title'] as String?) ?? '')
            .trim();
        final currentTitleReason =
            ((profile?['current_title_reason'] as String?) ?? '').trim();
        final currentTitleRarity =
            ((profile?['current_title_rarity'] as String?) ?? 'common').trim();
        final totalSpent = (report['total_spent'] as num?)?.toInt() ?? 0;
        final remaining = (report['remaining_amount'] as num?)?.toInt() ?? 0;
        final achievementRate = totalBudget > 0
            ? (totalSpent / totalBudget).clamp(0, 1).toDouble()
            : 0.0;
        final summaryComment =
            (report['summary_text'] as String?)?.trim().isNotEmpty == true
            ? report['summary_text'] as String
            : _t('まだ月のレポートがありません。', 'No monthly report yet.');
        final adviceText = ((report['advice_text'] as String?) ?? '').trim();
        final badges = ((report['badges_json'] as List?) ?? const [])
            .whereType<Map>()
            .map((item) => Map<String, dynamic>.from(item))
            .toList();
        final categories = ((report['category_json'] as List?) ?? const [])
            .whereType<Map>()
            .map((item) => Map<String, dynamic>.from(item))
            .toList();
        final rank = report['rank_json'] is Map
            ? Map<String, dynamic>.from(report['rank_json'] as Map)
            : <String, dynamic>{};

        return _buildContent(
          context,
          title: _t('月のレポート', 'Monthly report'),
          periodText: _resolvedPeriodText(report),
          reportPeriodStart: report['period_start'] as String?,
          reportPeriodEnd: report['period_end'] as String?,
          totalBudget: totalBudget,
          totalSpent: totalSpent,
          remaining: remaining,
          achievementRate: achievementRate,
          isViewingLatest: isViewingLatest,
          reportCount: reports.length,
          currentTitle: currentTitle,
          currentTitleReason: currentTitleReason,
          currentTitleRarity: currentTitleRarity,
          adviceText: adviceText,
          summaryComment: summaryComment,
          rank: rank,
          badges: badges,
          categories: categories,
        );
      },
    );
  }

  String _resolvedPeriodText(Map<String, dynamic> report) {
    final rawStart = report['period_start'] as String?;
    final rawEnd = report['period_end'] as String?;
    if (rawStart == null || rawEnd == null) return '';

    final start = DateTime.tryParse(rawStart)?.toLocal();
    final end = DateTime.tryParse(rawEnd)?.toLocal();
    if (start == null || end == null) return '';

    return '${start.month}/${start.day} 〜 ${end.month}/${end.day}';
  }

  Widget _buildLoading(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(_t('月レポート', 'Monthly report'))),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFFF0EAE5)),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x08000000),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    _t('月のレポートを読み込み中...', 'Loading monthly report...'),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildError(BuildContext context, String error) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(_t('月レポート', 'Monthly report'))),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFFF0EAE5)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _t(
                    '月のレポートを表示できませんでした',
                    'Could not display the monthly report',
                  ),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  error,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.black54,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmpty(
    BuildContext context, {
    required bool isViewingLatest,
    required int reportCount,
  }) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(_t('月レポート', 'Monthly report'))),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFFF0EAE5)),
            ),
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 96),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _t('月のレポート', 'Monthly report'),
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      if (!isViewingLatest) ...[
                        const SizedBox(height: 6),
                        Text(
                          _t('過去の期間を表示中', 'Viewing a past period'),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: Colors.black54,
                          ),
                        ),
                      ],
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          OutlinedButton.icon(
                            onPressed: reportCount > 0
                                ? () => _goToPreviousPeriod(reportCount)
                                : null,
                            icon: const Icon(Icons.chevron_left_rounded),
                            label: Text(_t('前の期間', 'Previous period')),
                          ),
                          if (!isViewingLatest) ...[
                            const SizedBox(width: 8),
                            OutlinedButton.icon(
                              onPressed: () {
                                setState(() {
                                  _currentReportIndex = 0;
                                });
                              },
                              icon: const Icon(Icons.restart_alt_rounded),
                              label: Text(_t('最新に戻る', 'Back to latest')),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _t(
                          'この期間の月レポートはまだ作成されていません。',
                          'A monthly report has not been created for this period yet.',
                        ),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: Colors.black54,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context, {
    required String title,
    required String periodText,
    required String? reportPeriodStart,
    required String? reportPeriodEnd,
    required int totalBudget,
    required int totalSpent,
    required int remaining,
    required double achievementRate,
    required bool isViewingLatest,
    required int reportCount,
    required String currentTitle,
    required String currentTitleReason,
    required String currentTitleRarity,
    required String adviceText,
    required String summaryComment,
    required Map<String, dynamic> rank,
    required List<Map<String, dynamic>> badges,
    required List<Map<String, dynamic>> categories,
  }) {
    final theme = Theme.of(context);
    final isOver = remaining < 0;
    final rankLabel = ((rank['rank_label'] as String?) ?? '').trim();
    final currentStreak = (rank['current_streak'] as num?)?.toInt() ?? 0;
    final bestStreak = (rank['best_streak'] as num?)?.toInt() ?? 0;
    final achievedCount = (rank['achieved_count'] as num?)?.toInt() ?? 0;
    final totalCount = (rank['total_count'] as num?)?.toInt() ?? 0;
    final hasTitle = currentTitle.isNotEmpty;
    final hasAdvice = adviceText.isNotEmpty;

    return Scaffold(
      appBar: AppBar(title: Text(_t('月レポート', 'Monthly report'))),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFFF0EAE5)),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x08000000),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF7F1EB),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(Icons.bar_chart_rounded, size: 22),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          if (periodText.isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Text(
                              periodText,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    OutlinedButton.icon(
                      onPressed: () => _goToPreviousPeriod(reportCount),
                      icon: const Icon(Icons.chevron_left_rounded),
                      label: Text(_t('前の期間', 'Previous period')),
                    ),
                    if (!isViewingLatest) ...[
                      const SizedBox(width: 8),
                      OutlinedButton.icon(
                        onPressed: () {
                          setState(() {
                            _currentReportIndex = 0;
                            _selectedCategoryIndex = null;
                          });
                        },
                        icon: const Icon(Icons.restart_alt_rounded),
                        label: Text(_t('最新に戻る', 'Back to latest')),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 12),
                if (hasTitle) ...[
                  _TitleCard(
                    title: currentTitle,
                    reason: currentTitleReason,
                    rarity: currentTitleRarity,
                    languageCode: _currentLang(),
                  ),
                  const SizedBox(height: 12),
                ],
                Row(
                  children: [
                    Expanded(
                      child: _MetricCard(
                        label: _t('予算', 'Budget'),
                        value: _formatMoney(totalBudget),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _MetricCard(
                        label: _t('支出', 'Spent'),
                        value: _formatMoney(totalSpent),
                      ),
                    ),
                  ],
                ),
                if (rankLabel.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  _RankCard(
                    rankLabel: rankLabel,
                    currentStreak: currentStreak,
                    bestStreak: bestStreak,
                    achievedCount: achievedCount,
                    totalCount: totalCount,
                    languageCode: _currentLang(),
                  ),
                ],
                const SizedBox(height: 10),
                _RemainingCard(
                  remaining: remaining,
                  isOver: isOver,
                  formatMoney: _formatMoney,
                  languageCode: _currentLang(),
                ),
                _PurchaseDecisionSection(
                  key: ValueKey(
                    '$reportPeriodStart/$reportPeriodEnd/${_currentLang()}',
                  ),
                  periodStart: reportPeriodStart,
                  periodEnd: reportPeriodEnd,
                  languageCode: _currentLang(),
                  formatMoney: _formatMoney,
                ),
                if (categories.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Text(
                    _t('カテゴリ内訳', 'Category breakdown'),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.black54,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 190,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        PieChart(
                          PieChartData(
                            pieTouchData: PieTouchData(
                              touchCallback: (event, response) {
                                if (event is! FlTapUpEvent) return;
                                final touchedSection = response?.touchedSection;
                                if (touchedSection == null) return;

                                final touchedIndex =
                                    touchedSection.touchedSectionIndex;
                                if (touchedIndex < 0 ||
                                    touchedIndex >= categories.length)
                                  return;

                                setState(() {
                                  _selectedCategoryIndex =
                                      _selectedCategoryIndex == touchedIndex
                                      ? null
                                      : touchedIndex;
                                });
                              },
                            ),
                            sectionsSpace: 3,
                            centerSpaceRadius: 54,
                            startDegreeOffset: -90,
                            sections: categories.map((category) {
                              final sectionIndex = categories.indexOf(category);
                              final isSelected =
                                  _selectedCategoryIndex == sectionIndex;
                              final amount =
                                  (category['amount'] as num?)?.toDouble() ?? 0;
                              final ratio =
                                  (category['ratio'] as num?)?.toInt() ?? 0;
                              final colorIndex =
                                  (category['color_index'] as num?)?.toInt() ??
                                  0;

                              return PieChartSectionData(
                                value: amount <= 0 ? 0.01 : amount,
                                color: _getCategoryColor(colorIndex),
                                title: ratio >= 8 || isSelected
                                    ? '$ratio%'
                                    : '',
                                radius: isSelected ? 52 : 42,
                                titleStyle: theme.textTheme.bodySmall?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              _t('今月の支出', 'Spent'),
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: Colors.black54,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _formatMoney(totalSpent),
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w900,
                                letterSpacing: -0.4,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Column(
                    children: categories.asMap().entries.map((entry) {
                      final index = entry.key;
                      final category = entry.value;
                      final name = ((category['name'] as String?) ?? '').trim();
                      final amount = (category['amount'] as num?)?.toInt() ?? 0;
                      final ratio = (category['ratio'] as num?)?.toInt() ?? 0;
                      final colorIndex =
                          (category['color_index'] as num?)?.toInt() ?? 0;
                      final color = _getCategoryColor(colorIndex);
                      final isSelected = _selectedCategoryIndex == index;
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Material(
                          color: isSelected
                              ? const Color(0xFFFFF8F4)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(14),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: () {
                              setState(() {
                                _selectedCategoryIndex = isSelected
                                    ? null
                                    : index;
                              });
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 8,
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  AnimatedContainer(
                                    duration: const Duration(milliseconds: 180),
                                    width: isSelected ? 14 : 10,
                                    height: isSelected ? 14 : 10,
                                    decoration: BoxDecoration(
                                      color: color,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      name.isEmpty
                                          ? _t('未分類', 'Uncategorized')
                                          : name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: theme.textTheme.bodyMedium
                                          ?.copyWith(
                                            fontWeight: isSelected
                                                ? FontWeight.w800
                                                : FontWeight.w600,
                                          ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '$ratio%',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: isSelected
                                          ? Colors.black87
                                          : Colors.black54,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  SizedBox(
                                    width: 88,
                                    child: Text(
                                      _formatMoney(amount),
                                      textAlign: TextAlign.right,
                                      style: theme.textTheme.bodyMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.w900,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
                if (badges.isNotEmpty) ...[
                  Text(
                    _t('今月のバッヂ', 'This month’s badges'),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.black54,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: badges
                        .map(
                          (badge) => _BadgeChip(
                            title:
                                (badge['title'] as String?)
                                        ?.trim()
                                        .isNotEmpty ==
                                    true
                                ? badge['title'] as String
                                : _t('バッヂ', 'Badge'),
                            rarity: ((badge['rarity'] as String?) ?? 'common')
                                .trim(),
                            onTap: () {
                              final title =
                                  (badge['title'] as String?)
                                          ?.trim()
                                          .isNotEmpty ==
                                      true
                                  ? badge['title'] as String
                                  : _t('バッヂ', 'Badge');
                              final description =
                                  ((badge['description'] as String?) ?? '')
                                      .trim();
                              final reason =
                                  ((badge['reason'] as String?) ?? '').trim();

                              showDialog<void>(
                                context: context,
                                builder: (dialogContext) {
                                  final dialogTheme = Theme.of(dialogContext);
                                  return AlertDialog(
                                    title: Text(title),
                                    content: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        if (description.isNotEmpty)
                                          Text(
                                            description,
                                            style: dialogTheme
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                  fontWeight: FontWeight.w700,
                                                ),
                                          ),
                                        if (description.isNotEmpty &&
                                            reason.isNotEmpty)
                                          const SizedBox(height: 10),
                                        if (reason.isNotEmpty)
                                          Text(
                                            reason,
                                            style: dialogTheme
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(height: 1.5),
                                          ),
                                        if (description.isEmpty &&
                                            reason.isEmpty)
                                          Text(
                                            _t(
                                              'このバッヂの詳細はまだありません。',
                                              'No details are available for this badge yet.',
                                            ),
                                            style: dialogTheme
                                                .textTheme
                                                .bodyMedium,
                                          ),
                                      ],
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.of(dialogContext).pop(),
                                        child: Text(_t('閉じる', 'Close')),
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 16),
                ],
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF8F4),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _t('今月のまとめ', 'Monthly summary'),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.black54,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (hasAdvice) ...[
                        Text(
                          adviceText,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            height: 1.65,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                      Text(
                        summaryComment,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          height: 1.65,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: IgnorePointer(
                    child: Image.asset(
                      'assets/images/usually.png',
                      width: 92,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                if (widget.onTapDetail != null) ...[
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: OutlinedButton(
                      onPressed: widget.onTapDetail,
                      child: Text(_t('月のレポートを見る', 'View monthly report')),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PurchaseDecisionSection extends StatefulWidget {
  final String? periodStart;
  final String? periodEnd;
  final String languageCode;
  final String Function(int value) formatMoney;

  const _PurchaseDecisionSection({
    super.key,
    required this.periodStart,
    required this.periodEnd,
    required this.languageCode,
    required this.formatMoney,
  });

  @override
  State<_PurchaseDecisionSection> createState() =>
      _PurchaseDecisionSectionState();
}

class _PurchaseDecisionSectionState extends State<_PurchaseDecisionSection> {
  late final Future<PurchaseDecisionReportSummary?> _summaryFuture =
      _loadSummary();

  Future<PurchaseDecisionReportSummary?> _loadSummary() async {
    final start = DateTime.tryParse(widget.periodStart ?? '')?.toLocal();
    final end = DateTime.tryParse(widget.periodEnd ?? '')?.toLocal();
    if (start == null || end == null) return null;
    return PurchaseDecisionReportService.load(
      periodStart: start,
      periodEnd: end,
      currencyCode: PurchaseDecisionService.currencyCodeForLanguage(
        widget.languageCode,
      ),
    );
  }

  String _t(String ja, String en) => widget.languageCode == 'ja' ? ja : en;

  String _formatSkippedDate(DateTime date) {
    if (widget.languageCode == 'ja') {
      return '${date.month}月${date.day}日に見送り';
    }
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return 'Skipped ${months[date.month - 1]} ${date.day}';
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<PurchaseDecisionReportSummary?>(
      future: _summaryFuture,
      builder: (context, snapshot) {
        final summary = snapshot.data;
        if (summary == null || !summary.hasDecisions) {
          return const SizedBox.shrink();
        }

        final theme = Theme.of(context);
        final largest = summary.largestSkippedPurchase;
        final rawName = largest?.itemName?.trim() ?? '';
        final itemName = rawName.isEmpty
            ? _t('商品名なし', 'Unnamed item')
            : rawName;

        return Padding(
          padding: const EdgeInsets.only(top: 16),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF8F4),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.shopping_bag_outlined, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      _t('購入判断', 'Purchase decisions'),
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${summary.totalDecisionCount}${_t('回', '')}',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 3),
                      child: Text(
                        _t('買う前に検討', 'considered before buying'),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.black54,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _DecisionCount(
                        count: summary.purchasedCount,
                        label: _t('購入', 'Bought'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _DecisionCount(
                        count: summary.skippedCount,
                        label: _t('見送り', 'Skipped'),
                      ),
                    ),
                  ],
                ),
                if (summary.hasSkippedAmount) ...[
                  const SizedBox(height: 14),
                  Text(
                    widget.formatMoney(summary.skippedAmount),
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    _t('購入を見送った金額', 'Amount of purchases skipped'),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.black54,
                    ),
                  ),
                ],
                if (largest != null) ...[
                  const SizedBox(height: 16),
                  const Divider(height: 1),
                  const SizedBox(height: 14),
                  Text(
                    _t('今月いちばん大きな見送り', 'Biggest purchase skipped'),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.black54,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    itemName,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    widget.formatMoney(largest.amount),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _formatSkippedDate(largest.createdAt),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.black54,
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class _DecisionCount extends StatelessWidget {
  final int count;
  final String label;

  const _DecisionCount({required this.count, required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Text(
            '$count',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: Colors.black54,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String label;
  final String value;

  const _MetricCard({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF7F4),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(color: Colors.black54),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _RemainingCard extends StatelessWidget {
  final int remaining;
  final bool isOver;
  final String Function(int value) formatMoney;
  final String languageCode;

  const _RemainingCard({
    required this.remaining,
    required this.isOver,
    required this.formatMoney,
    required this.languageCode,
  });

  String _t(String ja, String en) {
    return languageCode == 'ja' ? ja : en;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isOver ? const Color(0xFFFFF0F0) : const Color(0xFFF3FBF4),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(
            isOver ? Icons.warning_amber_rounded : Icons.check_circle_outline,
            size: 22,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              isOver ? _t('予算オーバー', 'Over budget') : _t('残り予算', 'Remaining'),
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Text(
            formatMoney(remaining),
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _BadgeChip extends StatelessWidget {
  final String title;
  final String rarity;
  final VoidCallback onTap;

  const _BadgeChip({
    required this.title,
    required this.rarity,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Color backgroundColor;
    Color textColor;
    IconData icon;

    switch (rarity.toLowerCase()) {
      case 'epic':
        backgroundColor = const Color(0xFFF4ECFF);
        textColor = const Color(0xFF7A4DCC);
        icon = Icons.auto_awesome;
        break;
      case 'rare':
        backgroundColor = const Color(0xFFEAF6FF);
        textColor = const Color(0xFF2E79B9);
        icon = Icons.stars_rounded;
        break;
      default:
        backgroundColor = const Color(0xFFF7F3EE);
        textColor = const Color(0xFF7A6254);
        icon = Icons.workspace_premium_outlined;
        break;
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 18, color: textColor),
              const SizedBox(width: 6),
              Text(
                title,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: textColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RankCard extends StatelessWidget {
  final String rankLabel;
  final int currentStreak;
  final int bestStreak;
  final int achievedCount;
  final int totalCount;
  final String languageCode;

  const _RankCard({
    required this.rankLabel,
    required this.currentStreak,
    required this.bestStreak,
    required this.achievedCount,
    required this.totalCount,
    required this.languageCode,
  });

  String _t(String ja, String en) {
    return languageCode == 'ja' ? ja : en;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F3EE),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.emoji_events_outlined, size: 18),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  _t('現在ランク：$rankLabel', 'Current rank: $rankLabel'),
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _MiniInfoChip(
                label: _t('達成', 'Cleared'),
                value: _t(
                  '$achievedCount/$totalCount回',
                  '$achievedCount/$totalCount',
                ),
              ),
              _MiniInfoChip(
                label: _t('連続', 'Streak'),
                value: _t('${currentStreak}回', '$currentStreak'),
              ),
              _MiniInfoChip(
                label: _t('最高', 'Best'),
                value: _t('${bestStreak}回', '$bestStreak'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniInfoChip extends StatelessWidget {
  final String label;
  final String value;

  const _MiniInfoChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$label ',
            style: theme.textTheme.bodySmall?.copyWith(
              color: Colors.black54,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            value,
            style: theme.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _TitleCard extends StatelessWidget {
  final String title;
  final String reason;
  final String rarity;
  final String languageCode;

  const _TitleCard({
    required this.title,
    required this.reason,
    required this.rarity,
    required this.languageCode,
  });

  String _t(String ja, String en) {
    return languageCode == 'ja' ? ja : en;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Color backgroundColor;
    Color accentColor;
    IconData icon;

    switch (rarity.toLowerCase()) {
      case 'epic':
        backgroundColor = const Color(0xFFF4ECFF);
        accentColor = const Color(0xFF7A4DCC);
        icon = Icons.auto_awesome;
        break;
      case 'rare':
        backgroundColor = const Color(0xFFEAF6FF);
        accentColor = const Color(0xFF2E79B9);
        icon = Icons.stars_rounded;
        break;
      default:
        backgroundColor = const Color(0xFFF7F3EE);
        accentColor = const Color(0xFF7A6254);
        icon = Icons.workspace_premium_outlined;
        break;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, size: 20, color: accentColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _t('今月の称号', 'This month’s title'),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.black54,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  title,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: accentColor,
                  ),
                ),
                if (reason.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    reason,
                    style: theme.textTheme.bodyMedium?.copyWith(height: 1.6),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
