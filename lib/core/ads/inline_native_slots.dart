import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import 'ad_shimmer.dart';
import 'ad_unit_ids.dart';
import 'base_native_ad.dart';

/// Positions of natives inside a list of [itemCount] items: the first
/// after [first] items, then one after every [interval] items, at most
/// [maxAds], never after the last item. Lists of [minItems] or fewer items
/// get none.
class InlineNativeSlots {
  const InlineNativeSlots({
    required this.itemCount,
    required this.interval,
    this.first = 1,
    this.maxAds = 3,
    int? minItems,
  }) : minItems = minItems ?? interval;

  final int itemCount;
  final int interval;
  final int first;
  final int maxAds;
  final int minItems;

  /// Items shown before each ad, in order (1 = after the 1st item).
  List<int> get _after => [
    if (itemCount > minItems)
      for (
        var at = first;
        at < itemCount && (at - first) ~/ interval < maxAds;
        at += interval
      )
        at,
  ];

  int get adCount => _after.length;

  /// Rows in the list: items plus ads.
  int get rowCount => itemCount + adCount;

  bool isAd(int row) {
    var adsBefore = 0;
    for (final at in _after) {
      final adRow = at + adsBefore;
      if (row == adRow) return true;
      if (row < adRow) return false;
      adsBefore++;
    }
    return false;
  }

  /// Item shown at [row] (which must not be an ad).
  int itemAt(int row) {
    var adsBefore = 0;
    for (final at in _after) {
      if (row > at + adsBefore) {
        adsBefore++;
      } else {
        break;
      }
    }
    return row - adsBefore;
  }
}

/// The small native template as a card among list items.
class InlineNativeCard extends StatelessWidget {
  const InlineNativeCard({
    super.key,
    required this.type,
    this.margin = const EdgeInsets.only(bottom: 12),
  });

  final ScreenAds type;
  final EdgeInsetsGeometry margin;

  @override
  Widget build(BuildContext context) {
    final isDark = AppColors.isDark(context);
    return BaseNativeAd(
      type: type,
      // Tall enough for the small template's two text lines and full CTA.
      height: kListNativeHeight,
      margin: margin,
      decoration: BoxDecoration(
        color: kAdBackground,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.adaptiveBorder(context, alpha: .12),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? .20 : .05),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
    );
  }
}
