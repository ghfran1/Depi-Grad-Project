import 'package:cached_network_image/cached_network_image.dart';
import 'package:depi/features/category/controler/category_cubit.dart';
import 'package:depi/features/category/controler/category_cubit_states.dart';
import 'package:depi/features/category/views/widgets/product_by_categoty_photo.dart';
import 'package:depi/features/home/controler/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class Categories extends StatelessWidget {
  const Categories({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return BlocBuilder<CategoryCubit, CategoryStates>(
      builder: (context, state) {
        var cubit = CategoryCubit.get(context);
        var homeCubit = HomeCubit.get(context);

        return SizedBox(
          width: double.infinity,
          height: 150.h,
          child: Padding(
            padding: EdgeInsets.only(left: 8.w),
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: cubit.categories.length,
              separatorBuilder: (context, index) =>
                  SizedBox(width: 15.w),
              itemBuilder: (context, index) => GestureDetector(
                onTap: () {
                  cubit.getProductOfCategory(
                    cubit.categories[index].name,
                    homeCubit.products,
                  );
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const ProductByCategotyPhoto(),
                    ),
                  );
                },
                child: SizedBox(
                  width: 128.w,
                  child: CachedNetworkImage(
                    imageUrl: cubit.categories[index].image,
                    placeholder: (context, url) => Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Shimmer.fromColors(
                          baseColor: isDarkMode ? Colors.grey.shade800 : Colors.grey[300]!,
                          highlightColor: isDarkMode ? Colors.grey.shade700 : Colors.grey[100]!,
                          child: Container(
                            height: 100.h,
                            width: 100.h,
                            decoration: BoxDecoration(
                              color: isDarkMode ? Colors.grey.shade900 : Colors.white,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                    imageBuilder: (context, imageProvider) => Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          height: 100.h,
                          width: 100.h,
                          decoration: BoxDecoration(
                            border: Border.all(
                              width: 1,
                              color: isDarkMode 
                                  ? Colors.blueAccent.withAlpha(70)
                                  : const Color(0xff004182).withAlpha(70),
                            ),
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image: imageProvider,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        SizedBox(height: 5.h),
                        Text(
                          cubit.categories[index].name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: isDarkMode 
                                ? Colors.white 
                                : const Color.fromRGBO(6, 0, 79, 1),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}