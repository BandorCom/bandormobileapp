import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:pdfrx/pdfrx.dart';

class PrivacyPolicyPage extends StatefulWidget {
  const PrivacyPolicyPage({super.key});

  @override
  State<PrivacyPolicyPage> createState() => _PrivacyPolicyPageState();
}

class _PrivacyPolicyPageState extends State<PrivacyPolicyPage> {
  @override
  Widget build(BuildContext context) {
    return StatusbarWidget(
        child: Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: margin16 + MediaQuery.of(context).padding.top,
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: margin16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.arrow_back,
                  color: isDarkTheme(context) ? Colors.white : Colors.black87,
                ),
                SizedBox(
                  height: margin16,
                ),
                Text(
                  Languages.of(context).privacyPolicy,
                  style: mainBodyFont(context, type: FontBodyType.body2)
                      .copyWith(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          SizedBox(
            height: margin16,
          ),
          Expanded(
              child: PdfViewer.uri(
                  Uri.parse('https://pii.or.id/uploads/dummies.pdf')))
        ],
      ),
    ));
  }
}
