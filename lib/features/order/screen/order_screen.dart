import 'package:flutter/material.dart';
import 'package:foodies/core/commonwidgets/custom_app_bar.dart';
import 'package:foodies/core/commonwidgets/custom_text.dart';
import 'package:foodies/core/commonwidgets/custom_button.dart';
import 'package:foodies/core/commonwidgets/app_icon_button.dart';
import 'package:foodies/core/commonwidgets/custom_text_field.dart';
import 'package:foodies/core/commonwidgets/custom_inkwell.dart';
import 'package:foodies/core/routes/app_routes.dart';
import 'package:foodies/core/services/data_service.dart';
import 'package:foodies/core/theme/scolors.dart';
import 'package:foodies/features/order/controller/order_controller.dart';
import 'package:get/get.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<OrderController>();
    final data = Get.find<DataService>();

    return Obx(() {
      final placed = controller.orderPlaced.value;

      return Scaffold(
        backgroundColor: Scolors.background,
        appBar: CustomAppBar(
          backgroundColor: Colors.transparent,
          elevation: false,
          leading: AppIconButton(
            onPressed: () {
              if (placed) {
                controller.resetOrder();
                Get.offAllNamed(AppRoutes.start);
              } else {
                Get.back();
              }
            },
            icon: Icons.arrow_back_ios_new,
            color: Scolors.black,
          ),
          title: placed ? "Track Order" : "Confirm Order",
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (placed) ...[
                    // Real-Time Status Tracking view after confirmation
                    _buildTrackingStatusView(controller),
                  ] else ...[
                    // Confirm Screen ONLY contains confirmation details, no step timeline
                    _buildDeliveryEtaCard(),
                    const SizedBox(height: 20),

                    // Payment Mode Selection Card (COD highlighted)
                    _buildPaymentModeCard(),
                    const SizedBox(height: 20),

                    // Promo & Offers Card
                    _buildOffersCard(),
                    const SizedBox(height: 20),

                    // Tipping Valet Section
                    _buildValetTipCard(controller),
                    const SizedBox(height: 20),

                    // Emergency prioritization Section
                    _buildEmergencyCard(controller),
                    const SizedBox(height: 20),

                    // Special / Voice Instructions Card
                    _buildInstructionsCard(controller),
                    const SizedBox(height: 20),

                    // Transaction Total Breakdown
                    _buildTransactionBreakdown(controller, data),
                  ],
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: placed
            ? _buildTrackingBottomBar(controller)
            : _buildCheckoutBottomBar(context, controller, data),
      );
    });
  }

  // Checkout bottom action bar
  Widget _buildCheckoutBottomBar(BuildContext context, OrderController controller, DataService data) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Scolors.white,
        boxShadow: [
          BoxShadow(
            color: Scolors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    "Payment mode",
                    fontSize: 12,
                    color: Scolors.black.withOpacity(0.5),
                    fontWeight: FontWeight.w600,
                  ),
                  const CustomText(
                    "Cash On Delivery",
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Scolors.black,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Obx(() {
              final subtotal = data.cartItems.isEmpty
                  ? data.amt.value
                  : data.cartItems.fold<int>(0, (sum, item) => sum + (item.amt * item.quantity));
              
              final gst = (subtotal * 0.05).round();
              const delivery = 25;
              final total = subtotal + gst + delivery + controller.tipAmount.value;

              return CustomButton(
                text: "Place Order - ₹$total",
                onPressed: () => _showOrderConfirmedPopup(context, controller),
                height: 50,
              );
            }),
          ],
        ),
      ),
    );
  }

  // Active tracking bottom bar with smooth fade-in navigation to home screen
  Widget _buildTrackingBottomBar(OrderController controller) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Scolors.white,
        boxShadow: [
          BoxShadow(
            color: Scolors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        child: CustomButton(
          text: "Back to Home",
          onPressed: () {
            controller.resetOrder();
            Get.offAllNamed(AppRoutes.start);
          },
          width: double.infinity,
          height: 50,
        ),
      ),
    );
  }

  // Estimated Delivery Card
  Widget _buildDeliveryEtaCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Scolors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Scolors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Scolors.orange.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.schedule,
              color: Scolors.orange,
              size: 26,
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  "Arriving in 25-30 mins",
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Scolors.black,
                ),
                SizedBox(height: 2),
                CustomText(
                  "Contactless delivery to Okkur, Pudukkottai",
                  fontSize: 12,
                  color: Scolors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Payment Method Mode selection card (Locked to Cash on Delivery)
  Widget _buildPaymentModeCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Scolors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Scolors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomText(
            "Payment Method",
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Scolors.black,
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: Scolors.orange, width: 1.5),
              borderRadius: BorderRadius.circular(12),
              color: Scolors.orange.withOpacity(0.05),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.payments_outlined,
                  color: Scolors.orange,
                  size: 26,
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        "Cash On Delivery (COD)",
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Scolors.black,
                      ),
                      SizedBox(height: 2),
                      CustomText(
                        "Pay via Cash or UPI at your doorstep.",
                        fontSize: 12,
                        color: Scolors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                ),
                Radio<int>(
                  value: 1,
                  groupValue: 1,
                  onChanged: (_) {},
                  activeColor: Scolors.orange,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Promos & Offers Section
  Widget _buildOffersCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Scolors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Scolors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.local_offer_outlined,
              color: Colors.green,
              size: 22,
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  "Promo Code Applied",
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Scolors.black,
                ),
                SizedBox(height: 2),
                CustomText(
                  "Save ₹59.70 with code FOODYSPOT",
                  fontSize: 12,
                  color: Scolors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const CustomText(
              "FOODYSPOT",
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
        ],
      ),
    );
  }

  // Tipping Valet Section
  Widget _buildValetTipCard(OrderController controller) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Scolors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Scolors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomText(
            "Tip Your Delivery Partner",
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Scolors.black,
          ),
          const SizedBox(height: 6),
          CustomText(
            "100% of your tip will go directly to our delivery executive.",
            fontSize: 12,
            color: Scolors.black.withOpacity(0.5),
            fontWeight: FontWeight.w500,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildTipChip(controller, 20, "images/Cool Drink.png", Icons.local_drink),
              _buildTipChip(controller, 30, "images/Muffin.png", Icons.cake),
              _buildTipChip(controller, 40, "images/Donut.png", Icons.donut_large),
              _buildTipChip(controller, 80, "images/Gift Icon.png", Icons.card_giftcard),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTipChip(OrderController controller, int amt, String imagePath, IconData fallbackIcon) {
    return Obx(() {
      final isSelected = controller.tipAmount.value == amt;
      return Expanded(
        child: CustomInkWell(
          onTap: () {
            // Toggle selection
            if (controller.tipAmount.value == amt) {
              controller.tipAmount.value = 0;
            } else {
              controller.tipAmount.value = amt;
            }
          },
          borderRadius: BorderRadius.circular(16),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: isSelected ? Scolors.orange.withOpacity(0.1) : Scolors.white,
              border: Border.all(
                color: isSelected ? Scolors.orange : Scolors.black.withOpacity(0.1),
                width: 1.5,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Image.asset(
                  imagePath,
                  height: 28,
                  width: 28,
                  errorBuilder: (context, error, stackTrace) => Icon(
                    fallbackIcon,
                    size: 24,
                    color: isSelected ? Scolors.orange : Scolors.grey,
                  ),
                ),
                const SizedBox(height: 6),
                CustomText(
                  "₹$amt",
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Scolors.orange : Scolors.black,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }

  // Emergency prioritisation card
  Widget _buildEmergencyCard(OrderController controller) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Scolors.orange.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Scolors.orange.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Obx(() => Checkbox(
                value: controller.emergencySelected.value,
                onChanged: (bool? value) {
                  controller.emergencySelected.value = value ?? false;
                },
                activeColor: Scolors.orange,
                checkColor: Scolors.white,
              )),
              const Expanded(
                child: CustomText(
                  "Is this order related to an emergency?",
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Scolors.orange,
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 48.0, top: 4.0),
            child: CustomText(
              "Your order will be prepared and delivered on top priority. Contactless delivery will be enforced.",
              fontSize: 12,
              color: Scolors.black.withOpacity(0.6),
              fontWeight: FontWeight.w500,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  // Special / Voice Instructions Card
  Widget _buildInstructionsCard(OrderController controller) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Scolors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Scolors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomText(
            "Instructions",
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Scolors.black,
          ),
          const SizedBox(height: 12),
          CustomTextField(
            controller: controller.cookingInstructionsController,
            hintText: "Add cooking instructions (optional)...",
            prefixIcon: const Icon(Icons.description_outlined, size: 20),
          ),
          const SizedBox(height: 10),
          CustomTextField(
            controller: controller.deliveryInstructionsController,
            hintText: "Add delivery instructions (e.g. Ring bell)...",
            prefixIcon: const Icon(Icons.directions_run_outlined, size: 20),
          ),
        ],
      ),
    );
  }

  // Price Transaction breakdown card
  Widget _buildTransactionBreakdown(OrderController controller, DataService data) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Scolors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Scolors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Obx(() {
        final subtotal = data.cartItems.isEmpty
            ? data.amt.value
            : data.cartItems.fold<int>(0, (sum, item) => sum + (item.amt * item.quantity));
        
        final gst = (subtotal * 0.05).round();
        const delivery = 25;
        final tip = controller.tipAmount.value;
        final total = subtotal + gst + delivery + tip;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CustomText(
              "Billing Summary",
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Scolors.black,
            ),
            const SizedBox(height: 16),
            _buildPriceRow("Item Subtotal", "₹$subtotal", isBold: false),
            const SizedBox(height: 10),
            _buildPriceRow("Delivery Fee", "₹25", isBold: false),
            const SizedBox(height: 10),
            _buildPriceRow("GST (5%)", "₹$gst", isBold: false),
            if (tip > 0) ...[
              const SizedBox(height: 10),
              _buildPriceRow("Valet Tip", "₹$tip", isBold: false, color: Scolors.orange),
            ],
            const Divider(height: 24, thickness: 1.5),
            _buildPriceRow("Grand Total", "₹$total", isBold: true, color: Scolors.orange),
          ],
        );
      }),
    );
  }

  Widget _buildPriceRow(String left, String right, {required bool isBold, Color? color}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(
          left,
          fontSize: isBold ? 16 : 14,
          fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
          color: isBold ? Scolors.black : Scolors.black.withOpacity(0.6),
        ),
        CustomText(
          right,
          fontSize: isBold ? 18 : 14,
          fontWeight: FontWeight.bold,
          color: color ?? Scolors.black,
        ),
      ],
    );
  }

  // Real-Time Status Tracking view after confirmation
  Widget _buildTrackingStatusView(OrderController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Live Countdown Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Scolors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Scolors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(
                    "Estimated Arrival",
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Scolors.grey,
                  ),
                  CustomText(
                    "25 - 30 mins",
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Scolors.orange,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Progress bar
              Obx(() {
                final status = controller.deliveryStatus.value;
                double progressVal = 0.15;
                if (status == 'preparing') progressVal = 0.45;
                if (status == 'out_for_delivery') progressVal = 0.8;
                if (status == 'delivered') progressVal = 1.0;

                return ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progressVal,
                    backgroundColor: Scolors.orange.withOpacity(0.15),
                    color: Scolors.orange,
                    minHeight: 8,
                  ),
                );
              }),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(Icons.restaurant, color: Scolors.orange, size: 20),
                  const SizedBox(width: 8),
                  Obx(() {
                    final status = controller.deliveryStatus.value;
                    String statusText = "Order confirmed. Starting preparation...";
                    if (status == 'preparing') statusText = "The kitchen is preparing your order";
                    if (status == 'out_for_delivery') statusText = "Valet is delivering your order";
                    if (status == 'delivered') statusText = "Order successfully delivered! Enjoy!";

                    return CustomText(
                      statusText,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Scolors.black.withOpacity(0.7),
                    );
                  }),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Live Stepper Status Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Scolors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Scolors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomText(
                "Order Status",
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Scolors.black,
              ),
              const SizedBox(height: 20),
              Obx(() {
                final status = controller.deliveryStatus.value;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildStatusStep(
                      title: "Order Confirmed",
                      subtitle: "Your payment via Cash on Delivery is confirmed",
                      isCompleted: true,
                      isActive: false,
                    ),
                    _buildStatusLine(isCompleted: status != 'confirmed'),
                    _buildStatusStep(
                      title: "Preparing Food",
                      subtitle: "The chef is crafting your fresh meal",
                      isCompleted: status == 'out_for_delivery' || status == 'delivered',
                      isActive: status == 'preparing',
                    ),
                    _buildStatusLine(isCompleted: status == 'out_for_delivery' || status == 'delivered'),
                    _buildStatusStep(
                      title: "Out for Delivery",
                      subtitle: "Our valet Ramesh Kumar will pick up your meal",
                      isCompleted: status == 'delivered',
                      isActive: status == 'out_for_delivery',
                    ),
                    _buildStatusLine(isCompleted: status == 'delivered'),
                    _buildStatusStep(
                      title: "Delivered",
                      subtitle: "Contactless drop-off at your door",
                      isCompleted: false,
                      isActive: status == 'delivered',
                      isLast: true,
                    ),
                  ],
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Delivery Valet Profile Card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Scolors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Scolors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Obx(() {
            final status = controller.deliveryStatus.value;
            // The call button is enabled ONLY when status is out_for_delivery or delivered
            final isCallEnabled = (status == 'out_for_delivery' || status == 'delivered');

            return Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: Scolors.orange.withOpacity(0.15),
                  child: const Icon(Icons.person, color: Scolors.orange, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const CustomText(
                        "Ramesh Kumar",
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Scolors.black,
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 14),
                          const SizedBox(width: 4),
                          CustomText(
                            "4.8 Delivery Partner",
                            fontSize: 12,
                            color: Scolors.black.withOpacity(0.6),
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                AppIconButton(
                  icon: Icons.phone_in_talk,
                  color: isCallEnabled ? Scolors.orange : Colors.grey,
                  backgroundColor: isCallEnabled 
                      ? Scolors.orange.withOpacity(0.1) 
                      : Colors.grey.withOpacity(0.1),
                  onPressed: isCallEnabled
                      ? () {
                          Get.snackbar(
                            "Calling Valet",
                            "Dialing Ramesh Kumar (+91 9876543210)...",
                            backgroundColor: Scolors.orange,
                            colorText: Scolors.white,
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        }
                      : () {
                          Get.snackbar(
                            "Calling Unavailable",
                            "You can call Ramesh once your order is Out for Delivery.",
                            backgroundColor: Colors.grey[800],
                            colorText: Scolors.white,
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        },
                ),
              ],
            );
          }),
        ),
      ],
    );
  }

  Widget _buildStatusStep({
    required String title,
    required String subtitle,
    required bool isCompleted,
    required bool isActive,
    bool isLast = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isCompleted
                    ? Colors.green
                    : (isActive ? Scolors.orange : Colors.grey.withOpacity(0.3)),
                border: isActive
                    ? Border.all(color: Scolors.orange.withOpacity(0.3), width: 4)
                    : null,
              ),
              child: isCompleted
                  ? const Icon(Icons.check, color: Scolors.white, size: 14)
                  : null,
            ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                title,
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: isCompleted || isActive ? Scolors.black : Scolors.grey,
              ),
              const SizedBox(height: 2),
              CustomText(
                subtitle,
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: isCompleted || isActive ? Scolors.black.withOpacity(0.5) : Scolors.grey.withOpacity(0.7),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatusLine({required bool isCompleted}) {
    return Container(
      width: 2,
      height: 24,
      margin: const EdgeInsets.only(left: 10, top: 4, bottom: 4),
      color: isCompleted ? Colors.green : Colors.grey.withOpacity(0.3),
    );
  }

  // Order Confirmed Success Modal
  void _showOrderConfirmedPopup(BuildContext context, OrderController controller) {
    final overlay = Overlay.of(context);
    late OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) => Stack(
        children: [
          Positioned.fill(
            child: Container(color: Colors.black54),
          ),
          Center(
            child: Material(
              color: Colors.transparent,
              child: Container(
                width: 320,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Scolors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_circle_outline,
                        color: Colors.green,
                        size: 64,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const CustomText(
                      "ORDER CONFIRMED",
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Scolors.black,
                    ), 
                    const SizedBox(height: 10),
                    const CustomText(
                      "Your order was successfully placed. Our delivery partner will deliver it within 35 minutes. Thank you!",
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Scolors.grey,
                      height: 1.4,
                      textAlign: TextAlign.center,
                    ), 
                    const SizedBox(height: 24),
                    CustomButton(
                      text: "Okay",
                      onPressed: () {
                        overlayEntry.remove();
                        // Empty dynamic cart on order success
                        Get.find<DataService>().clearCart();
                        // Switch active screen state to Tracking mode and start delivery progress simulation
                        controller.orderPlaced.value = true;
                        controller.startSimulatedDeliveryProgress();
                      },
                      width: double.infinity,
                      height: 50,
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );

    overlay.insert(overlayEntry);
  }
}
