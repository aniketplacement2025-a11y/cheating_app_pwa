import 'package:cheating_pwa/screens/contract_list_page.dart';
import 'package:flutter/material.dart';

import '../utils/Images.dart';
import '../utils/constants.dart';
import '../utils/responsive_media_query.dart';

class LoginVerification extends StatefulWidget {
  final String email;

  LoginVerification({super.key, required this.email});

  @override
  State<LoginVerification> createState() => _LoginVerificationState();
}

class _LoginVerificationState extends State<LoginVerification> {
  TextEditingController _verifyPhoneController = TextEditingController();
  // Add focus node for keyboard management
  final FocusNode _verificationFocusNode = FocusNode();

  @override
  void dispose() {
    _verificationFocusNode.dispose();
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
      // Enable resize to avoid bottom inset for keyboard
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
              child: Image.asset(Images.login_top_mid_2, fit: BoxFit.cover),
            ),

            Container(
              // Use constraints with minHeight instead of fixed height
              constraints: BoxConstraints(minHeight: screenHeight * 0.5),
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
                        fontSize:
                            Constants.getFontMedium(context) * limitedScale,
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
                                      Icons.login,
                                      color: Colors.grey,
                                      size: scaled(24) * limitedScale,
                                    ),
                                    SizedBox(
                                      width: Constants.getSpacingLittle(
                                        context,
                                      ),
                                    ),
                                    Text(
                                      'Login',
                                      style: TextStyle(
                                        fontFamily: Constants.primaryfont,
                                        fontSize:
                                            Constants.getFontSmall(context) *
                                            limitedScale,
                                        fontWeight: FontWeight.normal,
                                        color: Colors.grey,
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
                                      Icons.verified_user_sharp,
                                      color: Colors.deepPurple,
                                      size: scaled(24) * limitedScale,
                                    ),
                                    SizedBox(
                                      width: Constants.getSpacingLittle(
                                        context,
                                      ),
                                    ),
                                    Text(
                                      'Verification',
                                      style: TextStyle(
                                        fontFamily: Constants.primaryfont,
                                        fontSize:
                                            Constants.getFontSmall(context) *
                                            limitedScale,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.deepPurple,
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

                    TextFormField(
                      controller: _verifyPhoneController,
                      focusNode: _verificationFocusNode,
                      decoration: InputDecoration(
                        hintText: 'Enter Verification Number...',
                        labelText: 'Verification',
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
                            color: Theme.of(
                              context,
                            ).primaryColor.withOpacity(0.5),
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
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your verification number';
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
                            if (_verifyPhoneController.text.trim().isEmpty) {
                              // Show warning
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Please enter verification code',
                                  ),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            } else {
                              print("Clicked on Login Button");
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      ContractListPage(email: widget.email),
                                ),
                              );
                            }
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.login,
                                size: scaled(24) * limitedScale,
                                color: Colors.white,
                              ),
                              SizedBox(
                                width: Constants.getSpacingLittle(context),
                              ),
                              Text(
                                'Login',
                                style: TextStyle(
                                  fontFamily: Constants.primaryfont,
                                  fontSize:
                                      Constants.getFontSmall(context) *
                                      limitedScale,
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
                            'Did Not Receive Code?',
                            style: TextStyle(
                              fontFamily: Constants.primaryfont,
                              fontSize:
                                  Constants.getFontSmall(context) *
                                  limitedScale,
                              color: Colors.grey[600],
                            ),
                          ),
                          SizedBox(width: Constants.getSpacingLittle(context)),
                          InkWell(
                            onTap: () {
                              print('CLICKED ON CREATE AN ACCOUNT');
                              // Add your resend logic here
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Resending verification code...',
                                  ),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            },
                            child: Text(
                              'TryAgain',
                              style: TextStyle(
                                fontFamily: Constants.primaryfont,
                                fontSize:
                                    Constants.getFontSmall(context) *
                                    limitedScale,
                                color: Colors.deepPurple,
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Add extra padding at bottom when keyboard is visible
                    SizedBox(
                      height: MediaQuery.of(context).viewInsets.bottom > 0
                          ? MediaQuery.of(context).viewInsets.bottom + 20
                          : 20,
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
