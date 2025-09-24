import 'package:bank_app_ui/widgets/touchable_opacity.dart';
import 'package:flutter/material.dart';

class QuickActionTile extends StatelessWidget {
  final Widget child;
  final String actionTitle;
  final void Function()? onTap;

  const QuickActionTile({
    super.key,
    required this.child,
    required this.actionTitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return TouchableOpacity(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(19),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Color(0xFFCFCFCF), width: 2.0),
            ),
            child: child,
          ),
          SizedBox(height: 5),
          Text(
            actionTitle,
            style: TextStyle(fontSize: 12, color: Color(0xFF666666)),
          ),
        ],
      ),
    );
  }
}
