import 'package:material_ui/material_ui.dart';
import 'package:lootloop_app/core/theme/app_colors.dart';

class ExploreFilterSection extends StatefulWidget {
  final int resultCount;
  final String categoryLabel;
  final ValueChanged<bool>? onViewChanged;

  const ExploreFilterSection({
    super.key,
    this.resultCount = 86,
    this.categoryLabel = 'Auctions & Store',
    this.onViewChanged,
  });

  @override
  State<ExploreFilterSection> createState() => _ExploreFilterSectionState();
}

class _ExploreFilterSectionState extends State<ExploreFilterSection> {
  String selectedSort = 'Ending Soonest';
  String selectedType = 'All Items (342)';

  bool liveAuctionsOnly = true;
  bool isGridView = true;

  final List<String> sortOptions = [
    'Ending Soonest',
    'Recently Added',
    'Price: Low to High',
    'Price: High to Low',
  ];

  final List<String> itemTypes = [
    'All Items (342)',
    'Auctions (86)',
    'Store (256)',
  ];

  Widget buildDropdown({
    required String selectedValue,
    required List<String> options,
    required IconData leadingIcon,
    required ValueChanged<String> onSelected,
  }) {
    return PopupMenuButton<String>(
      color: AppColors.surface,
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      onSelected: onSelected,
      itemBuilder: (context) {
        return options.map((option) {
          final isSelected = option == selectedValue;

          return PopupMenuItem<String>(
            value: option,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    option,
                    style: TextStyle(
                      color:
                          isSelected
                              ? AppColors.primaryOrange
                              : AppColors.textPrimary,
                      fontSize: 13,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                ),
                if (isSelected)
                  const Icon(
                    Icons.check,
                    size: 17,
                    color: AppColors.primaryOrange,
                  ),
              ],
            ),
          );
        }).toList();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(leadingIcon, size: 16, color: AppColors.textSecondary),
            const SizedBox(width: 6),
            Text(
              selectedValue,
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(width: 4),
            const Icon(
              Icons.keyboard_arrow_down,
              size: 16,
              color: AppColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildLiveAuctionFilter() {
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: () {
        setState(() {
          liveAuctionsOnly = !liveAuctionsOnly;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: liveAuctionsOnly ? AppColors.primaryOrange : AppColors.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color:
                liveAuctionsOnly ? AppColors.primaryOrange : AppColors.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.circle,
              size: 9,
              color: liveAuctionsOnly ? Colors.white : AppColors.textSecondary,
            ),
            const SizedBox(width: 7),
            Text(
              'Live Auctions',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: liveAuctionsOnly ? Colors.black : AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildViewButton({
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          color:
              selected
                  ? AppColors.accentPurple.withValues(alpha: 0.18)
                  : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(
          icon,
          size: 19,
          color: selected ? AppColors.accentPurple : AppColors.textSecondary,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Filter controls
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              buildDropdown(
                selectedValue: selectedSort,
                options: sortOptions,
                leadingIcon: Icons.swap_vert,
                onSelected: (value) {
                  setState(() {
                    selectedSort = value;
                  });
                },
              ),
              const SizedBox(width: 10),
              buildDropdown(
                selectedValue: selectedType,
                options: itemTypes,
                leadingIcon: Icons.tune,
                onSelected: (value) {
                  setState(() {
                    selectedType = value;
                  });
                },
              ),
              const SizedBox(width: 10),
              buildLiveAuctionFilter(),
            ],
          ),
        ),

        const SizedBox(height: 12),

        // Results count and view selector
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: [
              Text(
                '${widget.resultCount} Results',
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  'in ${widget.categoryLabel}',
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    buildViewButton(
                      icon: Icons.grid_view_rounded,
                      selected: isGridView,
                      onTap: () {
                        setState(() {
                          isGridView = true;
                        });
                        widget.onViewChanged?.call(true);
                      },
                    ),
                    buildViewButton(
                      icon: Icons.view_agenda_outlined,
                      selected: !isGridView,
                      onTap: () {
                        setState(() {
                          isGridView = false;
                        });
                        widget.onViewChanged?.call(false);
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
