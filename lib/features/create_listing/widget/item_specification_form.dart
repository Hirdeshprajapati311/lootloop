import 'package:lootloop_app/core/theme/app_colors.dart';
import 'package:lootloop_app/models/item_spec.dart';
import 'package:material_ui/material_ui.dart';

class ItemSpecificationsForm extends StatefulWidget {
  final ValueChanged<ItemSpec>? onChanged;

  const ItemSpecificationsForm({super.key, this.onChanged});

  @override
  State<ItemSpecificationsForm> createState() => _ItemSpecificationsFormState();
}

class _ItemSpecificationsFormState extends State<ItemSpecificationsForm> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  static const int _maxTitleLength = 80;

  String? _selectedCategory;
  ItemCondition _selectedCondition = ItemCondition.likeNewMint;

  final List<String> _categories = [
    'Cameras & Optics > Film Cameras',
    'Cameras & Optics > Digital Cameras',
    'Electronics > Audio',
    'Electronics > Gaming',
    'Fashion > Shoes',
    'Collectibles > Trading Cards',
  ];

  void _notifyChanges() {
    widget.onChanged?.call(
      ItemSpec(
        listingTitle: _titleController.text.trim(),
        categoryMarketplace: _selectedCategory ?? '',
        itemCondition: _selectedCondition,
        description: _descriptionController.text.trim(),
      ),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF20212B),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // CARD HEADING
          const Row(
            children: [
              Icon(Icons.map_outlined, color: Color(0xFFD0B3FF), size: 22),
              SizedBox(width: 9),
              Text(
                'Item Specifications',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          // LISTING TITLE LABEL + COUNTER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _fieldLabel('Listing Title'),
              Text(
                '${_titleController.text.length}/$_maxTitleLength',
                style: const TextStyle(
                  color: Color(0xFFD0B3FF),
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ],
          ),

          const SizedBox(height: 7),

          // LISTING TITLE INPUT
          TextField(
            controller: _titleController,
            maxLength: _maxTitleLength,
            onChanged: (_) {
              setState(_notifyChanges);
            },
            style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
            decoration: _inputDecoration(
              hint: 'Enter your listing title',
            ).copyWith(counterText: ''),
          ),

          const SizedBox(height: 12),

          // CATEGORY
          _fieldLabel('Category Marketplace'),
          const SizedBox(height: 7),

          DropdownButtonFormField<String>(
            initialValue: _selectedCategory,
            isExpanded: true,
            dropdownColor: const Color(0xFF30313B),
            icon: const Icon(
              Icons.keyboard_arrow_down_rounded,
              color: Color(0xFFC9C3D1),
            ),
            hint: const Text(
              'Select a category',
              style: TextStyle(color: Color(0xFFAAA4B3)),
            ),
            decoration: _inputDecoration(
              prefixIcon: const Icon(
                Icons.camera_alt_outlined,
                color: Color(0xFFD0B3FF),
                size: 19,
              ),
            ),
            style: const TextStyle(color: AppColors.textPrimary, fontSize: 13),
            items:
                _categories.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(category, overflow: TextOverflow.ellipsis),
                  );
                }).toList(),
            onChanged: (value) {
              setState(() {
                _selectedCategory = value;
                _notifyChanges();
              });
            },
          ),

          const SizedBox(height: 18),

          // ITEM CONDITION
          _fieldLabel('Item Condition'),
          const SizedBox(height: 8),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children:
                ItemCondition.values.map((condition) {
                  final isSelected = _selectedCondition == condition;

                  return ChoiceChip(
                    label: Text(condition.label),
                    selected: isSelected,
                    showCheckmark: isSelected,
                    onSelected: (_) {
                      setState(() {
                        _selectedCondition = condition;
                        _notifyChanges();
                      });
                    },
                    backgroundColor: const Color(0xFF30313B),
                    selectedColor: const Color(0xFF8039ED),
                    labelStyle: TextStyle(
                      color:
                          isSelected ? Colors.white : const Color(0xFFC5BDCE),
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                    side: BorderSide.none,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    shape: const StadiumBorder(),
                  );
                }).toList(),
          ),

          const SizedBox(height: 18),

          // DESCRIPTION HEADING
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _fieldLabel('Comprehensive Description')),
              const SizedBox(width: 8),
              const Flexible(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.verified_outlined,
                      color: Color(0xFF39D9A5),
                      size: 15,
                    ),
                    SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        'Light meter calibrated',
                        style: TextStyle(
                          color: Color(0xFF39D9A5),
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 7),

          // DESCRIPTION INPUT
          TextField(
            controller: _descriptionController,
            minLines: 5,
            maxLines: 7,
            onChanged: (_) => _notifyChanges(),
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 14,
              height: 1.5,
            ),
            decoration: _inputDecoration(
              hint:
                  'Describe the condition, features, '
                  'included accessories and any defects...',
            ),
          ),
        ],
      ),
    );
  }

  Widget _fieldLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        color: AppColors.textPrimary,
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  InputDecoration _inputDecoration({String? hint, Widget? prefixIcon}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFF9993A3), fontSize: 13),
      prefixIcon: prefixIcon,
      filled: true,
      fillColor: const Color(0xFF34353F),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: const BorderSide(color: Color(0xFF9B5CFA), width: 1.2),
      ),
    );
  }
}
