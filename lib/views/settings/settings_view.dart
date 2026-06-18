import 'package:flutter/material.dart';
import 'package:launch_review_latest/launch_review_latest.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../constants/app_constants.dart';
import '../../constants/color_constants.dart';
import '../../constants/text_constants.dart';
import '../../helpers/snackbar_helper.dart';
import 'widgets/settings_item_button.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return _SettingsView(
      title: TextConstants.settings,
      onShareApp: () async {
        try {
          await SharePlus.instance
              .share(ShareParams(text: AppConstants.playStoreUrl));
        } catch (e) {
          if (!context.mounted) return;
          SnackBarHelper.showErrorSnackBar(
              context, TextConstants.defaultErrorMessage);
        }
      },
      onRateApp: () async {
        try {
          await LaunchReviewLatest.launch(
              androidAppId: AppConstants.packageName);
        } catch (e) {
          if (!context.mounted) return;
          SnackBarHelper.showErrorSnackBar(
              context, TextConstants.defaultErrorMessage);
        }
      },
      onContactUs: () async {
        try {
          final email = Uri.encodeComponent(AppConstants.contactEmail);
          final subject = Uri.encodeComponent('Geri Bildirim');
          final body = Uri.encodeComponent('');
          final url = Uri.parse('mailto:$email?subject=$subject&body=$body');

          if (await canLaunchUrl(url)) {
            await launchUrl(url);
          } else {
            if (!context.mounted) return;
            SnackBarHelper.showErrorSnackBar(
                context, TextConstants.defaultErrorMessage);
          }
        } catch (e) {
          if (!context.mounted) return;
          SnackBarHelper.showErrorSnackBar(
              context, TextConstants.defaultErrorMessage);
        }
      },
      version: '${TextConstants.version} ${AppConstants.version}',
    );
  }
}

class _SettingsView extends StatelessWidget {
  final String title;
  final VoidCallback onShareApp;
  final VoidCallback onRateApp;
  final VoidCallback onContactUs;
  final String version;

  const _SettingsView({
    required this.title,
    required this.onShareApp,
    required this.onRateApp,
    required this.onContactUs,
    required this.version,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorConstants.teal,
        foregroundColor: ColorConstants.white,
        title: Text(title),
        leading: IconButton(
          onPressed: Navigator.of(context).pop,
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Geri',
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                SettingsItemButton(
                  onPressed: onShareApp,
                  icon: const Icon(Icons.share_outlined),
                  text: TextConstants.shareApp,
                ),
                SettingsItemButton(
                  onPressed: onRateApp,
                  icon: const Icon(Icons.star_rate_outlined),
                  text: TextConstants.rateApp,
                ),
                SettingsItemButton(
                  onPressed: onContactUs,
                  icon: const Icon(Icons.mail_outlined),
                  text: TextConstants.contactUs,
                ),
              ],
            ),
            Text(
              version,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: ColorConstants.mediumGray,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
