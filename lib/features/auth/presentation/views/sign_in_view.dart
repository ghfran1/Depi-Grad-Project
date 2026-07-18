import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/cash/cache_helper.dart'; 
import '../../manager/auth_cubit.dart';
import '../../manager/auth_state.dart';
import '../widgets/custom_text_field.dart';
import 'sign_up_view.dart';
import 'package:depi/features/layout/views/shop_layout.dart';
import 'forgot_password_view.dart'; 

class SignInView extends StatefulWidget {
  const SignInView({super.key});

  @override
  State<SignInView> createState() => _SignInViewState();
}

class _SignInViewState extends State<SignInView> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isPasswordHidden = true; 

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthSuccess) {
            CacheHelper.saveData(key: 'isLoggedIn', value: true);

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Login Success!.'),
                  backgroundColor: Colors.green,

              ),
            );
            
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const Shoplayout()),
            );
          } else if (state is AuthFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error: ${state.errMessage}'),
              backgroundColor: Colors.red,),
            );
          }
        },





        
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 60),
                  
                Center(
  child: Text(
    'STORE',
    style: TextStyle(
      color: AppColors.white,
      fontSize: 40,
      fontWeight: FontWeight.bold,
      letterSpacing: 2,
    ),
  ),
),
                  const SizedBox(height: 40),
                  const Text(
                    'Welcome Back To Store', 
                    style: TextStyle(color: AppColors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const Text(
                    'Please sign in with your mail', 
                    style: TextStyle(color: AppColors.white, fontSize: 14),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    'Email / User Name', 
                    style: TextStyle(color: AppColors.white, fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  CustomTextField(
                    hintText: 'enter your name or email', 
                    controller: emailController,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Password', 
                    style: TextStyle(color: AppColors.white, fontSize: 16),
                  ),
                  const SizedBox(height: 10),



                  
                  CustomTextField( //"ده حقل إدخال كلمة المرور."
                    hintText: 'enter your password', 
                    controller: passwordController,//"بربط الحقل بالـ Controller علشان أقدر أقرأ قيمة الباسورد وأتعامل معاها."
                    isPassword: isPasswordHidden, 
                    suffixIcon: IconButton(
                      icon: Icon(
                        isPasswordHidden ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                        color: AppColors.primaryColor, 
                      ),
                      onPressed: () {
                        setState(() {
                          isPasswordHidden = !isPasswordHidden;
                        });
                      },
                    ),
                  ),

                  
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const ForgotPasswordView()),
                        );
                      },
                      child: const Text(
                        'Forgot password', 
                        style: TextStyle(
                          color: AppColors.white,
                          decoration: TextDecoration.underline, 
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      ),
                      onPressed: state is AuthLoading 
                          ? null 
                          : () {
                              BlocProvider.of<AuthCubit>(context).login(
                                email: emailController.text.trim(),
                                password: passwordController.text.trim(),
                              );
                            },
                      child: state is AuthLoading 
                          ? const CircularProgressIndicator(color: AppColors.primaryColor)
                          : const Text(
                              'Login', 
                              style: TextStyle(color: AppColors.primaryColor, fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const SignUpView()));
                      },
                      child: const Text(
                        "Don't have an account? Create Account", 
                        style: TextStyle(color: AppColors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}