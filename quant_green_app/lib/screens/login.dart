import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:quant_green_app/screens/dashboard.dart';
import 'package:quant_green_app/theme/app_theme.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppTheme.background,

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const Spacer(flex: 3),

              //The Logo
              FadeInDown(
                duration: const Duration(milliseconds: 800),
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.bottomRight,
                  children: [
                    Container(
                      height: 84,
                      width: 84,
                      decoration: BoxDecoration(
                        color: AppTheme.primaryGreen,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.primaryGreen.withOpacity(0.4),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Icon(
                          FontAwesomeIcons.leaf,
                          color: Colors.white,
                          size: 40,
                        ),
                      ),
                    ),

                    Positioned(
                      bottom: -4,
                      right: -4,
                      child: Container(
                        height: 26,
                        width: 26,
                        decoration: BoxDecoration(
                          color: AppTheme.googleBlue,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: height * 0.035),

              FadeInDown(
                delay: const Duration(milliseconds: 200),
                child: Text("QuantGreen", style: textTheme.displayMedium),
              ),

              SizedBox(height: height * 0.025),

              FadeInDown(
                delay: Duration(milliseconds: 200),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40),
                  child: Text(
                    "Track your carbon footprint with every transaction",
                    textAlign: TextAlign.center,
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppTheme.textGrey,
                    ),
                  ),
                ),
              ),

              Spacer(flex: 2),

              FadeInUp(
                delay: Duration(milliseconds: 400),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DashboardScreen(),
                        ),
                      );
                    },
                    icon: SvgPicture.asset(
                      'assets/logos/google.svg',
                      width: 40,
                    ),
                    label: Text(
                      "Sign in with Google",
                      style: textTheme.bodyLarge?.copyWith(
                        color: AppTheme.textBlack,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: height * 0.01),

              FadeInUp(
                delay: Duration(milliseconds: 400),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DashboardScreen(),
                        ),
                      );
                    },
                    icon: SvgPicture.asset("assets/logos/apple.svg"),
                    label: Text(
                      "Sign in with Apple",
                      style: textTheme.bodyLarge?.copyWith(
                        color: AppTheme.textBlack,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: height * 0.07),

              Text(
                "By continuing, you agree to QuantGreen's Terms of Service and Privacy Policy",
                textAlign: TextAlign.center,
                style: textTheme.bodySmall?.copyWith(color: AppTheme.textGrey),
              ),

              Spacer(flex: 5),
            ],
          ),
        ),
      ),
    );
  }
}
