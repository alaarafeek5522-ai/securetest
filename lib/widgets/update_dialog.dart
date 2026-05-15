import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/update_service.dart';

class UpdateDialog extends StatelessWidget {
  final UpdateResult update;
  const UpdateDialog({super.key, required this.update});

  static Future<void> show(BuildContext context, UpdateResult update) {
    return showDialog(
      context: context,
      barrierDismissible: !update.forceUpdate,
      builder: (_) => UpdateDialog(update: update),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('🔄 تحديث جديد متاح'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('الإصدار الجديد: ${update.latestVersion}'),
          const SizedBox(height: 8),
          Text(update.message),
          if (update.forceUpdate) ...[
            const SizedBox(height: 8),
            const Text('⚠️ التحديث إجباري',
                style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
          ],
        ],
      ),
      actions: [
        if (!update.forceUpdate)
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('لاحقاً'),
          ),
        ElevatedButton(
          onPressed: () => launchUrl(Uri.parse(update.downloadUrl),
              mode: LaunchMode.externalApplication),
          child: const Text('تحديث الآن'),
        ),
      ],
    );
  }
}
