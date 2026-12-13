import 'package:flutter/cupertino.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class DeleteCategoryDialogHeader extends StatelessWidget {
  const DeleteCategoryDialogHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Icon(
          CupertinoIcons.exclamationmark_circle,
          size: 80,
          color: AppColors.error,
        ),

        const SizedBox(height: 6),

        CustomText(
          context.l10n.commonAreYouSure,
          textAlign: .center,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
