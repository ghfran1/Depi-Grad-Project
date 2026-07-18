import 'package:depi/core/cash/cache_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:depi/features/cart/controller/cart_cubit.dart';

class CheckoutScreen extends StatelessWidget {
  final double subtotal;
  final double discount;
  final double shipping;

  const CheckoutScreen({
    super.key,
    required this.subtotal,
    required this.discount,
    required this.shipping,
  });

  @override
  Widget build(BuildContext context) {
    final total = subtotal - discount + shipping;

    // 1. فحص حالة الثيم الحالي (دارك مود ولا لا؟)
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      // 2. تغيير خلفية الشاشة والـ AppBar بناءً على الثيم
      backgroundColor: isDark ? const Color(0xFF121212) : Colors.white,
      appBar: AppBar(
        title: Text(
          "Checkout",
          style: TextStyle(
            color: isDark ? Colors.white : const Color(0xff06004F),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: isDark ? const Color(0xFF121212) : Colors.white,
        foregroundColor: isDark ? Colors.white : const Color(0xff004182),
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.all(20.r),
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(22.r),
                  decoration: BoxDecoration(
                    // 3. تعديل خلفية كارت ملخص الطلب والـ Shadow
                    color: isDark ? const Color(0xFF1E1E1E) : const Color(0xffF8F9FB),
                    borderRadius: BorderRadius.circular(20.r),
                    boxShadow: [
                      BoxShadow(
                        color: isDark ? Colors.black38 : Colors.black.withOpacity(.05),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.receipt_long_rounded,
                        // 4. تفتيح لون الأيقونة في الدارك مود لتكون مريحة
                        color: isDark ? const Color(0xFF64B5F6) : const Color(0xff004182),
                        size: 42.sp,
                      ),
                      SizedBox(height: 10.h),
                      Text(
                        "Order Summary",
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                          color: isDark ? const Color(0xFF64B5F6) : const Color(0xff004182),
                        ),
                      ),
                      SizedBox(height: 28.h),
                      
                      // 5. تمرير حالة الـ Dark Mode للـ rows لتغيير ألوان النصوص والأسعار
                      _row("Subtotal", subtotal, isDark),
                      SizedBox(height: 16.h),
                      _row("Discount", -discount, isDark),
                      SizedBox(height: 16.h),
                      _row("Shipping", shipping, isDark),
                      SizedBox(height: 20.h),
                      
                      Divider(color: isDark ? Colors.white24 : Colors.grey[300]),
                      SizedBox(height: 20.h),
                      
                      _row("Total", total, isDark, isTotal: true),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              width: double.infinity,
              height: 55.h,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  // 6. زرار التأكيد متناسق مع الدارك مود
                  backgroundColor: isDark ? const Color(0xFF0D47A1) : const Color(0xff004182),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                ),
                onPressed: () async {
                  int orderNumber =
                      CacheHelper.getData(key: 'orderNumber') ?? 100;

                  await context.read<CartCubit>().clearCart();

                  if (!context.mounted) return;

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.green,
                      content: Text(
                        "Order #$orderNumber confirmed successfully 🎉",
                      ),
                    ),
                  );

                  await CacheHelper.saveData(
                    key: 'orderNumber',
                    value: orderNumber + 1,
                  );

                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                child: Text(
                  "Confirm Order",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // أضفنا باراميتر الـ isDark هنا للتحكم في الألوان
  Widget _row(String title, double value, bool isDark, {bool isTotal = false}) {
    // تحديد لون النص الأساسي ولون السعر بناءً على نوع الصف وحالة الثيم
    Color textColor = isDark ? Colors.white : const Color(0xff06004F);
    Color priceColor = isDark ? Colors.white : const Color(0xff06004F);

    if (isTotal && isDark) {
      priceColor = const Color(0xFF64B5F6); // تمييز المجموع الكلي بلون أزرق سماوي في الدارك مود
    }

    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: isTotal ? 18.sp : 15.sp,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
            color: textColor,
          ),
        ),
        const Spacer(),
        Text(
          "EGP ${value.toStringAsFixed(0)}",
          style: TextStyle(
            fontSize: isTotal ? 18.sp : 15.sp,
            fontWeight: FontWeight.bold,
            color: priceColor,
          ),
        ),
      ],
    );
  }
}