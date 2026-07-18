import 'package:depi/core/networks/remote/product_model.dart';
import 'package:depi/features/cart/controller/cart_cubit.dart';
import 'package:depi/features/wishlist/controller/wishlist_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WishListCard extends StatelessWidget {
  final Product product;
  const WishListCard({required this.product, super.key});

  @override
  Widget build(BuildContext context) {
    const borderWidth = 1.5;
    final outerRadius = 20.r;

    // 1. فحص حالة الثيم الحالي (دارك مود ولا لا؟)
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: 135.h,
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      decoration: BoxDecoration(
        // 2. تغيير خلفية الكارت بناءً على الثيم
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(outerRadius),
        border: Border.all(
          // 3. جعل لون الحواف أكثر هدوءاً في الدارك مود
          color: isDark 
              ? Colors.white.withOpacity(0.15) 
              : const Color(0xff004182).withOpacity(0.3),
          width: borderWidth,
        ),
      ),
      padding: const EdgeInsets.only(right: borderWidth),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(outerRadius - borderWidth),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: 120.w,
              child: Image.network(
                product.imagecover,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    Icon(Icons.broken_image, size: 50, color: isDark ? Colors.grey : Colors.grey[400]),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  top: 14.h,
                  bottom: 14.h,
                  left: 8.w,
                  right: 14.w,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            product.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                              // 4. لون العنوان يقلب أبيض في الدارك مود
                              color: isDark ? Colors.white : const Color(0xff06004F),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            context.read<WishlistCubit>().toggleWishlist(
                              product,
                            );
                          },
                          child: Container(
                            padding: EdgeInsets.all(6.r),
                            decoration: BoxDecoration(
                              // 5. تعديل خلفية دائرة أيقونة المفضلة والـ shadow بتاعها
                              color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: isDark ? Colors.black26 : Colors.black12,
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.favorite,
                              // 6. الأيقونة تنور بلون فاتح أو تفضل باللون الأزرق حسب الثيم
                              color: isDark ? const Color(0xFFFF4D6D) : const Color(0xff004182),
                              size: 22,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 18),
                        SizedBox(width: 4.w),
                        Text(
                          "${product.ratingsAverage}",
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            // 7. لون نص التقييم
                            color: isDark ? Colors.white70 : const Color(0xff06004F),
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          "(${product.ratingsQuantity})",
                          style: TextStyle(fontSize: 13.sp, color: isDark ? Colors.grey[500] : Colors.grey),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              "EGP ${product.price}",
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                // 8. لون السعر الحالي
                                color: isDark ? const Color(0xFF64B5F6) : const Color(0xff06004F),
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              "EGP ${(product.price * 1.25).toStringAsFixed(0)}",
                              style: TextStyle(
                                fontSize: 12.sp,
                                // 9. لون السعر القديم المشطوب
                                color: isDark 
                                    ? Colors.white.withOpacity(0.4) 
                                    : const Color(0xff06004F).withOpacity(0.6),
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 38.h,
                          child: ElevatedButton(
                            onPressed: () {
                              context.read<CartCubit>().addToCart(
                                product.id,
                                1,
                                product.quantity,
                              );

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    '${product.title} added to cart!',
                                    style: TextStyle(fontSize: 14.sp),
                                  ),
                                  backgroundColor: Colors.green,
                                  duration: const Duration(seconds: 1),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              // 10. زرار إضافة السلة يتماشى مع الدارك مود بلمسة أنيقة
                              backgroundColor: isDark ? const Color(0xFF0D47A1) : const Color(0xff004182),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18.r),
                              ),
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              elevation: 0,
                            ),
                            child: Text(
                              "Add to Cart",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}