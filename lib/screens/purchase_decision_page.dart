import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:saiyome/models/purchase_decision.dart';
import 'package:saiyome/screens/add_expense_page.dart';
import 'package:saiyome/services/purchase_decision_service.dart';
import 'package:saiyome/services/purchase_impact_service.dart';
import 'package:saiyome/utils/purchase_money_formatter.dart';

class PurchaseDecisionPage extends StatefulWidget {
  final int currentRemainingBudget;
  final int remainingDays;
  final int? averageDailySpending;
  final String languageCode;

  const PurchaseDecisionPage({
    super.key,
    required this.currentRemainingBudget,
    required this.remainingDays,
    required this.averageDailySpending,
    required this.languageCode,
  });

  @override
  State<PurchaseDecisionPage> createState() => _PurchaseDecisionPageState();
}

class _PurchaseDecisionPageState extends State<PurchaseDecisionPage> {
  final _amountController = TextEditingController();
  final _nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      FocusManager.instance.primaryFocus?.unfocus();
    });
  }

  bool get _isJa => widget.languageCode == 'ja';
  String _t(String ja, String en) => _isJa ? ja : en;

  int _parseAmount(String value) {
    final normalized = value.replaceAll(',', '').trim();
    if (_isJa) return int.tryParse(normalized) ?? 0;
    final decimal = double.tryParse(normalized);
    return decimal == null ? 0 : (decimal * 100).round();
  }

  void _showImpact() async {
    final amount = _parseAmount(_amountController.text);
    if (amount <= 0) return;
    final impact = PurchaseImpactService.calculate(
      currentRemainingBudget: widget.currentRemainingBudget,
      purchaseAmount: amount,
      remainingDays: widget.remainingDays,
      averageDailySpending: widget.averageDailySpending,
    );
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => PurchaseImpactPage(
          impact: impact,
          itemName: _nameController.text.trim(),
          languageCode: widget.languageCode,
        ),
      ),
    );
    if (saved == true && mounted) Navigator.pop(context, true);
  }

  @override
  void dispose() {
    _amountController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(_t('これ、買って大丈夫？', 'Can I afford this?')),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close),
            tooltip: _t('閉じる', 'Close'),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _t(
                  '買ったあとの予算を確認できます。',
                  'See how this purchase would affect your budget.',
                ),
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 28),
              Text(
                _t('金額', 'Amount'),
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _amountController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: _isJa
                    ? [
                        FilteringTextInputFormatter.digitsOnly,
                        ThousandsFormatter(),
                      ]
                    : [DecimalMoneyFormatter()],
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  prefixText: _isJa ? '¥ ' : '\$ ',
                  hintText: _isJa ? '12,000' : '120.00',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Text(
                _t('欲しいものの名前（任意）', 'Item name (optional)'),
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _nameController,
                textInputAction: TextInputAction.done,
                decoration: InputDecoration(
                  hintText: _t('スニーカー', 'Sneakers'),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _parseAmount(_amountController.text) > 0
                      ? _showImpact
                      : null,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text(_t('買ったあとの予算を見る', 'See the impact')),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PurchaseImpactPage extends StatefulWidget {
  final PurchaseImpact impact;
  final String itemName;
  final String languageCode;
  final WishlistItem? wishlistItem;

  const PurchaseImpactPage({
    super.key,
    required this.impact,
    required this.itemName,
    required this.languageCode,
    this.wishlistItem,
  });

  @override
  State<PurchaseImpactPage> createState() => _PurchaseImpactPageState();
}

class _PurchaseImpactPageState extends State<PurchaseImpactPage> {
  bool _isSubmitting = false;
  bool _expenseWasSaved = false;

  PurchaseImpact get impact => widget.impact;
  String get itemName => widget.itemName;
  String get languageCode => widget.languageCode;
  WishlistItem? get wishlistItem => widget.wishlistItem;

  bool get _isJa => languageCode == 'ja';
  String _t(String ja, String en) => _isJa ? ja : en;
  String _money(int amount) => formatPurchaseMoney(languageCode, amount);

  (String, Color, IconData) get _status {
    switch (impact.level) {
      case PurchaseImpactLevel.comfortable:
        return (
          _t('今のペースなら余裕がありそう', 'Your current pace still looks comfortable'),
          Colors.green,
          Icons.check_circle_outline,
        );
      case PurchaseImpactLevel.reduced:
        return (
          _t('少し余裕が減ります', 'You’ll have a little less room'),
          Colors.amber.shade800,
          Icons.info_outline,
        );
      case PurchaseImpactLevel.limited:
        return (
          _t('余裕が少なくなります', 'Your budget will have less flexibility'),
          Colors.deepOrange,
          Icons.warning_amber_rounded,
        );
      case PurchaseImpactLevel.significant:
        return (
          _t('大きく影響しそう', 'This could have a significant impact'),
          Colors.red,
          Icons.error_outline,
        );
      case PurchaseImpactLevel.overBudget:
        return (
          _t('残り予算を超えます', 'This exceeds your remaining budget'),
          Colors.red,
          Icons.error_outline,
        );
    }
  }

  Future<void> _purchase() async {
    if (_isSubmitting) return;
    if (!_expenseWasSaved) {
      final saved = await Navigator.push<bool>(
        context,
        MaterialPageRoute(
          builder: (_) => AddExpensePage(
            initialAmount: impact.purchaseAmount,
            initialStoreName: itemName,
          ),
        ),
      );
      if (saved != true || !mounted) return;
      _expenseWasSaved = true;
    }

    setState(() => _isSubmitting = true);
    try {
      if (wishlistItem != null) {
        await PurchaseDecisionService.completeWishlistPurchase(
          item: wishlistItem!,
          impact: impact,
        );
      } else {
        await PurchaseDecisionService.recordDecision(
          decision: PurchaseDecisionType.purchased,
          itemName: itemName,
          impact: impact,
          currencyCode: PurchaseDecisionService.currencyCodeForLanguage(
            languageCode,
          ),
        );
      }
      if (mounted) {
        Navigator.pop(context, wishlistItem == null ? true : 'purchased');
      }
    } catch (_) {
      if (!mounted) return;
      setState(() => _isSubmitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _t(
              '支出は登録されましたが、購入判断履歴を保存できませんでした。',
              'The expense was saved, but the purchase could not be finalized.',
            ),
          ),
        ),
      );
    }
  }

  Future<void> _removeWishlistItem() async {
    final item = wishlistItem;
    if (item == null || _isSubmitting) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(_t('欲しいものから削除', 'Remove from Wishlist')),
        content: Text(
          _t(
            '「${item.name}」を欲しいものから削除しますか？',
            'Remove “${item.name}” from your wishlist?',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(_t('キャンセル', 'Cancel')),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(_t('削除', 'Remove')),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _isSubmitting = true);
    try {
      await PurchaseDecisionService.deleteWishlistItem(item.id);
      if (mounted) Navigator.pop(context, 'deleted');
    } catch (_) {
      if (!mounted) return;
      setState(() => _isSubmitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _t(
              '欲しいものから削除できませんでした。',
              'Could not remove the item from your wishlist.',
            ),
          ),
        ),
      );
    }
  }

  Future<void> _wait() async {
    if (_isSubmitting) return;
    setState(() => _isSubmitting = true);
    try {
      await PurchaseDecisionService.recordDecision(
        decision: PurchaseDecisionType.skipped,
        itemName: itemName,
        impact: impact,
        currencyCode: PurchaseDecisionService.currencyCodeForLanguage(
          languageCode,
        ),
      );
      if (!mounted) return;
      setState(() => _isSubmitting = false);
      await _showSaveForLaterSheet();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_t('今回は見送りました', 'You decided to wait this time.')),
        ),
      );
      Navigator.popUntil(context, (route) => route.isFirst);
    } catch (_) {
      if (!mounted) return;
      setState(() => _isSubmitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _t(
              '購入判断履歴を保存できませんでした。もう一度お試しください。',
              'Could not save your decision. Please try again.',
            ),
          ),
        ),
      );
    }
  }

  Future<void> _showSaveForLaterSheet() async {
    final nameController = TextEditingController(text: itemName);
    var isSaving = false;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFFFFF8F4),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, setSheetState) {
          final name = nameController.text.trim();
          return SafeArea(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                22,
                20,
                20 + MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    _t('今回は見送り', "I'll wait"),
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  if (name.isNotEmpty)
                    Text(name, style: Theme.of(context).textTheme.titleMedium),
                  Text(
                    _money(impact.purchaseAmount),
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    _t('欲しいものに残しておきますか？', 'Save it for later?'),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (itemName.isEmpty) ...[
                    const SizedBox(height: 12),
                    TextField(
                      controller: nameController,
                      onChanged: (_) => setSheetState(() {}),
                      decoration: InputDecoration(
                        labelText: _t('欲しいものの名前', 'Item name'),
                        hintText: _t('例：スニーカー', 'Example: Sneakers'),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 18),
                  FilledButton.icon(
                    onPressed: name.isEmpty || isSaving
                        ? null
                        : () async {
                            setSheetState(() => isSaving = true);
                            try {
                              await PurchaseDecisionService.addWishlistItem(
                                name: name,
                                amount: impact.purchaseAmount,
                                currencyCode:
                                    PurchaseDecisionService.currencyCodeForLanguage(
                                      languageCode,
                                    ),
                              );
                              if (sheetContext.mounted) {
                                Navigator.pop(sheetContext);
                              }
                            } catch (_) {
                              if (!sheetContext.mounted) return;
                              setSheetState(() => isSaving = false);
                              ScaffoldMessenger.of(sheetContext).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    _t(
                                      '欲しいものに保存できませんでした。',
                                      'Could not save to your wishlist.',
                                    ),
                                  ),
                                ),
                              );
                            }
                          },
                    icon: isSaving
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.favorite_border),
                    label: Text(_t('欲しいものに保存', 'Save to Wishlist')),
                  ),
                  TextButton(
                    onPressed: isSaving
                        ? null
                        : () => Navigator.pop(sheetContext),
                    child: Text(_t('保存せず閉じる', 'Close without saving')),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
    nameController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final status = _status;
    final hasAverage = impact.averageDailySpending != null;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(_t('買ったらこうなります', 'If you buy it')),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close),
            tooltip: _t('閉じる', 'Close'),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (itemName.isNotEmpty)
                Text(
                  itemName,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              Text(
                _money(impact.purchaseAmount),
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              if (wishlistItem != null) ...[
                const SizedBox(height: 4),
                Text(
                  _isJa
                      ? '${DateFormat('M月d日').format(wishlistItem!.createdAt.toLocal())}に保存'
                      : 'Saved ${DateFormat('MMM d', 'en_US').format(wishlistItem!.createdAt.toLocal())}',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  _t('今買った場合', 'If you buy it now'),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
              const SizedBox(height: 24),
              _ChangeCard(
                title: _t('残り予算', 'Remaining budget'),
                before: _money(impact.currentRemainingBudget),
                after: _money(impact.remainingBudgetAfterPurchase),
              ),
              const SizedBox(height: 12),
              _ChangeCard(
                title: _t('1日に使える目安', 'Daily spending guide'),
                before: _money(impact.currentDailyBudget),
                after: _money(impact.dailyBudgetAfterPurchase),
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: status.$2.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(status.$3, color: status.$2),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            status.$1,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: status.$2,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _t(
                        '購入後は1日約${_money(impact.dailyBudgetAfterPurchase)}が目安です。',
                        'After the purchase, your guide is about ${_money(impact.dailyBudgetAfterPurchase)} per day.',
                      ),
                    ),
                    if (hasAverage) ...[
                      const SizedBox(height: 4),
                      Text(
                        _t(
                          '現在の平均支出は約${_money(impact.averageDailySpending!)}/日です。',
                          'Your current average is about ${_money(impact.averageDailySpending!)} per day.',
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(20, 8, 20, 16),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: _isSubmitting
                    ? null
                    : wishlistItem != null
                    ? _removeWishlistItem
                    : _wait,
                child: Text(
                  wishlistItem != null
                      ? _t('欲しいものから削除', 'Remove from Wishlist')
                      : _t('今回は見送る', "I'll wait"),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton(
                onPressed: _isSubmitting ? null : _purchase,
                child: _isSubmitting
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(
                        _expenseWasSaved
                            ? _t('購入処理を再試行', 'Retry finalizing')
                            : _t('購入する', 'Buy it'),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChangeCard extends StatelessWidget {
  final String title;
  final String before;
  final String after;
  const _ChangeCard({
    required this.title,
    required this.before,
    required this.after,
  });

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      border: Border.all(color: const Color(0xFFF0E8E3)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: Colors.black54,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: Text(
                before,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            const Icon(Icons.arrow_forward, color: Color(0xFFFF8A65)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                after,
                textAlign: TextAlign.end,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
