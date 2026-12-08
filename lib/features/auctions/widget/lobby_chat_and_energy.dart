import 'package:material_ui/material_ui.dart';

// Chat message model
class LobbyMessage {
  final String username;
  final String message;
  final bool isSeller;

  const LobbyMessage({
    required this.username,
    required this.message,
    this.isSeller = false,
  });
}

class LobbyChatAndEnergy extends StatelessWidget {
  final List<LobbyMessage> messages;
  final bool fastMode;
  final ValueChanged<String>? onReaction;
  final VoidCallback? onChatTap;

  const LobbyChatAndEnergy({
    super.key,
    required this.messages,
    this.fastMode = true,
    this.onReaction,
    this.onChatTap,
  });

  // Header
  Widget _header() {
    return Row(
      children: [
        const Icon(
          Icons.chat_bubble_outline_rounded,
          color: Color(0xFFFFB078),
          size: 17,
        ),
        const SizedBox(width: 7),
        const Expanded(
          child: Text(
            "Lobby Chat & Energy",
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        Text(
          fastMode ? "FAST-MODE" : "NORMAL-MODE",
          style: const TextStyle(
            color: Color(0xFFD6C4E9),
            fontSize: 9,
            fontWeight: FontWeight.w900,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }

  // Seller badge
  Widget _sellerBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFFF851B),
        borderRadius: BorderRadius.circular(5),
      ),
      child: const Text(
        "SELLER",
        style: TextStyle(
          color: Color(0xFF21150D),
          fontSize: 9,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }

  // Individual chat message
  Widget _messageItem(LobbyMessage message) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (message.isSeller) ...[_sellerBadge(), const SizedBox(width: 8)],

          Expanded(
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "${message.username}: ",
                    style: TextStyle(
                      color:
                          message.isSeller
                              ? const Color(0xFFE7CBAF)
                              : const Color(0xFFC7B1ED),
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  TextSpan(
                    text: message.message,
                    style: const TextStyle(
                      color: Color(0xFFD0CFD8),
                      fontSize: 12,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Individual reaction button
  Widget _reactionButton({required String emoji, required String label}) {
    return Material(
      color: const Color(0xFF30313D),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: () => onReaction?.call(label),
        child: SizedBox(
          width: 37,
          height: 37,
          child: Center(
            child: Text(emoji, style: const TextStyle(fontSize: 19)),
          ),
        ),
      ),
    );
  }

  // Express reactions section
  Widget _expressSection() {
    return Row(
      children: [
        const Text(
          "EXPRESS",
          style: TextStyle(
            color: Colors.white60,
            fontSize: 10,
            fontWeight: FontWeight.w900,
            letterSpacing: 0.7,
          ),
        ),

        const Spacer(),

        _reactionButton(emoji: "🙌", label: "Clap"),

        const SizedBox(width: 6),

        _reactionButton(emoji: "🚀", label: "Rocket"),

        const SizedBox(width: 6),

        _reactionButton(emoji: "💎", label: "Diamond"),

        const SizedBox(width: 6),

        _reactionButton(emoji: "👏", label: "Applause"),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: const Color(0xFF20212B),
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: Colors.white.withValues(alpha: 0.04)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _header(),

          const SizedBox(height: 10),

          // Chat messages
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFF191A23),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: messages.map(_messageItem).toList(),
            ),
          ),

          const SizedBox(height: 10),

          _expressSection(),
        ],
      ),
    );
  }
}

final lobbyMessages = [
  LobbyMessage(
    username: "DevP",
    message: "Insane piece! Still has original green tag?",
  ),
  LobbyMessage(
    username: "LuxuryHorology",
    message: "Yes full set, stamped 2023 bill included!",
    isSeller: true,
  ),
  LobbyMessage(username: "Priya_S", message: "Bidding war getting real 🔥"),
];
