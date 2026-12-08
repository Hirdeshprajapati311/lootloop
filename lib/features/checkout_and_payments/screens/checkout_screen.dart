import 'package:lootloop_app/features/home/widgets/home_header.dart';
import 'package:material_ui/material_ui.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(children: [HomeHeader(), SizedBox(height: 12)]),
        ),
      ),
    );
  }
}
