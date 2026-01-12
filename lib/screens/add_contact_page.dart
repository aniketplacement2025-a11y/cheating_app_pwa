import 'package:flutter/material.dart';

import '../utils/constants.dart';
import '../utils/responsive_media_query.dart';

class AddContactPage extends StatefulWidget {
  const AddContactPage({super.key});

  @override
  State<AddContactPage> createState() => _AddContactPageState();
}

class ContactUser {
  final String name;
  final String message;

  ContactUser({
    required this.name,
    required this.message,
  });
}

class _AddContactPageState extends State<AddContactPage> {

  TextEditingController _emailController = TextEditingController();

  //Sample data for demonstration
  final List<ContactUser> chatUser = [
    ContactUser(
      name: "Metal Exchange",
      message: "+43 123-456-7890.",
    ),
    ContactUser(
      name: "Michael Tony",
      message: "+43 123-456-7890.",
    ),
    ContactUser(
      name: "Joseph Ray",
      message: "+43 123-456-7890.",
    ),
    ContactUser(
      name: "Thomas Adison",
      message: "+43 123-456-7890.",
    ),
    ContactUser(
      name: "Jira",
      message: "+43 123-456-7890.",

    ),
    ContactUser(
      name: "Michael Tony",
      message: "+43 123-456-7890.",
    ),
    ContactUser(
      name: "Joseph Ray",
      message: "+43 123-456-7890.",
    ),
  ];

  // Helper method to get consistent avatar colors based on name
  Color _getAvatarColor(String name) {
    final colors = [
      Colors.purple,
      Colors.deepPurple,
      Colors.deepPurpleAccent,
    ];
    final index = name.codeUnits.reduce((a, b) => a + b) % colors.length;
    return colors[index];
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
      body: Column(
        children: [
          // Top Header
          SizedBox(
            height: Responsive.value<double>(
              context,
              mobile: scaled(88),
              tablet: scaled(88) * 1.1,
              desktop: scaled(88) * 1.2,
            ),
            width: double.infinity,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.deepPurple,
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: scaled(6)*limitedScale,
                  vertical: scaled(6)*limitedScale,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    SizedBox(
                        height: Responsive.value(
                          context,
                          mobile: 18,
                          tablet: 20,
                          desktop: 22,
                        )
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [

                        // Back Button
                        IconButton(
                          onPressed: (){
                            print("Clicked on Pop Button");
                            Navigator.pop(context);
                          },
                          icon: Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                            size: Responsive.value<double>(
                              context,
                              mobile: 32,
                              tablet: 36,
                              desktop: 40,
                            ),
                          ),
                          padding: EdgeInsets.all(
                            Responsive.value<double>(
                              context,
                              mobile: 4,
                              tablet: 5,
                              desktop: 6,
                            ),
                          ),
                        ),

                        SizedBox(width: Constants.getSpacingSmall(context)),

                        Text(
                          'Add Contacts',
                          style: TextStyle(
                            fontFamily: Constants.primaryfont,
                            fontSize: Constants.fontLarge,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),

                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          SizedBox(height: Constants.getSpacingLittle(context)),

          Container(
            alignment: Alignment.topLeft,
            height: screenHeight*0.25,
            padding: EdgeInsets.symmetric(
              horizontal: scaled(16)*limitedScale,
              vertical: scaled(12)*limitedScale,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  'Add new contect'.toUpperCase(),
                  style: TextStyle(
                    fontFamily: Constants.primaryfont,
                    fontSize: Constants.getFontMedium(context)*limitedScale,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: Constants.getSpacingLittle(context)),

                TextFormField(
                  controller: _emailController,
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
                  ),
                  keyboardType: TextInputType.text,
                  validator: (value){
                    if(value == null || value.isEmpty){
                      return 'Please enter Your email';
                    }
                    if (!value.contains('@')) {
                      return 'Please enter a valid email';
                    }
                    return null;
                  },
                ),

                SizedBox(height: Constants.getSpacingLittle(context)),

                Center(
                  child: Container(
                    alignment: Alignment.center,
                    height: scaled(36) * limitedScale,
                    width: screenWidth * 0.4,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      border: Border.all(
                        color: Colors.deepPurpleAccent,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(
                        scaled(5) * limitedScale,
                      ),
                    ),
                    child: TextButton(
                      onPressed: () {
                        // Handle next step
                        if(_emailController.text.trim().isEmpty){
                          // Show warning
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Please enter your email first'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        }
                        else {
                          print('Clicked on Next Step');
                          // Navigator.push(
                          //   context,
                          //   MaterialPageRoute(
                          //     builder: (context) => LoginVerification(
                          //       email: _emailController.text.trim(),
                          //     ),
                          //   ),
                          // );
                        }
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.add,
                            size: scaled(24) * limitedScale,
                            color: Colors.deepPurple,
                          ),
                          SizedBox(width: Constants.getSpacingLittle(context)),
                          Text(
                            'Add Contects',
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

              ],
            ),
          ),


          Expanded(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  height: screenHeight*55,
                  decoration: BoxDecoration(
                    color: Color.fromRGBO(222, 207, 244, 1),
                    borderRadius: BorderRadius.circular(
                      scaled(36)*limitedScale,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey,
                        blurRadius: scaled(8)*limitedScale,
                        offset: Offset(0, scaled(3) * limitedScale),
                      ),
                    ],
                  ),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: scaled(8) * limitedScale,
                      vertical: scaled(4) * limitedScale,
                    ),
                    height: screenHeight*55 - (scaled(40) * limitedScale),
                    child: Column(
                      children: [

                        // Drag handle - CENTERED
                        Align(
                          alignment: Alignment.topCenter,
                          child: Container(
                            margin: EdgeInsets.only(
                              top: scaled(8) * limitedScale,
                              bottom: scaled(4) * limitedScale,
                            ),
                            width: scaled(40) * limitedScale,
                            height: scaled(5) * limitedScale,
                            decoration: BoxDecoration(
                              color: Colors.grey[700],
                              borderRadius: BorderRadius.circular(scaled(10) * limitedScale),
                            ),
                          ),
                        ),

                        SizedBox(height: Constants.getSpacingSmall(context)),

                        Text(
                          'existing contact in Phone'.toUpperCase(),
                          style: TextStyle(
                            fontSize: Constants.fontMedium,
                            color: Colors.deepPurple,
                            fontWeight: FontWeight.w500,
                            fontFamily: Constants.primaryfont,
                          ),
                        ),

                        SizedBox(height: Constants.getSpacingSmall(context)),

                        // Contacts
                        Expanded(
                          flex: 1,
                            child: ListView.builder(
                              physics: BouncingScrollPhysics(),
                                padding: EdgeInsets.zero,
                                itemCount: chatUser.length,
                                itemBuilder: (context, index){
                                 return _buildContactUser(chatUser[index]);
                                },
                            )
                        ),
                      ],
                    ),
                  ),
                ),
              )
          ),

        ],
      ),
    );
  }

  Widget _buildContactUser(ContactUser user){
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

    // For tablet/desktop, limit maximum scaling to 1.2x to prevent huge elements
    final double limitedScale = (isTablet || !isMobile)
        ? (scale > 1.2 ? 1.2 : scale)
        : scale;

    // Scale function
    double scaled(double value) => value * limitedScale;

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: scaled(8)*limitedScale,
        vertical: scaled(8)*limitedScale,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.purple.shade100,
            width: 1,
          ),
        ),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(
          horizontal: scaled(8)*limitedScale,
          vertical: scaled(3)*limitedScale,
        ),
        leading: Stack(
          children: [

            // User Avatar
            Container(
              width: scaled(60)*limitedScale,
              height: scaled(60)*limitedScale,
              child: CircleAvatar(
                backgroundColor: _getAvatarColor(user.name),
                child: Text(
                  user.name[0],
                  style: TextStyle(
                    fontSize: Constants.getFontSmall(context),
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),

        title: Row(
          mainAxisAlignment: .spaceBetween,
          children: [

            Expanded(
              child: Text(
                user.name,
                style: TextStyle(
                  fontSize: Constants.getFontMedium(context),
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),

            SizedBox(width: scaled(8)),

            Align(
              alignment: Alignment.centerRight,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: scaled(4),
                  vertical: scaled(2),
                ),
                decoration: BoxDecoration(
                  color: Colors.deepPurple,
                  borderRadius: BorderRadius.circular(scaled(4)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add,
                      size: scaled(16) * limitedScale,
                      color: Colors.white,
                    ),
                    SizedBox(width: Constants.getSpacingLittle(context)),
                    Text(
                      'Add',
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

          ],
        ),

        subtitle: Container(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              // Email Text (takes available Space)
              Expanded(
                  child: Container(
                    margin: EdgeInsets.only(right: scaled(8) * limitedScale),
                    child: Text(
                      user.message,
                      style: TextStyle(
                        fontSize: Constants.getFontSmall(context),
                        color: Colors.grey[700],
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  )
              ),

            ],
          ),
        ),

      ),
    );
  }
}
