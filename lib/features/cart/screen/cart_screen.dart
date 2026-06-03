import 'package:flutter/material.dart';
import 'package:foodies/core/commonwidgets/app_icon_button.dart';
import 'package:foodies/core/commonwidgets/custom_app_bar.dart';
import 'package:foodies/core/commonwidgets/custom_button.dart';
import 'package:foodies/core/commonwidgets/custom_inkwell.dart';
import 'package:foodies/core/commonwidgets/custom_text.dart';
import 'package:foodies/core/commonwidgets/custom_text_field.dart';
import 'package:foodies/core/models/cart_item_model.dart';
import 'package:foodies/core/routes/app_routes.dart';
import 'package:foodies/core/services/data_service.dart';
import 'package:foodies/core/theme/scolors.dart';
import 'package:foodies/features/home/controller/home_controller.dart';
import 'package:get/get.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  late final TextEditingController promoController;

  @override
  void initState() {
    super.initState();
    promoController = TextEditingController();
  }

  @override
  void dispose() {
    promoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final data = Get.find<DataService>();

    return Scaffold(
      backgroundColor: Scolors.background,
      appBar: CustomAppBar(
        title: "My Cart",
        backgroundColor: Colors.transparent,
        foregroundColor: Scolors.black,
        elevation: false,
        leading: AppIconButton(
          icon: Icons.arrow_back,
          color: Scolors.black,
          onPressed: () => Get.back(),
        ),
        actions: [
          AppIconButton(
            icon: Icons.more_horiz,
            color: Scolors.black,
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Scolors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Scolors.black.withOpacity(0.06),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Scolors.black.withOpacity(0.03),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Scolors.orange.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.location_on,
                        color: Scolors.orange,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const CustomText(
                            "Delivery Address",
                            color: Scolors.grey,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                          const SizedBox(height: 2),
                          Obx(() {
                            String address = "Okkur, Pudukkottai";
                            try {
                              final currentLoc = Get.find<HomeController>()
                                  .currentLocationName
                                  .value;
                              if (currentLoc != null && currentLoc.isNotEmpty) {
                                address = currentLoc;
                              }
                            } catch (_) {}
                            return CustomText(
                              address,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Scolors.black,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            );
                          }),
                        ],
                      ),
                    ),
                    CustomButton(
                      text: "Change",
                      type: ButtonType.text,
                      textColor: Scolors.orange,
                      onPressed: () {
                        try {
                          Get.find<HomeController>().fetchCityLocation();
                        } catch (_) {}
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: CustomTextField(
                controller: promoController,
                hintText: "Apply Promo Code...",
                prefixIcon: const Icon(
                  Icons.local_offer_outlined,
                  color: Scolors.orange,
                  size: 20,
                ),
                suffixIcon: Container(
                  margin: const EdgeInsets.only(right: 8, top: 4, bottom: 4),
                  child: CustomButton(
                    text: "Apply",
                    onPressed: () {},
                    width: 80,
                    height: 36,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: Obx(() {
                final cartList = data.cartItems;

                if (cartList.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.shopping_cart_outlined,
                          size: 64,
                          color: Scolors.grey.withOpacity(0.5),
                        ),
                        const SizedBox(height: 16),
                        const CustomText(
                          'Your cart is empty',
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Scolors.grey,
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  itemCount: cartList.length,
                  itemBuilder: (context, index) {
                    final item = cartList[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: Container(
                        height: 90,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Scolors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: Scolors.black.withOpacity(0.06),
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Scolors.black.withOpacity(0.02),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image(
                                image: AssetImage(item.pic),
                                height: 74,
                                width: 74,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    Container(
                                      color: Scolors.orange.withOpacity(0.1),
                                      height: 74,
                                      width: 74,
                                      child: const Icon(
                                        Icons.fastfood,
                                        color: Scolors.orange,
                                      ),
                                    ),
                              ),
                            ),
                            const SizedBox(width: 12),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CustomText(
                                    item.name,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Scolors.black,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    children: [
                                      _buildQtyButton(Icons.remove, () {
                                        data.remove(item);
                                      }),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10.0,
                                        ),
                                        child: CustomText(
                                          "${item.quantity}",
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: Scolors.black,
                                        ),
                                      ),
                                      _buildQtyButton(Icons.add, () {
                                        data.addItem(item);
                                      }),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AppIconButton(
                                  icon: Icons.delete_outline,
                                  size: 18,
                                  color: Scolors.black.withOpacity(0.35),
                                  onPressed: () {
                                    data.removeItem(item.name);
                                  },
                                ),
                                const Spacer(),
                                CustomText(
                                  "₹${item.amt * item.quantity}",
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Scolors.black,
                                ),
                              ],
                            ),
                            const SizedBox(width: 4),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Obx(() {
        if (data.cartItems.isEmpty) {
          return const SizedBox.shrink();
        }
        return _buildSummaryCard(data);
      }),
    );
  }

  Widget _buildQtyButton(IconData icon, VoidCallback onTap) {
    return CustomInkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      enableScaleAnimation: true,
      scaleFactor: 0.9,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Scolors.background,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Scolors.black.withOpacity(0.08)),
        ),
        child: Icon(icon, size: 14, color: Scolors.black),
      ),
    );
  }

  Widget _buildSummaryCard(DataService data) {
    return Obx(() {
      final subtotal = data.cartItems.fold<int>(
        0,
        (sum, item) => sum + (item.amt * item.quantity),
      );
      final gst = (subtotal * 0.05).round();
      const delivery = 25;
      final total = subtotal + gst + delivery;

      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Scolors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          border: Border(
            top: BorderSide(color: Scolors.black.withOpacity(0.08), width: 1.5),
          ),
          boxShadow: [
            BoxShadow(
              color: Scolors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const CustomText(
                    "Subtotal",
                    fontSize: 12,
                    color: Scolors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                  CustomText(
                    "₹$subtotal",
                    fontSize: 12,
                    color: Scolors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(
                    "Delivery Fee",
                    fontSize: 12,
                    color: Scolors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                  CustomText(
                    "₹25",
                    fontSize: 12,
                    color: Scolors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const CustomText(
                    "GST (5%)",
                    fontSize: 12,
                    color: Scolors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                  CustomText(
                    "₹$gst",
                    fontSize: 12,
                    color: Scolors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ],
              ),
              const Divider(height: 16, thickness: 1),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const CustomText(
                    "Total Amount",
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Scolors.black,
                  ),
                  CustomText(
                    "₹$total",
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Scolors.orange,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              CustomButton(
                text: "Proceed to Checkout (₹$total)",
                onPressed: () {
                  if (data.cartItems.isEmpty) {
                    Get.snackbar(
                      'Error',
                      'Your cart is empty',
                      snackPosition: SnackPosition.TOP,
                      backgroundColor: Scolors.orange,
                      colorText: Scolors.white,
                    );
                    return;
                  }

                  final firstItem = data.cartItems.first;
                  data.updateData(
                    firstItem.name,
                    firstItem.amt * firstItem.quantity,
                    firstItem.pic,
                  );

                  Get.toNamed(AppRoutes.selected);
                },
                fullWidth: true,
                height: 44,
              ),
            ],
          ),
        ),
      );
    });
  }
}
