import 'package:flutter/material.dart';
import 'package:foodies/core/commonwidgets/custom_app_bar.dart';
import 'package:foodies/core/commonwidgets/custom_text.dart';
import 'package:foodies/core/commonwidgets/custom_button.dart';
import 'package:foodies/core/commonwidgets/app_icon_button.dart';
import 'package:foodies/core/routes/app_routes.dart';
import 'package:foodies/core/services/data_service.dart';
import 'package:foodies/core/theme/scolors.dart';
import 'package:get/get.dart';

class SelectedScreen extends StatelessWidget {
  const SelectedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = Get.find<DataService>();

    return Scaffold(
      backgroundColor: Scolors.background,
      appBar: CustomAppBar(
        backgroundColor: Colors.transparent,
        elevation: false,
        leading: AppIconButton(
          onPressed: () => Get.back(),
          icon: Icons.arrow_back_ios_new,
          color: Scolors.black,
        ),
        title: "Payment Details",
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Slogan
                const Padding(
                  padding: EdgeInsets.only(bottom: 16.0),
                  child: CustomText(
                    "You deserve a better meal",
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Scolors.black,
                  ),
                ),

                // Hotel detail header
                Container(
                  padding: const EdgeInsets.all(16),
                  margin: const EdgeInsets.only(bottom: 20),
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
                          color: Scolors.orange.withOpacity(0.15),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.restaurant,
                          color: Scolors.orange,
                          size: 26,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              "Ordering From",
                              fontSize: 12,
                              color: Scolors.black.withOpacity(0.5),
                              fontWeight: FontWeight.w600,
                            ),
                            const SizedBox(height: 2),
                            Obx(
                              () => CustomText(
                                data.hotelName.value,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Scolors.black,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Selected Foods Details Section
                const CustomText(
                  "Selected Foods",
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Scolors.black,
                ),
                const SizedBox(height: 10),

                Obx(() {
                  if (data.cartItems.isEmpty) {
                    // Fallback to single item if cart is empty
                    return _buildFoodItemCard(
                      name: data.hname.value.isNotEmpty
                          ? data.hname.value
                          : "Delicious Meal",
                      image: data.pic.value.isNotEmpty
                          ? data.pic.value
                          : "assets/images/placeholder.png",
                      price: data.amt.value,
                      quantity: 1,
                    );
                  }

                  return Column(
                    children: data.cartItems.map((item) {
                      return _buildFoodItemCard(
                        name: item.name,
                        image: item.pic,
                        price: item.amt,
                        quantity: item.quantity,
                      );
                    }).toList(),
                  );
                }),

                const SizedBox(height: 20),

                // Delivery Information Card
                const CustomText(
                  "Delivery Information",
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Scolors.black,
                ),
                const SizedBox(height: 10),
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
                  child: Column(
                    children: [
                      _buildInfoRow(Icons.person_outline, "Name", "Sheik"),
                      const Divider(height: 20, thickness: 1),
                      _buildInfoRow(
                        Icons.phone_outlined,
                        "Phone No.",
                        "+91 3245789612",
                      ),
                      const Divider(height: 20, thickness: 1),
                      _buildInfoRow(
                        Icons.location_on_outlined,
                        "Address",
                        "Okkur",
                      ),
                      const Divider(height: 20, thickness: 1),
                      _buildInfoRow(
                        Icons.home_outlined,
                        "House No.",
                        "1/141 Morai City",
                      ),
                      const Divider(height: 20, thickness: 1),
                      _buildInfoRow(
                        Icons.location_city_outlined,
                        "City",
                        "Pudukkottai",
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Details Transaction Card
                const CustomText(
                  "Transaction Details",
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Scolors.black,
                ),
                const SizedBox(height: 10),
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
                    final subtotal = data.cartItems.isEmpty
                        ? data.amt.value
                        : data.cartItems.fold<int>(
                            0,
                            (sum, item) => sum + (item.amt * item.quantity),
                          );

                    final gst = (subtotal * 0.05).round();
                    const delivery = 25;
                    final total = subtotal + gst + delivery;

                    // Sync the data service totals
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      data.total.value = "$total";
                    });

                    return Column(
                      children: [
                        _buildPriceRow("Subtotal", "₹$subtotal", isBold: false),
                        const SizedBox(height: 10),
                        _buildPriceRow(
                          "Delivery Fee",
                          "₹$delivery",
                          isBold: false,
                        ),
                        const SizedBox(height: 10),
                        _buildPriceRow("GST (5%)", "₹$gst", isBold: false),
                        const Divider(height: 24, thickness: 1.5),
                        _buildPriceRow(
                          "Total Price",
                          "₹$total",
                          isBold: true,
                          color: Scolors.orange,
                        ),
                      ],
                    );
                  }),
                ),

                const SizedBox(height: 32),

                // Checkout Now Button
                CustomButton(
                  text: "Pay & Checkout Now",
                  icon: Icons.payment,
                  onPressed: () {
                    Get.toNamed(AppRoutes.order);
                  },
                  height: 54,
                  width: double.infinity,
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Reusable component: Food Item Card
  Widget _buildFoodItemCard({
    required String name,
    required String image,
    required int price,
    required int quantity,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Scolors.white,
        borderRadius: BorderRadius.circular(16),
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
          // Food Image
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image(
              image: AssetImage(image),
              height: 64,
              width: 64,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                color: Scolors.orange.withOpacity(0.1),
                height: 64,
                width: 64,
                child: const Icon(
                  Icons.fastfood,
                  color: Scolors.orange,
                  size: 28,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          // Food Name & Price Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  name,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Scolors.black,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                CustomText(
                  "₹$price x $quantity",
                  fontSize: 14,
                  color: Scolors.black.withOpacity(0.6),
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),
          ),
          // Total price of the item row
          CustomText(
            "₹${price * quantity}",
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Scolors.black,
          ),
        ],
      ),
    );
  }

  // Reusable component: Info Row with Icon
  Widget _buildInfoRow(IconData icon, String title, String value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Scolors.black.withOpacity(0.5)),
        const SizedBox(width: 12),
        CustomText(
          title,
          fontSize: 14,
          color: Scolors.black.withOpacity(0.5),
          fontWeight: FontWeight.w500,
        ),
        const Spacer(),
        CustomText(
          value,
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Scolors.black,
        ),
      ],
    );
  }

  // Reusable component: Price Row
  Widget _buildPriceRow(
    String left,
    String right, {
    required bool isBold,
    Color? color,
  }) {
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
}
