import 'package:lootloop_app/features/home/widgets/home_header.dart';
import 'package:material_ui/material_ui.dart';

class LiveAuctionScreen extends StatelessWidget {
  const LiveAuctionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(children: [HomeHeader(), SizedBox(height: 12)]),
      ),
    );
  }
}
