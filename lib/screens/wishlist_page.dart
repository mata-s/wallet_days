import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:saiyome/models/purchase_decision.dart';
import 'package:saiyome/screens/purchase_decision_page.dart';
import 'package:saiyome/services/purchase_decision_service.dart';
import 'package:saiyome/services/purchase_impact_service.dart';
import 'package:saiyome/utils/purchase_money_formatter.dart';

class WishlistPage extends StatefulWidget {
  final int currentRemainingBudget;
  final int remainingDays;
  final int? averageDailySpending;
  final String languageCode;

  const WishlistPage({
    super.key,
    required this.currentRemainingBudget,
    required this.remainingDays,
    required this.averageDailySpending,
    required this.languageCode,
  });

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  List<WishlistItem> _items = const [];
  bool _isLoading = true;
  String? _error;

  bool get _isJa => widget.languageCode == 'ja';
  String _t(String ja, String en) => _isJa ? ja : en;
  String _money(int amount) => formatPurchaseMoney(widget.languageCode, amount);

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (mounted) {
      setState(() {
        _isLoading = true;
        _error = null;
      });
    }
    try {
      final items = await PurchaseDecisionService.getWishlistItems();
      if (!mounted) return;
      setState(() {
        _items = items;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _error = _t('欲しいものを読み込めませんでした。', 'Could not load your wishlist.');
      });
    }
  }

  PurchaseImpact _impactFor(WishlistItem item) =>
      PurchaseImpactService.calculate(
        currentRemainingBudget: widget.currentRemainingBudget,
        purchaseAmount: item.amount,
        remainingDays: widget.remainingDays,
        averageDailySpending: widget.averageDailySpending,
      );

  Future<void> _openItem(WishlistItem item) async {
    final result = await Navigator.push<Object?>(
      context,
      MaterialPageRoute(
        builder: (_) => PurchaseImpactPage(
          impact: _impactFor(item),
          itemName: item.name,
          languageCode: widget.languageCode,
          wishlistItem: item,
        ),
      ),
    );
    if (!mounted) return;
    if (result == 'purchased') {
      Navigator.pop(context, true);
    } else if (result == 'deleted') {
      await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(_t('欲しいもの', 'Wishlist')),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close),
            tooltip: _t('閉じる', 'Close'),
          ),
        ],
      ),
      body: SafeArea(child: _buildBody(context)),
    );
  }

  Widget _buildBody(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_error!, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: _load,
                child: Text(_t('もう一度試す', 'Try again')),
              ),
            ],
          ),
        ),
      );
    }
    if (_items.isEmpty) {
      return _EmptyWishlist(languageCode: widget.languageCode);
    }

    return RefreshIndicator(
      onRefresh: _load,
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _items.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final item = _items[index];
          final impact = _impactFor(item);
          final savedDate = item.createdAt.toLocal();
          return InkWell(
            onTap: () => _openItem(item),
            borderRadius: BorderRadius.circular(22),
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: const Color(0xFFF0E8E3)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF1EA),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.favorite_border,
                      color: Color(0xFFFF8A65),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.name,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          _money(item.amount),
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          _isJa
                              ? '${DateFormat('M/d').format(savedDate)}に保存'
                              : 'Saved ${DateFormat('MMM d', 'en_US').format(savedDate)}',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: Colors.black54),
                        ),
                        const SizedBox(height: 7),
                        Text(
                          _t(
                            '今買うと 約${_money(impact.dailyBudgetAfterPurchase)} / 日',
                            'If you buy it now: about ${_money(impact.dailyBudgetAfterPurchase)} / day',
                          ),
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: const Color(0xFFFF7043),
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: Colors.black38),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _EmptyWishlist extends StatelessWidget {
  final String languageCode;
  const _EmptyWishlist({required this.languageCode});

  String _t(String ja, String en) => languageCode == 'ja' ? ja : en;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: const BoxDecoration(
              color: Color(0xFFFFF1EA),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.favorite_border,
              size: 34,
              color: Color(0xFFFF8A65),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            _t('まだ欲しいものはありません', 'Your wishlist is empty'),
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Text(
            _t(
              '「これ、買って大丈夫？」で見送ったものを\nここに残しておけます。',
              'Items you decide to wait on can be saved here\nfrom “Can I afford this?”.',
            ),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.black54,
              height: 1.5,
            ),
          ),
        ],
      ),
    ),
  );
}
