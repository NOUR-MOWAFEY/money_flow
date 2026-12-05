import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/features/categories/view_models/icon_picker_helper.dart';
import 'package:money_flow/features/categories/view_models/new_category_cubit/new_category_cubit.dart';
import 'package:money_flow/features/categories/view_models/new_category_cubit/new_category_state.dart';
import 'package:money_flow/features/categories/views/widgets/category_icons_grid.dart';
import 'package:money_flow/features/categories/views/widgets/icon_picker_layout.dart';

/// Paginated icon grid connected to [NewCategoryCubit].
class IconPickerPageView extends StatefulWidget {
  const IconPickerPageView({super.key, required this.layout});

  final IconPickerLayout layout;

  @override
  State<IconPickerPageView> createState() => _IconPickerPageViewState();
}

class _IconPickerPageViewState extends State<IconPickerPageView> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    final cubit = context.read<NewCategoryCubit>();
    cubit.resetIconPicker();
    _pageController = PageController(initialPage: cubit.state.currentPageIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NewCategoryCubit>();

    return SizedBox(
      height: widget.layout.pageHeight,
      child: BlocConsumer<NewCategoryCubit, NewCategoryState>(
        listenWhen: (previous, current) => previous.icons != current.icons,
        listener: (context, state) {
          if (IconPickerHelper.isFiltered(state.icons) &&
              _pageController.hasClients) {
            _pageController.jumpToPage(0);
          }
        },
        buildWhen: (previous, current) =>
            previous.icons != current.icons ||
            previous.selectedIcon != current.selectedIcon,
        builder: (context, state) {
          return PageView.builder(
            controller: _pageController,
            itemCount: state.totalPages,
            onPageChanged: cubit.changePage,
            itemBuilder: (context, pageIndex) {
              final pageIcons = IconPickerHelper.getIconsForPage(
                icons: state.icons,
                pageIndex: pageIndex,
                iconsPerPage: IconPickerLayout.iconsPerPage,
              );

              return Padding(
                padding: const EdgeInsets.all(IconPickerLayout.pagePadding),
                child: CategoryIconsGrid(
                  icons: pageIcons,
                  selectedIcon: state.selectedIcon,
                  tileMetrics: widget.layout.tileMetrics,
                  onIconSelected: cubit.selectIcon,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
