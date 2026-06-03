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
import 'package:foodies/features/menu/controller/menu_controller.dart'
    as menu_controller;
import 'package:foodies/features/menu/model/menu_item_model.dart';
import 'package:get/get.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<menu_controller.MenuController>();
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Scolors.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: Obx(() {
          final currentHotelName = controller.hotelName.value.isNotEmpty
              ? controller.hotelName.value
              : "Eat Healthy";
          return CustomAppBar(
            backgroundColor: Colors.transparent,
            foregroundColor: Scolors.black,
            elevation: false,
            leading: AppIconButton(
              icon: Icons.arrow_back,
              color: Scolors.black,
              onPressed: () => Get.back(),
            ),
            title: currentHotelName,
          );
        }),
      ),
      body: SafeArea(
        child: Obx(() {
          final items = controller.filteredMenuItems;

          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 10.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CustomText(
                    "Eat Healthy",
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Scolors.black,
                  ),

                  const CustomText(
                    "pudukkottai tamilnadu",
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    color: Scolors.black,
                  ),

                  const SizedBox(height: 12),

                  Center(
                    child: SegmentedButton<int>(
                      emptySelectionAllowed: false,
                      segments: [
                        ButtonSegment(
                          value: 1,
                          label: CustomText(
                            'DELIVERY',
                            fontSize: w > 400 ? 13 : 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        ButtonSegment(
                          value: 2,
                          label: CustomText(
                            'DINNING',
                            fontSize: w > 400 ? 13 : 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        ButtonSegment(
                          value: 3,
                          label: CustomText(
                            'REVIEWS',
                            fontSize: w > 400 ? 13 : 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                      style: SegmentedButton.styleFrom(
                        selectedBackgroundColor: Scolors.black,
                        selectedForegroundColor: Scolors.white,
                        backgroundColor: const Color.fromRGBO(240, 235, 235, 1),
                        foregroundColor: const Color.fromARGB(255, 69, 68, 68),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 8,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      selected: {controller.selectedTab.value},
                      onSelectionChanged: (newSelection) {
                        controller.selectedTab.value = newSelection.first;
                      },
                    ),
                  ),

                  const SizedBox(height: 16),

                  Container(
                    height: 46,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(240, 235, 235, 1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.delivery_dining,
                          color: Scolors.black,
                          size: 22,
                        ),
                        SizedBox(width: 12),
                        CustomText(
                          '₹25 distance charge',
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: Scolors.black,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  Row(
                    children: [
                      _buildSquareToggle(
                        value: controller.showVeg.value,
                        onChanged: (val) => controller.toggleVeg(),
                      ),
                      const SizedBox(width: 6),
                      const CustomText(
                        "Veg",
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Scolors.black,
                      ),

                      const SizedBox(width: 14),

                      _buildSquareToggle(
                        value: controller.showNonVeg.value,
                        onChanged: (val) => controller.toggleNonVeg(),
                      ),
                      const SizedBox(width: 6),
                      const CustomText(
                        "Non-Veg",
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Scolors.black,
                      ),

                      const SizedBox(width: 14),

                      Expanded(
                        child: SizedBox(
                          height: 55,
                          child: CustomTextField(
                            controller: controller.searchController,
                            hintText: "Search",
                            prefixIcon: const Icon(
                              Icons.search,
                              color: Color.fromARGB(255, 63, 63, 63),
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  const Divider(
                    thickness: 2,
                    color: Color.fromARGB(255, 220, 220, 220),
                  ),

                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.0),
                    child: CustomText(
                      "All Items",
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Scolors.black,
                    ),
                  ),

                  if (items.isEmpty)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(30.0),
                        child: CustomText(
                          "No menu items match criteria",
                          fontSize: 16,
                          color: Scolors.black,
                        ),
                      ),
                    )
                  else
                    Column(
                      children: items.map((item) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: _buildDishCard(item, controller),
                        );
                      }).toList(),
                    ),
                ],
              ),
            ),
          );
        }),
      ),
      bottomNavigationBar: Obx(() {
        final data = Get.find<DataService>();
        if (data.cartItems.isEmpty) {
          return const SizedBox.shrink();
        }

        final totalItems = data.cartItems.fold<int>(
          0,
          (sum, item) => sum + item.quantity,
        );
        final totalPrice = data.cartItems.fold<int>(
          0,
          (sum, item) => sum + (item.amt * item.quantity),
        );

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Scolors.white,
            boxShadow: [
              BoxShadow(
                color: Scolors.black.withOpacity(0.06),
                blurRadius: 10,
                offset: const Offset(0, -4),
              ),
            ],
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            border: Border(
              top: BorderSide(color: Scolors.black.withOpacity(0.06), width: 1),
            ),
          ),
          child: SafeArea(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      "$totalItems ${totalItems == 1 ? 'item' : 'items'} added",
                      color: Scolors.black.withOpacity(0.6),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                    const SizedBox(height: 2),
                    CustomText(
                      "Total: ₹$totalPrice",
                      color: Scolors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ],
                ),
                CustomButton(
                  text: "Checkout",
                  icon: Icons.arrow_forward,
                  onPressed: () {
                    if (data.cartItems.isNotEmpty) {
                      final firstItem = data.cartItems.first;
                      data.updateData(
                        firstItem.name,
                        firstItem.amt * firstItem.quantity,
                        firstItem.pic,
                      );
                      Get.toNamed(AppRoutes.selected);
                    }
                  },
                  height: 40,
                  width: 130,
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildSquareToggle({
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return CustomInkWell(
      onTap: () => onChanged(!value),
      borderRadius: BorderRadius.circular(4),
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: value ? Scolors.orange : Scolors.white,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: Scolors.black.withOpacity(0.2), width: 1.5),
        ),
        child: value
            ? const Center(
                child: Icon(
                  Icons.check,
                  color: Scolors.white,
                  size: 16,
                  fontWeight: FontWeight.bold,
                ),
              )
            : null,
      ),
    );
  }

  Widget _buildDishCard(
    MenuItemModel item,
    menu_controller.MenuController controller,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Scolors.white.withOpacity(0.9),
        border: Border.all(color: Scolors.black.withOpacity(0.06), width: 1),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Scolors.black.withOpacity(0.02),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomText(
                  item.name,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Scolors.black,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),

                CustomText(
                  "₹${item.price}",
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Scolors.black,
                ),
                const SizedBox(height: 6),

                Row(
                  children: [
                    CustomText(
                      "${item.rating}",
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: Scolors.black,
                    ),
                    const SizedBox(width: 2),
                    const Icon(Icons.star, color: Colors.amber, size: 14),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Scolors.orange.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: const CustomText(
                        "Must try",
                        fontSize: 9,
                        color: Scolors.activeDot,
                        fontWeight: FontWeight.bold,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                CustomText(
                  item.description.isNotEmpty
                      ? item.description
                      : "Hygienic and Organic preferred to make foods... read more",
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                  height: 1.3,
                  color: Scolors.black.withOpacity(0.5),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),

          Column(
            children: [
              Container(
                height: 80,
                width: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: AssetImage(item.image),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Obx(() {
                final data = Get.find<DataService>();
                final index = data.cartItems.indexWhere(
                  (i) => i.name == item.name,
                );
                final inCart = index != -1;

                if (!inCart) {
                  return CustomButton(
                    text: 'ADD +',
                    onPressed: () {
                      final itemCart = CartItem(
                        pic: item.image,
                        name: item.name,
                        amt: item.price,
                      );
                      data.addItem(itemCart);

                      Get.snackbar(
                        'Success',
                        '${item.name} added to cart',
                        snackPosition: SnackPosition.TOP,
                        backgroundColor: Scolors.orange,
                        colorText: Scolors.white,
                      );
                    },
                    width: 74,
                    height: 30,
                  );
                } else {
                  final cartItem = data.cartItems[index];
                  return Container(
                    height: 30,
                    width: 74,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Scolors.white,
                      border: Border.all(color: Scolors.orange, width: 1.5),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: CustomInkWell(
                            onTap: () {
                              data.remove(cartItem);
                            },
                            borderRadius: BorderRadius.circular(10),
                            child: const Center(
                              child: Icon(
                                Icons.remove,
                                size: 14,
                                color: Scolors.orange,
                              ),
                            ),
                          ),
                        ),

                        CustomText(
                          "${cartItem.quantity}",
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Scolors.orange,
                        ),

                        Expanded(
                          child: CustomInkWell(
                            onTap: () {
                              data.addItem(cartItem);
                            },
                            borderRadius: BorderRadius.circular(10),
                            child: const Center(
                              child: Icon(
                                Icons.add,
                                size: 14,
                                color: Scolors.orange,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }
              }),
            ],
          ),
        ],
      ),
    );
  }
}
