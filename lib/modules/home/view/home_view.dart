import 'package:flutter/material.dart';
import '../../../config/translations/strings_enum.dart';
import 'package:get/get.dart';

import 'widget/laptop_item.dart';
import '../controllers/home_controller.dart';
import 'package:flutter_application_1/modules/cart/controllers/cart_controller.dart';

import 'widget/banner_section.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final CartController cartController = Get.find<CartController>();

    return Scaffold(
        appBar: AppBar(
          title: const Text("Laptop Store"),
          actions: [
            IconButton(
              icon: const Icon(Icons.shopping_cart),
              onPressed: () {
                Get.toNamed('/cart');  // Điều hướng đến trang giỏ hàng
              },
            ),
          ],
        ),
        body: ListView(
            children: [
            Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
            const SizedBox(height: 16),
        BannerSection(controller: controller),
        const SizedBox(height: 12),
        Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4),
            child: const Text(
            "New Laptops",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
        ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
        child: Column(
          children: [
            GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
                mainAxisExtent: 250,
              ),
              itemCount: controller.laptops.length,
              shrinkWrap: true,
              primary: false,
              itemBuilder: (context, index) {
                return LaptopItemWidget(
                  laptop: controller.laptops[index],
                );
              },
            ),
            const SizedBox(height: 20),
      Obx(() {
        return Text(
          "Total Items in Cart: ${cartController.carts.length}",
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        );
      }),

          ],
        ),
      ),
    ],
    ),
    ],
    ),
    );
  }
  }
