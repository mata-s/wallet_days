import 'package:flutter/foundation.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:saiyome/models/isar_service.dart';
import 'package:saiyome/models/purchase_decision.dart';
import 'package:saiyome/services/purchase_decision_sync_service.dart';
import 'package:saiyome/services/purchase_impact_service.dart';
import 'package:saiyome/services/wishlist_sync_service.dart';
import 'package:saiyome/utils/time_provider.dart';

enum PurchaseDecisionType { purchased, skipped }

class PurchaseDecisionService {
  static String currencyCodeForLanguage(String languageCode) =>
      languageCode == 'ja' ? 'JPY' : 'USD';

  static Future<bool> _isPremiumUser() async {
    try {
      final customerInfo = await Purchases.getCustomerInfo();
      return customerInfo.entitlements.active.containsKey('premium');
    } catch (_) {
      return false;
    }
  }

  static PurchaseDecision _decision({
    required PurchaseDecisionType type,
    required String itemName,
    required PurchaseImpact impact,
    required String currencyCode,
  }) {
    return PurchaseDecision()
      ..itemName = itemName.trim().isEmpty ? null : itemName.trim()
      ..amount = impact.purchaseAmount
      ..currencyCode = currencyCode
      ..decision = type.name
      ..currentRemainingBudget = impact.currentRemainingBudget
      ..currentDailyBudget = impact.currentDailyBudget
      ..remainingBudgetAfterPurchase = impact.remainingBudgetAfterPurchase
      ..dailyBudgetAfterPurchase = impact.dailyBudgetAfterPurchase
      ..remainingDays = impact.remainingDays
      ..createdAt = getNow();
  }

  static Future<PurchaseDecision> recordDecision({
    required PurchaseDecisionType decision,
    required String itemName,
    required PurchaseImpact impact,
    required String currencyCode,
  }) async {
    final saved = await IsarService.savePurchaseDecision(
      _decision(
        type: decision,
        itemName: itemName,
        impact: impact,
        currencyCode: currencyCode,
      ),
    );
    if (await _isPremiumUser()) {
      try {
        await PurchaseDecisionSyncService.syncDecision(saved);
      } catch (error) {
        debugPrint('[PurchaseDecisionService] decision backup failed: $error');
      }
    }
    return saved;
  }

  static Future<WishlistItem> addWishlistItem({
    required String name,
    required int amount,
    required String currencyCode,
  }) async {
    final now = getNow();
    final saved = await IsarService.saveWishlistItem(
      WishlistItem()
        ..name = name.trim()
        ..amount = amount
        ..currencyCode = currencyCode
        ..createdAt = now
        ..updatedAt = now,
    );
    if (await _isPremiumUser()) {
      try {
        await WishlistSyncService.syncWishlistItem(saved);
      } catch (error) {
        debugPrint('[PurchaseDecisionService] wishlist backup failed: $error');
      }
    }
    return saved;
  }

  static Future<List<WishlistItem>> getWishlistItems() {
    return IsarService.getWishlistItems();
  }

  static Future<List<PurchaseDecision>> getPurchaseDecisions({
    DateTime? start,
    DateTime? end,
  }) {
    return IsarService.getPurchaseDecisions(start: start, end: end);
  }

  static Future<void> deleteWishlistItem(int id) async {
    await IsarService.deleteWishlistItem(id);
    if (await _isPremiumUser()) {
      try {
        await WishlistSyncService.deleteWishlistItem(id);
      } catch (error) {
        debugPrint(
          '[PurchaseDecisionService] wishlist delete backup failed: $error',
        );
      }
    }
  }

  static Future<void> completeWishlistPurchase({
    required WishlistItem item,
    required PurchaseImpact impact,
  }) async {
    final saved = await IsarService.completeWishlistPurchase(
      wishlistItemId: item.id,
      decision: _decision(
        type: PurchaseDecisionType.purchased,
        itemName: item.name,
        impact: impact,
        currencyCode: item.currencyCode,
      ),
    );
    if (await _isPremiumUser()) {
      try {
        await PurchaseDecisionSyncService.syncDecision(saved);
      } catch (error) {
        debugPrint('[PurchaseDecisionService] purchase backup failed: $error');
      }
      try {
        await WishlistSyncService.deleteWishlistItem(item.id);
      } catch (error) {
        debugPrint(
          '[PurchaseDecisionService] wishlist delete backup failed: $error',
        );
      }
    }
  }
}
