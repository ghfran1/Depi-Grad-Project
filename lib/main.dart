//import 'dart:developer';
import 'package:depi/features/category/controler/category_cubit.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:depi/core/blocObserver/blocObsever.dart';
import 'package:depi/core/cash/cache_helper.dart';
import 'package:depi/core/networks/remote/api_service.dart';
import 'package:depi/core/networks/remote/dio_helper.dart';

import 'package:depi/features/auth/manager/auth_cubit.dart';
import 'package:depi/features/auth/presentation/views/sign_in_view.dart';
//import 'package:depi/features/cart/views/cart_screen.dart';
import 'package:depi/features/cart/controller/cart_cubit.dart';
import 'package:depi/features/home/controler/home_cubit.dart';
import 'package:depi/features/layout/controler/layout_cubit.dart';
import 'package:depi/features/layout/views/shop_layout.dart';
//import 'package:depi/features/product_detials/views/product_details_screen.dart';
import 'package:depi/features/wishlist/controller/wishlist_cubit.dart';
import 'package:depi/features/onboarding/onboarding_screen.dart';
import 'package:depi/features/setting/controller/theme_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = MyBlocObserver();
  await CacheHelper.init();
  DioHelper.init();

  bool showOnboarding = CacheHelper.getData(key: 'showOnboarding') ?? true;
  bool isLoggedIn = CacheHelper.getData(key: 'isLoggedIn') ?? false;

  runApp(Main(isLoggedIn: isLoggedIn, showOnboarding: showOnboarding));
}

class Main extends StatelessWidget {
  final bool isLoggedIn;
  final bool showOnboarding;

  const Main({
    super.key,
    required this.isLoggedIn,
    required this.showOnboarding,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthCubit(ApiService(Dio()))),
        BlocProvider(create: (context) => LayoutCubit()),
        BlocProvider(create: (context) => HomeCubit()..getProductData()),
        BlocProvider(create: (context) => CategoryCubit()..getCategorData()),
        BlocProvider(create: (context) => WishlistCubit()),
        BlocProvider(
          create: (context) => CartCubit()..getCart(showLoading: false),
        ),
        // 1. ضفنا الـ ThemeCubit هنا علشان يكون متاح في التطبيق كله
        BlocProvider(create: (context) => ThemeCubit()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(412, 924),
        minTextAdapt: true,
        builder: (context, child) {
          // 2. لفينا الـ MaterialApp بـ BlocBuilder علشان يسمع تغييرات الـ Dark Mode فوراً
          return BlocBuilder<ThemeCubit, bool>(
            builder: (context, isDarkMode) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                
                // 3. ثيم الـ Light Mode الافتراضي
                theme: ThemeData(
                  brightness: Brightness.light,
                  scaffoldBackgroundColor: Colors.white,
                  cardColor: Colors.white,
                ),
                
                // 4. ثيم الـ Dark Mode
                darkTheme: ThemeData(
                  brightness: Brightness.dark,
                  scaffoldBackgroundColor: const Color(0xFF121212), // أسود مريح للعين
                  cardColor: const Color(0xFF1E1E1E), // رمادي داكن للكروت
                ),
                
                // 5. السطر المسؤول عن التبديل التلقائي بناءً على الـ Cubit
                themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light, 
                
                home: showOnboarding
                    ? const OnboardingScreen()
                    : (isLoggedIn ? const Shoplayout() : const SignInView()),
              );
            },
          );
        },
      ),
    );
  }
}