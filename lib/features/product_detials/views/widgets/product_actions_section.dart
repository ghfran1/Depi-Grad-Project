import 'package:depi/features/cart/controller/cart_cubit.dart';
import 'package:depi/features/cart/controller/cart_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductDetailsActions extends StatelessWidget {
  const ProductDetailsActions({
    super.key,
    required this.onAddToCart,
    required this.onIncrease,
    required this.onDecrease,
    required this.count,
    required this.productId,
  });

  final VoidCallback onAddToCart;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final int count;
  final String productId;

  @override
  Widget build(BuildContext context) {
    // التحقق من وضع الـ Dark Mode الحالي
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    // تحديد اللون الأساسي للعناصر (أزرق فاتح في الدارك، وأزرق غامق في اللايت)
    final primaryColor = isDarkMode ? const Color(0xFF64B5F6) : const Color.fromRGBO(0, 65, 130, 1);

    return Material(
      // لون خلفية الشريط السفلي حسب المود
      color: isDarkMode ? const Color(0xFF121B2A) : Colors.white,
      elevation: 12,
      shadowColor: isDarkMode ? Colors.black38 : Colors.black12,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 16.h),
          child: Row(
            children: [
              Container(
                height: 52.h,
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: primaryColor,
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: onDecrease,
                      child: Icon(
                        Icons.remove,
                        color: primaryColor,
                        size: 20.sp,
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Text(
                      "$count",
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w700,
                        color: primaryColor,
                      ),
                    ),
                    SizedBox(width: 16.w),
                    GestureDetector(
                      onTap: onIncrease,
                      child: Icon(
                        Icons.add,
                        color: primaryColor,
                        size: 20.sp,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(width: 12.w),

              Expanded(
                child: BlocBuilder<CartCubit, CartStates>(
                  builder: (context, state) {
                    final isLoading =
                        context.watch<CartCubit>().loadingProducts[productId] ??
                        false;

                    return SizedBox(
                      height: 52.h,
                      child: ElevatedButton(
                        onPressed: isLoading ? null : onAddToCart,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        child: isLoading
                            ? SizedBox(
                                width: 22.w,
                                height: 22.h,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  // لون مؤشر التحميل يتغير ليناسب لون الزرار وخلفيته
                                  color: isDarkMode ? Colors.black : Colors.white,
                                ),
                              )
                            : Text(
                                "Add to Cart",
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w700,
                                  // لون النص يصبح أسود في الدارك مود لتحقيق تباين مريح مع الأزرق الفاتح
                                  color: isDarkMode ? Colors.black : Colors.white,
                                ),
                              ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}