import 'package:flutter/material.dart';

import '../core/theme/status_style.dart';

/// Petit badge colore indiquant le statut d'un aliment.
class StatusBadge extends StatelessWidget {
  final String status;
  final String lang;
  final bool small;

  const StatusBadge({
    super.key,
    required this.status,
    required this.lang,
    this.small = false,
  });

  @override
  Widget build(BuildContext context) {
    final st = statusStyle(status, Theme.of(context).brightness);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: small ? 8 : 12,
        vertical: small ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: st.bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(st.icon, size: small ? 13 : 16, color: st.fg),
          const SizedBox(width: 5),
          Text(
            st.label(lang),
            style: TextStyle(
              color: st.fg,
              fontSize: small ? 11 : 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
