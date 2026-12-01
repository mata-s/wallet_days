import 'package:flutter/foundation.dart';
import 'package:saiyome/models/purchase_decision.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class WishlistSyncService {
  static final _client = Supabase.instance.client;
  static String? get _userId => _client.auth.currentUser?.id;

  static Map<String, dynamic> _row(WishlistItem item, String userId) => {
    'user_id': userId,
    'local_id': item.id,
    'name': item.name,
    'amount': item.amount,
    'currency': item.currencyCode,
    'created_at': item.createdAt.toIso8601String(),
    'updated_at': item.updatedAt.toIso8601String(),
  };

  static Future<void> syncWishlistItem(WishlistItem item) async {
    final userId = _userId;
    if (userId == null) return;
    await _client
        .from('wishlist_items')
        .upsert(_row(item, userId), onConflict: 'user_id,local_id');
  }

  static Future<void> syncWishlistItems(List<WishlistItem> items) async {
    final userId = _userId;
    if (userId == null) return;
    await _client.from('wishlist_items').delete().eq('user_id', userId);
    if (items.isNotEmpty) {
      await _client
          .from('wishlist_items')
          .insert(items.map((item) => _row(item, userId)).toList());
    }
    debugPrint('[WishlistSyncService] reconciled ${items.length} items');
  }

  static Future<void> deleteWishlistItem(int localId) async {
    final userId = _userId;
    if (userId == null) return;
    await _client
        .from('wishlist_items')
        .delete()
        .eq('user_id', userId)
        .eq('local_id', localId);
  }
}
