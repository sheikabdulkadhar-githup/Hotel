import 'package:flutter/material.dart';
import 'package:foodies/core/commonwidgets/custom_app_bar.dart';
import 'package:foodies/core/commonwidgets/custom_text.dart';
import 'package:foodies/core/commonwidgets/custom_text_field.dart';
import 'package:foodies/core/commonwidgets/app_icon_button.dart';
import 'package:foodies/core/commonwidgets/custom_inkwell.dart';
import 'package:foodies/core/routes/app_routes.dart';
import 'package:foodies/core/services/data_service.dart';
import 'package:foodies/core/theme/scolors.dart';
import 'package:foodies/features/search/controller/search_controller.dart'
    as search_controller;
import 'package:get/get.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<search_controller.SearchController>();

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
        title: "Search Hotels",
        foregroundColor: Scolors.black,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(
                () => CustomTextField(
                  controller: controller.searchController,
                  onChanged: controller.performSearch,
                  hintText: 'Search for your favorite hotel...',
                  prefixIcon: const Icon(
                    Icons.search,
                    size: 22,
                    color: Scolors.black,
                  ),
                  suffixIcon: controller.searchQuery.value.isNotEmpty
                      ? AppIconButton(
                          icon: Icons.clear,
                          color: Scolors.grey,
                          onPressed: () {
                            controller.searchController.clear();
                            controller.performSearch('');
                          },
                        )
                      : null,
                ),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Scolors.orange,
                        ),
                      ),
                    );
                  }

                  final list = controller.filteredHotels;

                  if (list.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.storefront_outlined,
                            size: 64,
                            color: Scolors.black.withOpacity(0.3),
                          ),
                          const SizedBox(height: 16),
                          const CustomText(
                            'No Hotels Found',
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Scolors.black,
                          ),
                          const SizedBox(height: 8),
                          CustomText(
                            'Try checking the spelling or search something else',
                            fontSize: 14,
                            color: Scolors.black.withOpacity(0.5),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: list.length,
                    itemBuilder: (context, index) {
                      final hotel = list[index];
                      return Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: Scolors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Scolors.black.withOpacity(0.04),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: CustomInkWell(
                          onTap: () {
                            final data = Get.find<DataService>();
                            data.hname.value = hotel.name;
                            data.hotelName.value = hotel.name;
                            data.pic.value = hotel.image;

                            Get.snackbar(
                              'Selected',
                              'Welcome to ${hotel.name}',
                              snackPosition: SnackPosition.TOP,
                              backgroundColor: Scolors.orange,
                              colorText: Scolors.white,
                            );
                            Get.toNamed(AppRoutes.menu);
                          },
                          borderRadius: BorderRadius.circular(16),
                          enableScaleAnimation: true,
                          scaleFactor: 0.98,
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.asset(
                                    hotel.image,
                                    width: 70,
                                    height: 70,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        width: 70,
                                        height: 70,
                                        color: Scolors.orange.withOpacity(0.1),
                                        child: const Icon(
                                          Icons.restaurant,
                                          color: Scolors.orange,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      CustomText(
                                        hotel.name,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Scolors.black,
                                      ),
                                      const SizedBox(height: 6),
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.star,
                                            color: Scolors.yellow,
                                            size: 16,
                                          ),
                                          const SizedBox(width: 4),
                                          CustomText(
                                            "${hotel.rating}",
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                            color: Scolors.black,
                                          ),
                                          const SizedBox(width: 16),
                                          const Icon(
                                            Icons.timer_outlined,
                                            color: Scolors.grey,
                                            size: 15,
                                          ),
                                          const SizedBox(width: 4),
                                          CustomText(
                                            hotel.deliveryTime,
                                            fontSize: 12,
                                            color: Scolors.grey,
                                          ),
                                        ],
                                      ),
                                    ],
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
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
