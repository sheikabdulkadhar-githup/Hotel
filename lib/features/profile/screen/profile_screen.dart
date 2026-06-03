import 'package:flutter/material.dart';
import 'package:foodies/core/commonwidgets/custom_text.dart';
import 'package:foodies/core/commonwidgets/custom_button.dart';
import 'package:foodies/core/commonwidgets/custom_inkwell.dart';
import 'package:foodies/core/theme/scolors.dart';
import 'package:foodies/features/profile/controller/profile_controller.dart';
import 'package:foodies/features/order/controller/order_controller.dart';
import 'package:foodies/features/order/datasources/order_local_datasource.dart';
import 'package:foodies/features/order/datasources/order_remote_datasource.dart';
import 'package:foodies/features/order/repository/order_repository.dart';
import 'package:foodies/core/network/api_client.dart';
import 'package:foodies/core/services/data_service.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();

    // Self-healing dependency injection registration
    if (!Get.isRegistered<OrderController>()) {
      if (!Get.isRegistered<OrderLocalDataSource>()) {
        Get.lazyPut<OrderLocalDataSource>(() => OrderLocalDataSourceImpl());
      }
      if (!Get.isRegistered<OrderRemoteDataSource>()) {
        Get.lazyPut<OrderRemoteDataSource>(() => OrderRemoteDataSourceImpl(apiClient: ApiClient()));
      }
      if (!Get.isRegistered<OrderRepository>()) {
        Get.lazyPut<OrderRepository>(() => OrderRepositoryImpl(
          localDataSource: Get.find(),
          remoteDataSource: Get.find(),
        ));
      }
      Get.lazyPut<OrderController>(() => OrderController(
        repository: Get.find(),
        dataService: Get.find(),
      ));
    }
    
    final orderController = Get.find<OrderController>();
    final dataService = Get.find<DataService>();
    final w = MediaQuery.of(context).size.width;
    
    return Scaffold(
      backgroundColor: Scolors.background, 
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                const SizedBox(height: 20),
                
                // Screen Title
                const Center(
                  child: CustomText(
                    "Profile Settings", 
                    fontSize: 20, 
                    fontWeight: FontWeight.bold,
                    color: Scolors.black,
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Profile Avatar Stack
                Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Scolors.black.withOpacity(0.08),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const CircleAvatar(
                        radius: 46,
                        backgroundImage: AssetImage("images/profile.png"), 
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: CircleAvatar(
                        radius: 14,
                        backgroundColor: Scolors.white,
                        child: const Icon(
                          Icons.camera_alt, 
                          size: 16,
                          color: Scolors.black,
                        ),
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 12),

                // User Name Label (bound reactively)
                Obx(() => CustomText(
                  controller.userName.value.isNotEmpty 
                      ? controller.userName.value 
                      : "Foodie User", 
                  fontSize: 20, 
                  fontWeight: FontWeight.bold,
                  color: Scolors.black,
                )),
                
                const SizedBox(height: 4),
                
                // User Email Label (bound reactively)
                Obx(() => CustomText(
                  controller.userEmail.value.isNotEmpty 
                      ? controller.userEmail.value 
                      : "user@foodies.com", 
                  fontSize: 13, 
                  fontWeight: FontWeight.w600,
                  color: Scolors.black.withOpacity(0.4),
                )),
                
                const SizedBox(height: 24), 

                // Dynamic Live Active Order Card (Shows when order is active)
                _buildActiveOrderCard(orderController, dataService, w),
                
                const SizedBox(height: 16),

                // Recent Orders Card Section
                _buildRecentOrdersCard(w),
                
                const SizedBox(height: 24),
                
                // Profile Options Section Header
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.0),
                    child: CustomText(
                      "Profile Settings", 
                      fontSize: 14, 
                      fontWeight: FontWeight.bold,
                      color: Scolors.grey,
                    ),
                  ),
                ),
                
                const SizedBox(height: 8),
                
                // Profile Options List
                _detailsItem(Icons.person_outline, "Personal Data"),
                _detailsItem(Icons.settings_outlined, "Settings"),
                _detailsItem(Icons.credit_card_outlined, "Extra Card"),
                
                const SizedBox(height: 20),
                
                // Support Section Header
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.0),
                    child: CustomText(
                      "Support & Legal", 
                      fontSize: 14, 
                      fontWeight: FontWeight.bold,
                      color: Scolors.grey,
                    ),
                  ),
                ),
                
                const SizedBox(height: 8),
                
                // Support Options List
                _detailsItem(Icons.help_center_outlined, "Help Center"),
                _detailsItem(Icons.delete_forever_outlined, "Request Account Deletion"),
                _detailsItem(Icons.info_outline, "About Foodies"),
                
                const SizedBox(height: 32),
                
                // Sign Out Button
                CustomButton(
                  text: "Sign Out",
                  type: ButtonType.outline,
                  onPressed: () {
                    controller.logout();
                  },
                  textColor: Colors.redAccent,
                  borderColor: Colors.redAccent,
                  width: 220,
                  height: 48,
                ),
                
                // Add bottom safety padding to prevent overlap with the CurvedNavigationBar
                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Dynamic active order card builder
  Widget _buildActiveOrderCard(OrderController orderController, DataService dataService, double w) {
    return Obx(() {
      if (!orderController.orderPlaced.value) {
        return const SizedBox.shrink();
      }

      final status = orderController.deliveryStatus.value;
      String statusText = "Order Confirmed";
      Color statusColor = Colors.blue;
      if (status == 'preparing') {
        statusText = "Preparing Food";
        statusColor = Colors.orange;
      } else if (status == 'out_for_delivery') {
        statusText = "Out for Delivery";
        statusColor = Colors.purple;
      } else if (status == 'delivered') {
        statusText = "Delivered";
        statusColor = Colors.green;
      }

      final foodName = dataService.hname.value.isNotEmpty ? dataService.hname.value : "Delicious Meal";
      final foodPic = dataService.pic.value.isNotEmpty ? dataService.pic.value : "images/orderlist/pic1.png";
      final totalPrice = dataService.total.value.isNotEmpty ? dataService.total.value : "720";

      return Card(
        elevation: 2,
        color: Scolors.white,
        shadowColor: Scolors.black.withOpacity(0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const CustomText(
                        "Live Active Order",
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Scolors.black,
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: statusColor.withOpacity(0.12),
                    ),
                    child: CustomText(
                      statusText,
                      color: statusColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
              const Divider(height: 24, thickness: 1),
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image(
                      image: AssetImage(foodPic),
                      height: 64,
                      width: 64,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: Scolors.orange.withOpacity(0.1),
                        height: 64,
                        width: 64,
                        child: const Icon(Icons.restaurant, color: Scolors.orange),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          foodName,
                          color: Scolors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        CustomText(
                          "Grand Total: ₹$totalPrice",
                          color: Scolors.black.withOpacity(0.6),
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    });
  }

  // Recent/Past orders card builder
  Widget _buildRecentOrdersCard(double w) {
    return Card(
      elevation: 2,
      color: Scolors.white,
      shadowColor: Scolors.black.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const CustomText(
                  "Recent Orders",
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Scolors.black,
                ),
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const CustomText(
                    "See All",
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Scolors.orange,
                  ),
                ),
              ],
            ),
            const Divider(height: 20, thickness: 1),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const CustomText(
                  "Order ID: #FDS88833",
                  color: Scolors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.green.withOpacity(0.12),
                  ),
                  child: const CustomText(
                    "Delivered",
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: const Image(
                    image: AssetImage("images/orderlist/pic1.png"),
                    height: 60,
                    width: 60,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        "Burger With Crispy Chicken",
                        color: Scolors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 4),
                      CustomText(
                        "₹720.00 • 2 items",
                        color: Scolors.grey,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helper widget to render custom profile details list items
  Widget _detailsItem(IconData icon, String label) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Scolors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Scolors.black.withOpacity(0.02),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: CustomInkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: Scolors.orange.withOpacity(0.1),
                radius: 18,
                child: Icon(
                  icon, 
                  color: Scolors.orange,
                  size: 18,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: CustomText(
                  label,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Scolors.black,
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios, 
                size: 14,
                color: Scolors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
