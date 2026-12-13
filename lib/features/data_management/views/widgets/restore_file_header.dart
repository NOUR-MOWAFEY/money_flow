import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/data_management/data/models/backup_payload.dart';

class RestoreFileHeader extends StatelessWidget {
  final BackupDataPayload payload;
  final VoidCallback onChangeFile;
  final bool isBusy;

  const RestoreFileHeader({
    super.key,
    required this.payload,
    required this.onChangeFile,
    this.isBusy = false,
  });

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    final fileName = payload.fileName ?? 'backup.json';
    final dateFormatted = payload.exportDate != null
        ? DateFormat('MMM dd, yyyy · hh:mm a', l10n.localeName).format(
            payload.exportDate!,
          )
        : l10n.dmUnknownDate;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: palette.subtleBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _FileMetaRow(
            fileName: fileName,
            dateFormatted: dateFormatted,
            isBusy: isBusy,
            onChangeFile: onChangeFile,
          ),
          const SizedBox(height: 12),
          _ItemCountBadge(count: payload.totalItemsCount),
        ],
      ),
    );
  }
}

class _FileMetaRow extends StatelessWidget {
  const _FileMetaRow({
    required this.fileName,
    required this.dateFormatted,
    required this.isBusy,
    required this.onChangeFile,
  });

  final String fileName;
  final String dateFormatted;
  final bool isBusy;
  final VoidCallback onChangeFile;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: palette.primary.withAlpha(35),
            borderRadius: BorderRadius.circular(12),
          ),
          child: FaIcon(
            FontAwesomeIcons.fileLines,
            size: 18,
            color: palette.primary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                fileName,
                maxLines: 1,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(height: 2),
              CustomText(
                context.l10n.dmExportedLabel(dateFormatted),
                color: palette.text.withAlpha(140),
                style: TextStyle(
                  fontSize: 12,
                  color: palette.text.withAlpha(140),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        TextButton.icon(
          onPressed: isBusy ? null : onChangeFile,
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          icon: const Icon(Icons.sync_rounded, size: 16),
          label: Text(
            context.l10n.dmChangeFile,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}

class _ItemCountBadge extends StatelessWidget {
  const _ItemCountBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: palette.primary.withAlpha(20),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.check_circle_outline_rounded,
            size: 15,
            color: palette.primary,
          ),
          const SizedBox(width: 6),
          CustomText(
            context.l10n.dmTotalItemsFound(count),
            color: palette.primary,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
