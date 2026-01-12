import 'package:cheating_pwa/screens/add_contact_page.dart';
import 'package:cheating_pwa/screens/detail_page.dart';
import 'package:flutter/material.dart';

import '../utils/constants.dart';
import '../utils/responsive_media_query.dart';

class ContractListPage extends StatefulWidget {
  final String email;

  ContractListPage({
    super.key,
    required this.email,
  });

  @override
  State<ContractListPage> createState() => _ContractListPageState();
}

class ChatUser {
  final String name;
  final String message;
  final String time;
  final int messageCount;

  ChatUser({
    required this.name,
    required this.message,
    required this.time,
    required this.messageCount,
  });
}

class _ContractListPageState extends State<ContractListPage> {

  //Sample data for demonstration
  final List<ChatUser> chatUser = [
    ChatUser(
        name: "Metal Exchange",
        message: "Lorem Ipsum dolor sit amet, consectetur adipisicing elit,",
        time: "2 min",
        messageCount: 3,
    ),
    ChatUser(
        name: "Michael Tony",
        message: "Lorem Ipsum dolor sit amet, consectetur adipisicing elit,",
        time: "5 min",
        messageCount: 1,
    ),
    ChatUser(
        name: "Joseph Ray",
        message: "Lorem ipsum dolor sit amet, consectetur adipisicing elit,",
        time: "10 min",
        messageCount: 1,
    ),
    ChatUser(
      name: "Thomas Adison",
      message: "Lorem ipsum dolor sit amet, consectetur adipisicing elit,",
      time: "15 min",
      messageCount: 2,
    ),
    ChatUser(
      name: "Jira",
      message: "Lorem ipsum dolor sit amet, consectetur adipisicing elit,",
      time: "20 min",
      messageCount: 5,

    ),
    ChatUser(
      name: "Michael Tony",
      message: "Lorem ipsum dolor sit amet, consectetur adipisicing elit,",
      time: "25 min",
      messageCount: 0,
    ),
    ChatUser(
      name: "Joseph Ray",
      message: "Lorem ipsum dolor sit amet, consectetur adipisicing elit,",
      time: "30 min",
      messageCount: 1,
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
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: Stack(
        children: [
          // Primary FAB (bottom)
          Positioned(
            bottom: 0,
            right: 0,
              child: FloatingActionButton(
                  onPressed: (){
                    // Show warning
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        backgroundColor: Colors.deepPurpleAccent,
                        content: Text(
                            'Currently List of Contacts Options Is in Working',
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                 child: Icon(
                     Icons.contact_phone_rounded,
                     color: Colors.white,
                 ),
                 backgroundColor: Color.fromRGBO(173, 135, 228, 1),
              ),
          ),

          // Secondary FAB (above primary)
          Positioned(
            bottom: 70, // Height + margin
            right: 0,
            child: FloatingActionButton(
              onPressed: () {
                print("Clicked on Add Contact Page");
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => AddContactPage()
                    )
                );
              },
              child: Icon(
                  Icons.add,
              ),
              backgroundColor: Color.fromRGBO(222, 207, 244, 1),
              heroTag: 'fab2', // Unique hero tag for each FAB
            ),
          ),
        ],
      ),
      body: Column(
        children: [

          // Top Image (40%)
          Container(
            height: screenHeight * 0.2,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.deepPurple,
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
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: Constants.getSpacingSmall(context)),
                // Title - SCALED
                Text(
                   'Prograsive Web App',
                  style: TextStyle(
                    fontFamily: Constants.primaryfont,
                    fontSize:
                    Constants.getFontLarge(context) * limitedScale,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                Container(
                  height: Responsive.value<double>(
                    context,
                    mobile: 48,
                    tablet: 52,
                    desktop: 56,
                  ),
                  width: Responsive.screenWidth(context) * (isMobile ? 0.9 : 0.85),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(
                      Responsive.value<double>(
                        context,
                        mobile: 16,
                        tablet: 18,
                        desktop: 20,
                      ),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black87.withOpacity(0.1),
                        blurRadius: Responsive.value<double>(
                          context,
                          mobile: 8,
                          tablet: 9,
                          desktop: 10,
                        ),
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: IntrinsicHeight(
                    child: Row(
                      children: [
                        // Prefix icon
                        Padding(
                          padding: EdgeInsets.only(
                            left: Responsive.value<double>(
                              context,
                              mobile: 8,
                              tablet: 10,
                              desktop: 12,
                            ),
                            right: Responsive.value<double>(
                              context,
                              mobile: 8,
                              tablet: 10,
                              desktop: 12,
                            ),
                          ),
                          child: Icon(
                            Icons.search,
                            size: Responsive.value<double>(
                              context,
                              mobile: 24,
                              tablet: 26,
                              desktop: 28,
                            ),
                            color: Colors.grey[600],
                          ),
                        ),
                        // TextField
                        Expanded(
                          child: Align(
                            alignment: Alignment.center,
                            child: TextField(
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                hintText: 'Search...',
                                hintStyle: TextStyle(
                                  fontFamily: Constants.primaryfont,
                                  fontSize: Constants.getFontMedium(context),
                                  color: Colors.grey[600],
                                ),
                                contentPadding: EdgeInsets.zero, // Remove all padding
                              ),
                              style: TextStyle(
                                fontFamily: Constants.primaryfont,
                                fontSize: Constants.getFontMedium(context),
                                color: Colors.black,
                              ),
                              onChanged: (value) {
                                // Handle search
                              },
                            ),
                          ),
                        ),
                        // Suffix avatar
                        Padding(
                          padding: EdgeInsets.only(
                            right: Responsive.value<double>(
                              context,
                              mobile: 8,
                              tablet: 10,
                              desktop: 12,
                            ),
                          ),
                          child: CircleAvatar(
                            radius: Responsive.value<double>(
                              context,
                              mobile: 18,
                              tablet: 20,
                              desktop: 22,
                            ),
                            backgroundColor: Colors.deepPurple,
                            child: Text(
                              widget.email.isNotEmpty ? widget.email[0].toUpperCase() : '?',
                              style: TextStyle(
                                fontSize: Constants.getFontSmall(context),
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                 SizedBox(height: Constants.getSpacingLittle(context)),
              ],
            ),
          ),

          // Chat List
          Expanded(
            flex: 1,
              child: ListView.builder(
                physics: BouncingScrollPhysics(),
                padding: EdgeInsets.zero,
                itemCount: chatUser.length,
                itemBuilder: (context, index){
                  return _buildChatItem(chatUser[index]);
                },
              )
          ),
        ],
      ),
    );
  }

  Widget _buildChatItem(ChatUser user){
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
          // Increased vertical padding for better spacing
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

            Text(
              user.time,
              style: TextStyle(
                fontSize: Constants.getFontSmall(context),
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
        subtitle: Container(
          // margin: EdgeInsets.only(top: scaled(4)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Message Text (takes available space)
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
                ),
              ),

              if(user.messageCount > 0)
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: scaled(8),
                      vertical: scaled(4),
                    ),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple,
                      borderRadius: BorderRadius.circular(scaled(4)),
                    ),
                    child: Text(
                      user.messageCount.toString(),
                      style: TextStyle(
                        fontSize: Constants.getFontSmall(context),
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        onTap: () {
          // Handle chat item tap
          print("Tapped on ${user.name}");
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => DetailPage(
                    user: user.name,
                    email: widget.email,
                  ),
              ),
          );
        },
      ),
    );
  }
}
