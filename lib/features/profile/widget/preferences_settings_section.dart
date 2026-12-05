import 'package:material_ui/material_ui.dart';

class PreferencesSettingsSection extends StatefulWidget {
  final VoidCallback? onPaymentTap;
  final VoidCallback? onAddressTap;
  final VoidCallback? onSupportTap;

  final bool initialPushAlerts;
  final bool initialHaptics;

  final ValueChanged<bool>? onPushAlertsChanged;
  final ValueChanged<bool>? onHapticsChanged;

  final String upiId;
  final int linkedCards;
  final int savedAddresses;
  final String primaryAddress;

  const PreferencesSettingsSection({
    super.key,
    this.onPaymentTap,
    this.onAddressTap,
    this.onSupportTap,
    this.initialPushAlerts = true,
    this.initialHaptics = true,
    this.onPushAlertsChanged,
    this.onHapticsChanged,
    this.upiId = "aarav@okaxis",
    this.linkedCards = 2,
    this.savedAddresses = 3,
    this.primaryAddress = "Indiranagar",
  });

  @override
  State<PreferencesSettingsSection> createState() =>
      _PreferencesSettingsSectionState();
}

class _PreferencesSettingsSectionState
    extends State<PreferencesSettingsSection> {
  late bool pushAlerts;
  late bool haptics;

  @override
  void initState() {
    super.initState();
    pushAlerts = widget.initialPushAlerts;
    haptics = widget.initialHaptics;
  }

  void _togglePushAlerts(bool value) {
    setState(() {
      pushAlerts = value;
    });
    widget.onPushAlertsChanged?.call(value);
  }

  void _toggleHaptics(bool value) {
    setState(() {
      haptics = value;
    });
    widget.onHapticsChanged?.call(value);
  }

  // Custom animated toggle
  Widget _toggle(bool value, ValueChanged<bool> onChanged) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 46,
        height: 25,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: value ? const Color(0xFFD9B5FF) : const Color(0xFF454651),
          borderRadius: BorderRadius.circular(30),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 200),
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 19,
            height: 19,
            decoration: BoxDecoration(
              color: value ? const Color(0xFF6819C8) : Colors.white70,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }

  // Reusable setting row
  Widget _settingItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    Widget? trailing,
    VoidCallback? onTap,
    Color? subtitleColor,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
          child: Row(
            children: [
              // Icon container
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFF292A35),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, size: 21, color: iconColor),
              ),

              const SizedBox(width: 12),

              // Text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color:
                            subtitleColor ??
                            Colors.white.withValues(alpha: 0.6),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // Trailing widget
              if (trailing != null) trailing,
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionHeading() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        "Preferences & Settings",
        style: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionHeading(),

        const SizedBox(height: 12),

        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF20212B),
            borderRadius: BorderRadius.circular(18),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
          child: Column(
            children: [
              // Push notifications
              _settingItem(
                icon: Icons.notifications_active_outlined,
                iconColor: const Color(0xFFC9A6FF),
                title: "Auction Push Alerts",
                subtitle: "Ending warnings, Outbid strikes",
                trailing: _toggle(pushAlerts, _togglePushAlerts),
                onTap: () => _togglePushAlerts(!pushAlerts),
              ),

              // Payment methods
              _settingItem(
                icon: Icons.qr_code_rounded,
                iconColor: const Color(0xFFC5C5D5),
                title: "Payment Methods & UPI",
                subtitle:
                    "${widget.upiId} • ${widget.linkedCards} Cards Linked",
                trailing: const Icon(
                  Icons.chevron_right_rounded,
                  color: Colors.white54,
                  size: 23,
                ),
                onTap: widget.onPaymentTap,
              ),

              // Addresses
              _settingItem(
                icon: Icons.location_on_outlined,
                iconColor: const Color(0xFFC5C5D5),
                title: "Delivery Addresses",
                subtitle:
                    "${widget.savedAddresses} Saved (Primary: ${widget.primaryAddress})",
                trailing: const Icon(
                  Icons.chevron_right_rounded,
                  color: Colors.white54,
                  size: 23,
                ),
                onTap: widget.onAddressTap,
              ),

              // Haptics
              _settingItem(
                icon: Icons.vibration_rounded,
                iconColor: const Color(0xFFC5C5D5),
                title: "Haptic Engine & Sounds",
                subtitle: "Tactile countdown vibrations",
                trailing: _toggle(haptics, _toggleHaptics),
                onTap: () => _toggleHaptics(!haptics),
              ),

              // Support
              _settingItem(
                icon: Icons.support_agent_rounded,
                iconColor: const Color(0xFFC5C5D5),
                title: "Dispute Center & Support",
                subtitle: "24/7 Live Arbitrator Standing By",
                subtitleColor: const Color(0xFF55D9B7),
                trailing: const Icon(
                  Icons.chevron_right_rounded,
                  color: Colors.white54,
                  size: 23,
                ),
                onTap: widget.onSupportTap,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
