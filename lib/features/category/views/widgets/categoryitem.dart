import 'package:flutter/material.dart';

class CategoryItem extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryItem({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // تحديد ما إذا كان التطبيق في الوضع الداكن حالياً
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return InkWell(
      onTap: onTap,
      child: Container(
        // تعديل لون الخلفية للعنصر المحدد بناءً على الثيم
        color: isSelected 
            ? (isDarkMode ? Colors.grey.shade900 : Colors.white) 
            : Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        child: Row(
          children: [
            if (isSelected)
              Container(
                width: 6,
                height: 35,
                decoration: BoxDecoration(
                  // خط التحديد الجانبي بيتحول للون أزرق فاتح واضح في الـ Dark Mode
                  color: isDarkMode ? Colors.blueAccent : const Color(0xff004182),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),

            if (isSelected) const SizedBox(width: 8),

            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 13,
                  // لون النص بيتحول للأبيض في الـ Dark Mode
                  color: isDarkMode ? Colors.white : const Color(0xff004182),
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}