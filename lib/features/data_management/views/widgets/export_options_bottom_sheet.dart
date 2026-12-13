import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class ExportOptionsBottomSheet extends StatelessWidget {
  final VoidCallback onSaveToDevice;
  final VoidCallback onShare;

  const ExportOptionsBottomSheet({
    super.key,
    required this.onSaveToDevice,
    required this.onShare,
  });

  static Future<void> show(
    BuildContext context, {
    required VoidCallback onSaveToDevice,
    required VoidCallback onShare,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: context.palette.bg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return ExportOptionsBottomSheet(
          onSaveToDevice: () {
            Navigator.pop(sheetContext);
            onSaveToDevice();
          },
          onShare: () {
            Navigator.pop(sheetContext);
            onShare();
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: palette.subtleBorder,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            CustomText(
              l10n.dmExportBackup,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            CustomText(
              l10n.dmExportChooseHow,
              color: palette.text.withAlpha(150),
              style: TextStyle(
                fontSize: 13,
                color: palette.text.withAlpha(150),
              ),
            ),
            const SizedBox(height: 20),
            _ExportOptionTile(
              icon: Icons.save_alt_rounded,
              title: l10n.dmSaveToDevice,
              subtitle: l10n.dmSaveToDeviceDesc,
              onTap: onSaveToDevice,
            ),
            const Divider(height: 20),
            _ExportOptionTile(
              icon: Icons.share_rounded,
              title: l10n.dmShareBackup,
              subtitle: l10n.dmShareBackupDesc,
              onTap: onShare,
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class _ExportOptionTile extends StatelessWidget {
  const _ExportOptionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: palette.primary.withAlpha(40),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(icon, color: palette.primary, size: 22),
      ),
      title: CustomText(
        title,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
      ),
      subtitle: CustomText(
        subtitle,
        color: palette.text.withAlpha(140),
        style: TextStyle(fontSize: 12, color: palette.text.withAlpha(140)),
      ),
      onTap: onTap,
    );
  }
}
