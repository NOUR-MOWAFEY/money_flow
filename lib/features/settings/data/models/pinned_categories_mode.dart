enum PinnedCategoriesMode {
  pinned,
  mostUsed;

  String get label {
    switch (this) {
      case PinnedCategoriesMode.pinned:
        return 'Pinned';
      case PinnedCategoriesMode.mostUsed:
        return 'Most Used';
    }
  }
}
