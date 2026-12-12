import 'package:lootloop_app/core/theme/app_colors.dart';
import 'package:lootloop_app/features/checkout_and_payments/widgets/checkout_payment_bar.dart';
import 'package:lootloop_app/features/checkout_and_payments/widgets/checkout_product_card.dart';
import 'package:lootloop_app/features/checkout_and_payments/widgets/delivery_address_card.dart';
import 'package:lootloop_app/features/checkout_and_payments/widgets/escrow_protection_card.dart';
import 'package:lootloop_app/features/checkout_and_payments/widgets/payment_method_card.dart';
import 'package:lootloop_app/features/checkout_and_payments/widgets/price_details_card.dart';
import 'package:lootloop_app/features/checkout_and_payments/widgets/shipping_speed_card.dart';
import 'package:lootloop_app/models/auction_product.dart';
import 'package:material_ui/material_ui.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  @override
  Widget build(BuildContext context) {
    ShippingSpeed selectedShippingSpeed = ShippingSpeed.express;
    PaymentMethod selectedPaymentMethod = PaymentMethod.upi;
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        titleSpacing: 0,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 24,
              child: Image.asset(
                'assets/images/lootloop_logo.png',
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              "Checkout",
              style: TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
        actions: [
          // Three-dot menu
          IconButton(
            icon: const Icon(Icons.more_vert, color: AppColors.textPrimary),
            onPressed: () {
              // show bottom sheet / popup menu
            },
          ),
          // Profile circle
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () {
                // open profile
              },
              child: const CircleAvatar(
                radius: 16,
                child: Icon(Icons.person, size: 18, color: Colors.white),
              ),
            ),
          ),
        ],
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 22, vertical: 8),
                child: Column(
                  children: [
                    CheckoutProductCard(product: featuredAuction),
                    const SizedBox(height: 20),

                    DeliveryAddressCard(
                      onChange: () {
                        debugPrint('this is delivery');
                      },
                    ),

                    const SizedBox(height: 20),

                    ShippingSpeedCard(
                      selectedSpeed: selectedShippingSpeed,
                      onChanged: (speed) {
                        setState(() {
                          selectedShippingSpeed = speed;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    PaymentMethodCard(
                      selectedMethod: selectedPaymentMethod,
                      onChanged: (method) {
                        setState(() {
                          selectedPaymentMethod = method;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    PriceDetailsCard(
                      winningBid: 68500,
                      escrowFee: 1370,
                      inspectionFee: 1500,
                      discount: 1370,
                      couponCode: 'FIRSTDROP',
                    ),
                    const SizedBox(height: 20),

                    EscrowProtectionCard(),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: CheckoutPaymentBar(
        payableAmount: 68500,
        paymentMethod: 'UPI',
        onPay: () {
          // Initiate payment flow
        },
      ),
    );
  }
}
