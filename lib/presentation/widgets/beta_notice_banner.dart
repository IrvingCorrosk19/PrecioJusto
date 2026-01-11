import 'package:flutter/material.dart';
import 'package:presupuesto/core/config/app_flags.dart';

/// Banner discreto que muestra que la app está en beta
/// Solo se muestra si AppFlags.showBetaNotice es true
class BetaNoticeBanner extends StatelessWidget {
  const BetaNoticeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    if (!AppFlags.showBetaNotice || !AppFlags.isBeta) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: Colors.blue.shade50,
      child: Row(
        children: [
          Icon(Icons.info_outline, size: 16, color: Colors.blue.shade700),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Versión beta • Tus datos se guardan localmente',
              style: TextStyle(
                fontSize: 12,
                color: Colors.blue.shade700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

