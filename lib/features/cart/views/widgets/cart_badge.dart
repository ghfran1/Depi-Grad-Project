import 'package:depi/features/cart/controller/cart_cubit.dart';
import 'package:depi/features/cart/controller/cart_states.dart';
import 'package:depi/features/cart/views/cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CartBadge extends StatelessWidget {
  const CartBadge({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. التحقق من وضع الـ Dark Mode الحالي
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    // 2. تحديد لون أيقونة العربة حسب الـ Mode (أبيض في الدارك، وأزرق التطبيق أو أسود في اللايت)
    final iconColor = isDarkMode ? Colors.white : const Color(0xff004182);

    return BlocBuilder<CartCubit, CartStates>(
      builder: (context, state) {
        int count = 0;

        if (state is CartLoadedState) {
          count = state.cartData['numOfCartItems'];
        }

        return InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartScreen()),
            );
          },
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Padding(
                padding: const EdgeInsets.all(7),
                child: SvgPicture.asset(
                  'assets/svgs/shopingcart.svg',
                  height: 25.h,
                  width: 25.w,
                  // تلوين الـ SVG ديناميكياً ليناسب الخلفية
                  colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
                ),
              ),
              if (count > 0)
                Positioned(
                  right: -6,
                  top: -6,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(
                      color: Colors.red, // بتفضل حمراء عشان الـ Notification Alert يفضل واضح
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      "$count",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}