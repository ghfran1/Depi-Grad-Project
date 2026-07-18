import 'package:depi/core/networks/remote/dio_helper.dart';
import 'package:depi/core/networks/remote/product_model.dart';
//import 'package:depi/features/cart/views/cart_screen.dart';
import 'package:depi/features/category/views/widgets/categoryitem.dart';
import 'package:depi/features/category/views/widgets/display_item.dart';
import 'package:depi/features/home/views/widgets/search_tap.dart';
import 'package:depi/features/layout/controler/layout_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
//import 'package:flutter_svg/svg.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  int selectedIndex = 0;
  bool isLoading = true;
  String? errorMessage;
  List<Product> allProducts = [];

  final List<String> categories = [
    "Men's Fashion",
    "Women's Fashion",
    "Skincare",
    "Beauty",
    "Headphones",
    "Cameras",
    "Laptops & Electronics",
    "Baby & Toys",
  ];

  @override
  void initState() {
    super.initState();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });
    try {
      final response = await DioHelper.getData(
        url: '/api/v1/products',
        queryParameters: {'limit': 100},
      );
      final List data = response.data['data'];
      setState(() {
        allProducts = data.map((json) => Product.fromJson(json)).toList();
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Failed to load products';
        isLoading = false;
      });
    }
  }

  List<Product> get filteredProducts {
    final selectedCategory = categories[selectedIndex].toLowerCase();

    return allProducts.where((p) {
      final backendCategory = p.category.name.toLowerCase();

      // Special handling for "Women's Fashion"
      if (selectedCategory.contains("women's")) {
        return backendCategory.contains('women');
      }
      // Special handling for "Men's Fashion" category to avoid matching "
      if (selectedCategory.contains("men's")) {
        return backendCategory.contains('men') &&
            !backendCategory.contains('women');
      }

      // Special handling for "Laptops & Electronics" category
      if (selectedCategory.contains("electronics")) {
        return backendCategory.contains('electronics') ||
            backendCategory.contains('laptops');
      }

      return backendCategory == selectedCategory ||
          backendCategory.contains(selectedCategory) ||
          selectedCategory.contains(backendCategory);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    // 1. التحقق من وضع الـ Dark Mode الحالي في التطبيق
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    // 2. تجهيز الألوان بشكل ديناميكي لتدعم الوضعين (Light & Dark)
    final scaffoldBgColor = isDarkMode ? const Color(0xFF121212) : Colors.white;
    final sidebarBgColor = isDarkMode ? const Color(0xFF1E293B) : const Color(0x80DBE4ED);
    final primaryThemeColor = isDarkMode ? const Color(0xFF64B5F6) : const Color(0xff004182);
    final borderThemeColor = isDarkMode ? Colors.white24 : const Color(0xff004182).withAlpha(45);
    final emptyStateTextColor = isDarkMode ? Colors.grey[400] : Colors.grey[600];

    return Scaffold(
      backgroundColor: scaffoldBgColor, // الخلفية تتغير حسب الـ Mode
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(child: const Searchtap()),
                  const SizedBox(width: 12),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: MediaQuery.of(context).size.width * 0.36,
                      decoration: BoxDecoration(
                        color: sidebarBgColor, // لون السايد بار يتغير حسب الـ Mode
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(12),
                          bottomLeft: Radius.circular(12),
                        ),
                        border: Border(
                          top: BorderSide(
                            color: borderThemeColor,
                            width: 1.5,
                          ),
                          left: BorderSide(
                            color: borderThemeColor,
                            width: 1.5,
                          ),
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(12),
                          bottomLeft: Radius.circular(12),
                        ),
                        child: ListView.builder(
                          itemCount: categories.length,
                          itemBuilder: (context, index) {
                            return CategoryItem(
                              title: categories[index],
                              isSelected: selectedIndex == index,
                              onTap: () {
                                setState(() {
                                  selectedIndex = index;
                                });
                              },
                            );
                          },
                        ),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 12.0,
                              bottom: 8.0,
                              right: 8.0,
                            ),
                            child: Text(
                              "products of ${categories[selectedIndex]}",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: primaryThemeColor, // اللون يتغير حسب الـ Mode
                              ),
                            ),
                          ),
                          Expanded(
                            child: isLoading
                                ? Center(
                                    child: CircularProgressIndicator(
                                      color: primaryThemeColor,
                                    ),
                                  )
                                : errorMessage != null
                                    ? Center(child: Text(errorMessage!))
                                    : filteredProducts.isEmpty
                                        ? Center(
                                            child: Padding(
                                              padding: const EdgeInsets.all(16.0),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Icon(
                                                    Icons.shopping_bag_outlined,
                                                    size: 64,
                                                    color: primaryThemeColor.withAlpha(100),
                                                  ),
                                                  const SizedBox(height: 16),
                                                  Text(
                                                    'Coming Soon!',
                                                    style: TextStyle(
                                                      fontSize: 18,
                                                      fontWeight: FontWeight.bold,
                                                      color: primaryThemeColor,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 6),
                                                  Text(
                                                    'We are adding new items to this category shortly.',
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      color: emptyStateTextColor,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 24),
                                                  OutlinedButton.icon(
                                                    onPressed: () {
                                                      context
                                                          .read<LayoutCubit>()
                                                          .changebottomstate(0);
                                                    },
                                                    icon: const Icon(
                                                      Icons.arrow_back,
                                                      size: 16,
                                                    ),
                                                    label: const Text('Back to Home'),
                                                    style: OutlinedButton.styleFrom(
                                                      foregroundColor: primaryThemeColor,
                                                      side: BorderSide(
                                                        color: primaryThemeColor,
                                                      ),
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(20),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          )
                                        : ListView.builder(
                                            padding: const EdgeInsets.only(
                                              left: 8,
                                              top: 4,
                                            ),
                                            itemCount: filteredProducts.length,
                                            itemBuilder: (context, index) {
                                              // سيبنا الـ ProductCard زي ما هي بناءً على طلبكِ
                                              return ProductCard(
                                                product: filteredProducts[index],
                                              );
                                            },
                                          ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}