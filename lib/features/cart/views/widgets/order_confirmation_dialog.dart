import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void showOrderConfirmationDialog(
  BuildContext context, {
  required double subtotal,
  required double discount,
  required double total,
}) {
  showDialog(
    context: context,
    builder: (context) {
      
      final isDarkMode = Theme.of(context).brightness == Brightness.dark;

      return AlertDialog(
       
        backgroundColor: isDarkMode ? const Color(0xFF1E293B) : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),

        title: Center(
          child: Text(
            "Order Summary",
            style: TextStyle(
              fontSize: 20.sp, 
              fontWeight: FontWeight.bold,
              color: isDarkMode ? Colors.white : Colors.black, 
            ),
          ),
        ),

        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _row(context, "Subtotal", "EGP ${subtotal.toStringAsFixed(0)}"),

            SizedBox(height: 10.h),

            _row(
              context, 
              "Discount", 
              "- EGP ${discount.toStringAsFixed(0)}", 
              isDiscount: true,
            ),

            SizedBox(height: 10.h),

            _row(context, "Shipping", "EGP 50"),

            Divider(
              height: 25.h,
              color: isDarkMode ? Colors.white24 : null, 
            ),

            _row(context, "Total", "EGP ${total.toStringAsFixed(0)}", isTotal: true),
          ],
        ),

        actions: [
          SizedBox(
            width: double.infinity, 
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: isDarkMode ? const Color(0xFF64B5F6) : const Color(0xff004182),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),

              onPressed: () {
                Navigator.pop(context);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("✅ Order Confirmed Successfully")),
                );

                print("========== ORDER ==========");
                print("Subtotal : $subtotal");
                print("Discount : $discount");
                print("Total : $total");
                print("============================");
              },

              child: Text(
                "Confirm Order",
                style: TextStyle(
                  color: isDarkMode ? Colors.black : Colors.white, 
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      );
    },
  );
}


Widget _row(BuildContext context, String title, String value, {bool isTotal = false, bool isDiscount = false}) {
  final isDarkMode = Theme.of(context).brightness == Brightness.dark;
  
  // تحديد الألوان ديناميكياً
  final defaultTextColor = isDarkMode ? Colors.white : Colors.black;
  final labelColor = isDarkMode ? Colors.grey[300]! : Colors.black87;

  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,

    children: [
      Text(
        title, 
        style: TextStyle(
          fontWeight: isTotal ? FontWeight.w700 : FontWeight.w600,
          color: isTotal ? defaultTextColor : labelColor,
        ),
      ),

      Text(
        value,
        style: TextStyle(
          fontWeight: FontWeight.w700,
          color: isDiscount 
              ? (isDarkMode ? Colors.red[300] : Colors.red) 
              : defaultTextColor,
        ),
      ),
    ],
  );
}