import 'package:material_ui/material_ui.dart';

class CreateListingActionBar extends StatelessWidget {
  final VoidCallback? onSaveDraft;
  final VoidCallback? onPreviewPublish;

  const CreateListingActionBar({
    super.key,
    this.onSaveDraft,
    this.onPreviewPublish,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      decoration: BoxDecoration(
        color: const Color(0xFF171821),
        border: Border.all(color: const Color(0xFF45404E), width: 1),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            // SAVE DRAFT
            Expanded(
              flex: 4,
              child: OutlinedButton.icon(
                onPressed: onSaveDraft,
                icon: const Icon(Icons.bookmark_border_rounded, size: 20),
                label: const Text(
                  'Save Draft',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFE0DCE7),
                  backgroundColor: const Color(0xFF24242E),
                  side: BorderSide.none,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 13,
                  ),
                  shape: const StadiumBorder(),
                ),
              ),
            ),

            const SizedBox(width: 9),

            // PREVIEW & PUBLISH
            Expanded(
              flex: 7,
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF7900), Color(0xFFFFB58D)],
                  ),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFF7900).withValues(alpha: 0.2),
                      blurRadius: 12,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: onPreviewPublish,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    foregroundColor: const Color(0xFF49220F),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 13,
                    ),
                    shape: const StadiumBorder(),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Preview & Publish',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(width: 5),
                      Icon(Icons.rocket_launch_rounded, size: 20),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
