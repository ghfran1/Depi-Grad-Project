import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../controller/cart_cubit.dart';

class CartItemCard extends StatefulWidget {
  final VoidCallback onDelete;
  final Function(int) onQuantityChanged;
  final dynamic product;

  const CartItemCard({
    super.key,
    required this.product,
    required this.onDelete,
    required this.onQuantityChanged,
  });

  @override
  State<CartItemCard> createState() => _CartItemCardState();
}

class _CartItemCardState extends State<CartItemCard> {
  late int count;
  late int stock;

  @override
  void initState() {
    super.initState();

    count = widget.product['count'];
    stock = widget.product['product']['quantity'];
  }

  @override
  Widget build(BuildContext context) {
    // 1. التحقق من وضع الـ Dark Mode الحالي
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    // 2. تجهيز لوحة الألوان لتتغير ديناميكياً
    final cardBgColor = isDarkMode ? const Color(0xFF1E293B) : Colors.white;
    final titleTextColor = isDarkMode ? Colors.white : const Color(0xff06004F);
    final brandTextColor = isDarkMode ? Colors.grey[400] : const Color(0xff9B9B9B);
    final primaryBlueColor = isDarkMode ? const Color(0xFF64B5F6) : const Color(0xff004CFF);
    final shadowColor = isDarkMode ? Colors.black.withOpacity(0.3) : Colors.black.withOpacity(0.10);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      width: double.infinity,
      height: 120.h,
      decoration: BoxDecoration(
        color: cardBgColor, // خلفية الكارت
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: shadowColor, // الـ Shadow بيبقى أغمق شوية في الدارك عشان يدي عمق
            blurRadius: 35,
            spreadRadius: 2,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15.r),
            child: Image.network(
              widget.product['product']['imageCover'],
              width: 93.w,
              height: 93.h,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.product['product']['title'],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16.sp,
                    color: titleTextColor, // لون العنوان الرئيسي
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  widget.product['product']['brand']['name'],
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: brandTextColor, // لون البراند
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  "EGP ${widget.product['price'] * count}",
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w700,
                    color: titleTextColor, // لون السعر
                  ),
                ),
              ],
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: widget.onDelete,
                child: Icon(
                  Icons.close,
                  color: titleTextColor, // لون زر الإغلاق
                  size: 25.sp,
                ),
              ),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      if (count > 1) {
                        setState(() {
                          count--;
                        });
                        widget.onQuantityChanged(widget.product['price']);

                        context.read<CartCubit>().updateCartQuantity(
                              widget.product['product']['id'],
                              count,
                              stock,
                            );
                      } else {
                        widget.onDelete();
                      }
                    },
                    child: Container(
                      width: 28.w,
                      height: 28.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: cardBgColor, // نفس لون خلفية الكارت عشان يظبط الدارك واللايت
                        border: Border.all(
                          color: primaryBlueColor, // لون الحدود الأزرق الديناميكي
                          width: 1.5,
                        ),
                      ),
                      child: Icon(
                        Icons.remove,
                        color: primaryBlueColor,
                        size: 18.sp,
                      ),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Text(
                    "$count",
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w900,
                      color: titleTextColor, // لون نص العداد الحالي
                    ),
                  ),
                  SizedBox(width: 10.w),
                  GestureDetector(
                    onTap: () {
                      if (count < stock) {
                        setState(() {
                          count++;
                        });
                        widget.onQuantityChanged(widget.product['price']);

                        context.read<CartCubit>().updateCartQuantity(
                              widget.product['product']['id'],
                              count,
                              stock,
                            );
                      }
                    },
                    child: Container(
                      width: 28.w,
                      height: 28.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: primaryBlueColor, // زرار الزيادة واخد اللون الأزرق بالكامل
                      ),
                      child: Icon(
                        Icons.add, 
                        color: isDarkMode ? Colors.black : Colors.white, // النص جوه الـ Button بيعكس عشان يظهر
                        size: 18.sp
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}