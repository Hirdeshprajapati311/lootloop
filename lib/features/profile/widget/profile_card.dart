import 'package:lootloop_app/core/theme/app_colors.dart';
import 'package:lootloop_app/models/user.dart';
import 'package:material_ui/material_ui.dart';

class ProfileCard extends StatelessWidget {
  final User user;
  final VoidCallback? onEditProfile;
  final VoidCallback? onShareProfile;

  const ProfileCard({
    super.key,
    required this.user,
    this.onEditProfile,
    this.onShareProfile,
  });

  // Reusable badge
  Widget _badge({
    required String label,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: color.withValues(alpha: 0.15),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: color,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }

  // Action button
  Widget _actionButton({
    required IconData icon,
    required String label,
    required VoidCallback? onTap,
  }) {
    return Expanded(
      child: Material(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(30),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(30),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 19, color: Colors.white),
                const SizedBox(width: 7),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Rating section
  Widget _ratingSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: Colors.white.withValues(alpha: 0.07),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star_rounded, color: AppColors.primaryOrange, size: 19),
          const SizedBox(width: 6),

          if (user.rating != null) ...[
            Text(
              user.rating!.toStringAsFixed(2),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(width: 6),
          ],

          Text(
            user.rating == null
                ? "No ratings yet"
                : "(${user.reviewCount} reviews)",
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.65),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        color: const Color(0xFF191922),
      ),

      // Clip the complete gradient and content
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),

        child: Stack(
          children: [
            // BLUE GLOW (LEFT)
            Positioned(
              left: -50,
              top: -50,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFF253B72).withValues(alpha: 0.8),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

            // ORANGE GLOW (RIGHT)
            Positioned(
              right: -50,
              top: -60,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFF9A542C).withValues(alpha: 0.8),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

            // ACTUAL PROFILE CONTENT
            // This non-positioned child determines Stack height.
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),

              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Profile image
                  CircleAvatar(
                    radius: 48,
                    backgroundColor: Colors.white.withValues(alpha: 0.1),
                    backgroundImage:
                        user.profileImage != null
                            ? NetworkImage(user.profileImage!)
                            : null,
                    child:
                        user.profileImage == null
                            ? const Icon(
                              Icons.person,
                              size: 55,
                              color: Colors.white70,
                            )
                            : null,
                  ),

                  const SizedBox(height: 14),

                  // Name
                  Text(
                    user.name,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 23,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Collector and seller badges
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _badge(
                        label: user.collectorLevel.label,
                        icon: user.collectorLevel.icon,
                        color: user.collectorLevel.color,
                      ),
                      _badge(
                        label: user.sellerTrust.label,
                        icon: user.sellerTrust.icon,
                        color: user.sellerTrust.color,
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  // Username, membership and location
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 7,
                    runSpacing: 6,
                    children: [
                      Text(
                        user.userName,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                      ),
                      Text(
                        "•",
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.5),
                        ),
                      ),
                      Text(
                        "Member since ${user.joinedDate.year}",
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                      ),
                      Text(
                        "•",
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.5),
                        ),
                      ),
                      Text(
                        user.location,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Rating
                  _ratingSection(),

                  const SizedBox(height: 22),

                  // Actions
                  Row(
                    children: [
                      _actionButton(
                        icon: Icons.edit_outlined,
                        label: "Edit Profile",
                        onTap: onEditProfile,
                      ),

                      const SizedBox(width: 12),

                      _actionButton(
                        icon: Icons.share_outlined,
                        label: "Share Profile",
                        onTap: onShareProfile,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
