import 'package:cheating_pwa/screens/login_verification.dart';
import 'package:cheating_pwa/screens/sign_in_page.dart';
import 'package:cheating_pwa/utils/constants.dart';
import 'package:cheating_pwa/utils/responsive_media_query.dart';
import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import '../utils/Images.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // List<String> _phoneController = [];
  TextEditingController _emailController = TextEditingController();

  // Add focus node for the email field
  final FocusNode _emailFocusNode = FocusNode();

  @override
  void dispose() {
    _emailFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions for proportional scaling
    final double screenWidth = Responsive.screenWidth(context);
    final double screenHeight = Responsive.screenHeight(context);
    final bool isMobile = Responsive.isMobile(context);
    final bool isTablet = Responsive.isTablet(context);

    // Base design dimensions (from original design - roughly 375x812 mobile)
    final double baseWidth = 375.0;
    final double baseHeight = 812.0;

    // Scaling factors
    final double widthScale = screenWidth / baseWidth;
    final double heightScale = screenHeight / baseHeight;
    // Use the smaller scale to maintain proportions without overflow
    final double scale = widthScale < heightScale ? widthScale : heightScale;

    // Scale all values proportionally
    double scaled(double value) => value * scale;

    // For tablet/desktop, limit maximum scaling to 1.2x to prevent huge elements
    final double limitedScale = (isTablet || !isMobile)
        ? (scale > 1.2 ? 1.2 : scale)
        : scale;

    final double mainWidth = Responsive.value<double>(
      context,
      mobile: 400,
      tablet: 450,
      desktop: 500,
    );

    return Scaffold(
      // Enable resize to avoid bottom inset
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        reverse: false,
        physics: const ClampingScrollPhysics(),
        child: Column(
          children: [
            // Top Image (40%)
            Container(
              height: screenHeight * 0.5,
              width: double.infinity,
              child: Image.asset(
                Images.login_top_mid,
                fit: BoxFit.cover,
              ),
            ),

            Container(
              // Use constraints with minHeight instead of fixed height
              constraints: BoxConstraints(
                minHeight: screenHeight * 0.5,
              ),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: scaled(24) * limitedScale,
                  vertical: scaled(20) * limitedScale,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Login on your account',
                      style: TextStyle(
                        fontFamily: Constants.primaryfont,
                        fontSize: Constants.getFontMedium(context) * limitedScale,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: Constants.getSpacingLarge(context)),

                    // Tab Selection Container
                    Container(
                      width: mainWidth - 68,
                      height: 48,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          Responsive.value<double>(
                            context,
                            mobile: 10,
                            tablet: 12,
                            desktop: 14,
                          ),
                        ),
                        color: Colors.transparent,
                      ),
                      child: Row(
                        children: [
                          // Login Button
                          Expanded(
                            child: Container(
                              height: 48,
                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    color: Colors.deepPurple,
                                    width: 3,
                                  ),
                                ),
                              ),
                              child: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.login,
                                      color: Colors.deepPurple,
                                      size: scaled(24) * limitedScale,
                                    ),
                                    SizedBox(width: Constants.getSpacingLittle(context)),
                                    Text(
                                      'Login',
                                      style: TextStyle(
                                        fontFamily: Constants.primaryfont,
                                        fontSize: Constants.getFontSmall(context) * limitedScale,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.deepPurple,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          // Verification Button
                          Expanded(
                            child: Container(
                              height: 48,
                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    color: Colors.transparent,
                                    width: 0,
                                  ),
                                ),
                              ),
                              child: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.verified_user_sharp,
                                      color: Colors.grey,
                                      size: scaled(24) * limitedScale,
                                    ),
                                    SizedBox(width: Constants.getSpacingLittle(context)),
                                    Text(
                                      'Verification',
                                      style: TextStyle(
                                        fontFamily: Constants.primaryfont,
                                        fontSize: Constants.getFontSmall(context) * limitedScale,
                                        fontWeight: FontWeight.normal,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: Constants.getSpacingLarge(context)),

                    // Phone Field
                    // IntlPhoneField(
                    //   decoration: InputDecoration(
                    //     prefixIcon: Icon(Icons.phone),
                    //     hintText: '123-456-7890',
                    //     labelText: 'Phone Number',
                    //     labelStyle: TextStyle(
                    //       fontSize: Constants.getFontSmall(context),
                    //       color: Colors.transparent,
                    //       fontFamily: Constants.primaryfont,
                    //     ),
                    //     border: OutlineInputBorder(
                    //       borderRadius: BorderRadius.circular(
                    //         Responsive.value<double>(
                    //           context,
                    //           mobile: 10,
                    //           tablet: 12,
                    //           desktop: 14,
                    //         ),
                    //       ),
                    //     ),
                    //     contentPadding: EdgeInsets.symmetric(
                    //       horizontal: 12,
                    //       vertical: 16,
                    //     ),
                    //     filled: true,
                    //     fillColor: Colors.transparent,
                    //   ),
                    //   initialCountryCode: 'IN',
                    //   dropdownTextStyle: TextStyle(
                    //     fontSize: Constants.getFontLittle(context),
                    //     color: Colors.grey,
                    //     fontFamily: Constants.primaryfont,
                    //   ),
                    //   onChanged: (phone) {
                    //     setState(() {
                    //       _phoneController = phone as List<String>;
                    //     });
                    //   },
                    // ),

                    TextFormField(
                      controller: _emailController,
                      focusNode: _emailFocusNode,
                      decoration: InputDecoration(
                        hintText: 'example@gmail.com',
                        labelText: 'Email',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            Responsive.value<double>(
                              context,
                              mobile: 10,
                              tablet: 12,
                              desktop: 14,
                            ),
                          ),
                        ),
                        prefixIcon: Icon(
                          Icons.email_outlined,
                          size: Responsive.value<double>(
                            context,
                            mobile: 20,
                            tablet: 22,
                            desktop: 24,
                          ),
                        ),
                      ),
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter Your email';
                        }
                        if (!value.contains('@')) {
                          return 'Please enter a valid email';
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: Constants.getSpacingLarge(context)),

                    // Next Step Button
                    Center(
                      child: Container(
                        alignment: Alignment.center,
                        height: scaled(36) * limitedScale,
                        width: screenWidth * 0.4,
                        decoration: BoxDecoration(
                          color: Colors.deepPurple,
                          borderRadius: BorderRadius.circular(
                            scaled(5) * limitedScale,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey,
                              blurRadius: scaled(8) * limitedScale,
                              offset: Offset(0, scaled(3) * limitedScale),
                            ),
                          ],
                        ),
                        child: TextButton(
                          onPressed: () {
                            // Handle next step
                            if (_emailController.text.trim().isEmpty) {
                              // Show warning
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Please enter your email first'),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            } else {
                              print('Clicked on Next Step');
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LoginVerification(
                                    email: _emailController.text.trim(),
                                  ),
                                ),
                              );
                            }
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.fast_forward,
                                size: scaled(24) * limitedScale,
                                color: Colors.white,
                              ),
                              SizedBox(width: Constants.getSpacingLittle(context)),
                              Text(
                                'Next Step',
                                style: TextStyle(
                                  fontFamily: Constants.primaryfont,
                                  fontSize: Constants.getFontSmall(context) * limitedScale,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: Constants.getSpacingLarge(context)),

                    // Sign Up Link
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'I don\'t have an account.',
                            style: TextStyle(
                              fontFamily: Constants.primaryfont,
                              fontSize: Constants.getFontSmall(context) * limitedScale,
                              color: Colors.grey[600],
                            ),
                          ),
                          SizedBox(width: Constants.getSpacingLittle(context)),
                          InkWell(
                            onTap: () {
                              if (_emailController.text.trim().isEmpty) {
                                // Show warning
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Please enter your email first'),
                                    duration: Duration(seconds: 3),
                                  ),
                                );
                              } else {
                                print('CLICKED ON CREATE AN ACCOUNT');
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        SignInPage(email: _emailController.text.trim()),
                                  ),
                                );
                              }
                            },
                            child: Text(
                              'Sign Up',
                              style: TextStyle(
                                fontFamily: Constants.primaryfont,
                                fontSize: Constants.getFontSmall(context) * limitedScale,
                                color: Colors.deepPurple,
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Add extra padding at bottom to ensure content stays above keyboard
                    SizedBox(height: MediaQuery.of(context).viewInsets.bottom > 0
                        ? MediaQuery.of(context).viewInsets.bottom + 20
                        : 20),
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