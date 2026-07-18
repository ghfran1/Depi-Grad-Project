import 'package:depi/features/cart/controller/promo_codes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PromoCodeSection extends StatefulWidget {
  final Function(int discount) onApply;

  const PromoCodeSection({super.key, required this.onApply});

  @override
  State<PromoCodeSection> createState() => _PromoCodeSectionState();
}

class _PromoCodeSectionState extends State<PromoCodeSection> {
  final promoController = TextEditingController();

  void applyPromo() {
    String enteredCode = promoController.text.trim();

    final promo = promoCodes.firstWhere(
      (element) => element.code == enteredCode,
      orElse: () => PromoCodeModel(code: "", discount: 0),
    );

    if (promo.discount > 0) {
      widget.onApply(promo.discount);
    } else {
      print("Invalid Promo Code");
    }
  }

  @override
  Widget build(BuildContext context) {
    // التحقق من وضع الـ Dark Mode الحالي
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: promoController,
              // تغيير لون كتابة النص داخل الحقل بناءً على المود
              style: TextStyle(
                color: isDarkMode ? Colors.white : const Color(0xff06004F),
                fontSize: 15.sp,
              ),
              decoration: InputDecoration(
                hintText: "Promo Code",
                // تغيير لون الـ hintText في الدارك مود
                hintStyle: TextStyle(
                  color: isDarkMode ? Colors.grey[400] : const Color(0xffA0A0A0),
                ),
                border: InputBorder.none,
              ),
            ),
          ),

          SizedBox(width: 12.w),

          SizedBox(
            width: 88.w,
            height: 29.h,
            child: ElevatedButton(
              onPressed: applyPromo,
              style: ElevatedButton.styleFrom(
                // خلفية الزرار: أزرق فاتح في الدارك، وأزرق غامق في اللايت
                backgroundColor: isDarkMode ? const Color(0xFF64B5F6) : const Color(0xFF004182),
                elevation: 0,
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                  side: BorderSide(
                    // تعديل لون الحافة ليناسب المود المحيط به
                    color: isDarkMode ? const Color(0xFF64B5F6) : const Color(0xff06004F),
                    width: 1.2,
                  ),
                ),
              ),
              child: Text(
                "Apply",
                style: TextStyle(
                  // لون النص: أسود في الدارك لمزيد من التباين، وأبيض في اللايت
                  color: isDarkMode ? Colors.black : Colors.white,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    promoController.dispose();
    super.dispose();
  }
}