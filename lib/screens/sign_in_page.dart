import 'package:cheating_pwa/screens/contract_list_page.dart';
import 'package:cheating_pwa/screens/login_page.dart';
import 'package:cheating_pwa/utils/constants.dart';
import 'package:flutter/material.dart';

import '../utils/Images.dart';
import '../utils/responsive_media_query.dart';

class SignInPage extends StatefulWidget {
  final String email;

  SignInPage({
    super.key,
    required this.email,
  });

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  TextEditingController _nameController = TextEditingController();
  TextEditingController _emailController = TextEditingController();

  // Add a focus node to manage keyboard behavior
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _nameFocusNode = FocusNode();

  @override
  void dispose() {
    _emailFocusNode.dispose();
    _nameFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions for proportional scaling
    final double screenWidth = Responsive.screenWidth(context);
    final double screenHeight = Responsive.screenHeight(context);
    final bool isMobile = Responsive.isMobile(context);
    final bool isTablet = Responsive.isTablet(context);

    // Debug: Print the email value
    print('Email received in SignInPage: ${widget.email}');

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
      // Use resizeToAvoidBottomInset to handle keyboard
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        // Set reverse to false for normal scrolling
        reverse: false,
        physics: const ClampingScrollPhysics(),
        child: Column(
          children: [
            // Top Image (40%)
            Container(
              height: screenHeight * 0.4,
              width: double.infinity,
              child: Image.asset(
                Images.sign_in,
                fit: BoxFit.cover,
              ),
            ),

            Container(
              // Set minimum height to ensure content is visible
              constraints: BoxConstraints(
                minHeight: screenHeight * 0.6,
              ),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: scaled(24) * limitedScale,
                  vertical: scaled(20) * limitedScale,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: 60,
                          child: Text(
                            widget.email.isNotEmpty ? widget.email[0].toUpperCase() : '?',
                            style: const TextStyle(fontSize: 50),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            padding: EdgeInsets.all(scaled(4) * limitedScale),
                            decoration: BoxDecoration(
                              color: Colors.deepPurpleAccent,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black87,
                                  blurRadius: 4,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: CircleAvatar(
                              radius: scaled(12) * limitedScale,
                              backgroundColor: Colors.deepPurple,
                              child: Icon(
                                Icons.add,
                                size: scaled(14) * limitedScale,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        )
                      ],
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

                    Container(
                      padding: EdgeInsets.all(
                        Responsive.value<double>(
                          context,
                          mobile: 12,
                          tablet: 16,
                          desktop: 20,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Full Name Field
                          TextFormField(
                            controller: _nameController,
                            focusNode: _nameFocusNode,
                            decoration: InputDecoration(
                              hintText: 'Enter full name...',
                              labelText: 'Full Name',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  Responsive.value<double>(
                                    context,
                                    mobile: 10,
                                    tablet: 12,
                                    desktop: 14,
                                  ),
                                ),
                                borderSide: BorderSide(
                                  color: Theme.of(context).primaryColor.withOpacity(0.5),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  Responsive.value<double>(
                                    context,
                                    mobile: 10,
                                    tablet: 12,
                                    desktop: 14,
                                  ),
                                ),
                                borderSide: BorderSide(
                                  color: Theme.of(context).primaryColor,
                                  width: 2,
                                ),
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: Responsive.value<double>(
                                  context,
                                  mobile: 16,
                                  tablet: 18,
                                  desktop: 20,
                                ),
                                vertical: Responsive.value<double>(
                                  context,
                                  mobile: 14,
                                  tablet: 16,
                                  desktop: 18,
                                ),
                              ),
                            ),
                            keyboardType: TextInputType.name,
                            textCapitalization: TextCapitalization.words,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter your name';
                              }
                              if (value.trim().length < 2) {
                                return 'Name must be at least 2 characters';
                              }
                              return null;
                            },
                          ),

                          SizedBox(height: Constants.getSpacingMedium(context)),

                          // Email Field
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
                                borderSide: BorderSide(
                                  color: Theme.of(context).primaryColor.withOpacity(0.5),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                  Responsive.value<double>(
                                    context,
                                    mobile: 10,
                                    tablet: 12,
                                    desktop: 14,
                                  ),
                                ),
                                borderSide: BorderSide(
                                  color: Theme.of(context).primaryColor,
                                  width: 2,
                                ),
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: Responsive.value<double>(
                                  context,
                                  mobile: 16,
                                  tablet: 18,
                                  desktop: 20,
                                ),
                                vertical: Responsive.value<double>(
                                  context,
                                  mobile: 14,
                                  tablet: 16,
                                  desktop: 18,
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
                            autocorrect: false,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter your email';
                              }
                              final emailRegex = RegExp(
                                r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                                caseSensitive: false,
                              );
                              if (!emailRegex.hasMatch(value.trim())) {
                                return 'Please enter a valid email address';
                              }
                              return null;
                            },
                          ),

                          // Add spacing after the last field
                          SizedBox(height: Constants.getSpacingMedium(context)),
                        ],
                      ),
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
                            if (_emailController.text.trim().isEmpty || _nameController.text.trim().isEmpty) {
                              // Show warning
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Please Fill Up all the Details'),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            } else {
                              print('Clicked on Next Step');
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ContractListPage(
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
                            'You have account?',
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
                                    builder: (context) => LoginPage(),
                                  ),
                                );
                              }
                            },
                            child: Text(
                              'LogIn',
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