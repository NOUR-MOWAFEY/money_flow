import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/utils/show_toastification.dart';
import 'package:money_flow/features/profile/view_model/profile_cubit/profile_cubit.dart';
import 'package:money_flow/features/profile/view_model/profile_cubit/profile_state.dart';
import 'package:money_flow/features/profile/views/widgets/profile_avatar.dart';
import 'package:money_flow/features/profile/views/widgets/profile_currency_tile.dart';
import 'package:money_flow/features/profile/views/widgets/profile_image_picker_sheet.dart';
import 'package:money_flow/features/profile/views/widgets/profile_name_field.dart';
import 'package:money_flow/features/profile/views/widgets/profile_overview_card.dart';
import 'package:money_flow/features/profile/views/widgets/profile_save_button.dart';

class ProfileViewBody extends StatefulWidget {
  const ProfileViewBody({super.key});

  @override
  State<ProfileViewBody> createState() => _ProfileViewBodyState();
}

class _ProfileViewBodyState extends State<ProfileViewBody> {
  late final TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    final cubit = context.read<ProfileCubit>();
    _nameController = TextEditingController(text: cubit.state.name);
    _nameController.addListener(() {
      if (_nameController.text != cubit.state.name) {
        cubit.updateName(_nameController.text);
      }
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listenWhen: (prev, current) =>
          prev.isSaved != current.isSaved ||
          prev.errorMessage != current.errorMessage ||
          (prev.name != current.name && current.name != _nameController.text),
      listener: (context, state) {
        if (state.errorMessage != null) {
          ShowToastification.failure(context, state.errorMessage!);
        }
        if (state.isSaved) {
          ShowToastification.success(context, context.l10n.profileUpdatedToast);
          Navigator.pop(context);
        }
        if (state.name != _nameController.text && !FocusScope.of(context).hasFocus) {
          _nameController.text = state.name;
        }
      },
      buildWhen: (prev, current) => prev.isLoading != current.isLoading,
      builder: (context, state) {
        if (state.isLoading) {
          return Center(
            child: CircularProgressIndicator(
              color: context.palette.loadingIndicator,
            ),
          );
        }

        final cubit = context.read<ProfileCubit>();

        return ListView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.viewPadding,
            vertical: 16,
          ),
          children: [
            const SizedBox(height: 12),
            BlocSelector<
              ProfileCubit,
              ProfileState,
              ({String? imagePath, String initialChar})
            >(
              selector: (s) {
                final trimmed = s.name.trim();
                return (
                  imagePath: s.imagePath,
                  initialChar: trimmed.isNotEmpty ? trimmed[0].toUpperCase() : '',
                );
              },
              builder: (context, data) {
                return ProfileAvatar(
                  imagePath: data.imagePath,
                  name: data.initialChar,
                  onTap: () => ProfileImagePickerSheet.show(
                    context,
                    hasImage:
                        data.imagePath != null && data.imagePath!.isNotEmpty,
                    onPickImage: (source) => cubit.pickImage(source),
                    onRemoveImage: () => cubit.removeImage(),
                  ),
                );
              },
            ),
            const SizedBox(height: 28),
            ProfileNameField(
              controller: _nameController,
              onChanged: (name) => cubit.updateName(name),
            ),
            const SizedBox(height: 20),
            BlocSelector<ProfileCubit, ProfileState, String>(
              selector: (s) => s.defaultCurrency,
              builder: (context, currencyCode) {
                return ProfileCurrencyTile(currencyCode: currencyCode);
              },
            ),
            const SizedBox(height: 20),
            const ProfileOverviewCard(),
            const SizedBox(height: 32),
            BlocSelector<ProfileCubit, ProfileState, bool>(
              selector: (s) => s.isSaving,
              builder: (context, isSaving) {
                return ProfileSaveButton(
                  isSaving: isSaving,
                  onTap: () {
                    cubit.updateName(_nameController.text);
                    cubit.saveProfile();
                  },
                );
              },
            ),
            const SizedBox(height: 24),
          ],
        );
      },
    );
  }
}
