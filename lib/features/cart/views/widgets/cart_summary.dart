import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:depi/features/cart/views/widgets/order_confirmation_dialog.dart';
import 'package:depi/features/cart/views/checkout_screen.dart';

class CartSummary extends StatelessWidget {
  final double totalPrice;
  final int discount;

  const CartSummary({
    super.key,
    required this.totalPrice,
    required this.discount,
  });

  @override
  Widget build(BuildContext context) {
    print("CartSummary totalPrice = $totalPrice");

    double discountValue = (totalPrice * discount) / 100;
    double shipping = totalPrice > 0 ? 50 : 0;
    double finalTotal = totalPrice - discountValue + shipping;

    // التحقق من وضع الـ Dark Mode الحالي داخل الـ build مباشرة
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF1E293B) : const Color(0xffF8F9FB),
        borderRadius: BorderRadius.circular(18.r),
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,

        children: [
          _summaryRow(context, 'Subtotal', 'EGP ${totalPrice.toStringAsFixed(0)}'),

          SizedBox(height: 10.h),

          if (discount > 0)
            _summaryRow(
              context,
              'Discount',
              '- EGP ${discountValue.toStringAsFixed(0)}',
              isDiscount: true,
            ),

          SizedBox(height: 10.h),

          _summaryRow(context, 'Shipping', 'EGP ${shipping.toStringAsFixed(0)}'),

          Divider(
            height: 24.h,
            color: isDarkMode ? Colors.white24 : null,
          ),

          _summaryRow(
            context,
            'Total',
            'EGP ${finalTotal.toStringAsFixed(0)}',
            isTotal: true,
          ),

          SizedBox(height: 18.h),

          SizedBox(
            width: double.infinity,
            height: 52.h,
            child: ElevatedButton(
              onPressed: () {
                if (totalPrice <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Please add at least one product to your cart',
                      ),
                    ),
                  );
                  return;
                }

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CheckoutScreen(
                      subtotal: totalPrice,
                      discount: discountValue,
                      shipping: shipping,
                    ),
                  ),
                );
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: isDarkMode ? const Color(0xFF64B5F6) : const Color(0xff004182),
                elevation: 0,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14.r),
                ),
              ),

              child: Text(
                "Checkout",
                style: TextStyle(
                  color: isDarkMode ? Colors.black : Colors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ممررنا الـ BuildContext عشان يقدر يقرأ حالة الثيم من غير تعريف متغيرات برة
  Widget _summaryRow(BuildContext context, String title, String value, {bool isTotal = false, bool isDiscount = false}) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    // تحديد لون النص الأساسي بناءً على المود
    final defaultTextColor = isDarkMode ? Colors.white : const Color(0xff06004F);
    final labelColor = isDarkMode ? Colors.grey[300]! : const Color(0xff06004F);

    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: isTotal ? 16.sp : 14.sp,
            fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
            color: isTotal ? defaultTextColor : labelColor,
          ),
        ),

        const Spacer(),

        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 17.sp : 14.sp,
            fontWeight: FontWeight.w700,
            color: isDiscount 
                ? (isDarkMode ? Colors.red[300] : Colors.red) 
                : defaultTextColor,
          ),
        ),
      ],
    );
  }
}