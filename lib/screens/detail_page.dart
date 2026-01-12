import 'package:flutter/material.dart';

import '../utils/constants.dart';
import '../utils/responsive_media_query.dart';
import 'material/chat_bubble.dart';

class DetailPage extends StatefulWidget {
  final String user;
  final String email;

  DetailPage({
    super.key,
    required this.user,
    required this.email,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class ChatMessage {
  final String text;
  final bool isMe;
  final String time;
  final String senderEmail; // For my messages
  final String senderName;

  ChatMessage({
    required this.text,
    required this.isMe,
    required this.time,
    required this.senderEmail,
    required this.senderName,
  });
}

class _DetailPageState extends State<DetailPage> {
  final TextEditingController _messageController = TextEditingController();

  late final List<ChatMessage> _messages = [
    ChatMessage(
      text: "Lorem Ipsum Dolor Sit Amet, Consectetur\nAdipiscing Eiti, Sed Do Eusmod Tempor\nIncididunt Ut Labore Et Dolore.",
      isMe: false,
      time: "10 AM",
      senderEmail: "", // Empty for other's messages
      senderName: widget.user,
    ),
    ChatMessage(
        text: "Sed Do Eusmod Tempor Incididunt Ut\nLabore Et Magna Aliqua, Ut Enim Ad Minim\nVeniam, Ouis Nostrud Exercitation Ullamco\nLaboris Nisi Ut Aliqui.",
        isMe: true,
        time: "10 AM",
        senderName: "",
        senderEmail: widget.email,
    ),
    ChatMessage(
        text: "Sed Do Eusmod Tempor Incididunt Ut\nLabore Et Magna Aliqua, Ut Enim Ad Minim\nVeniam,",
        isMe: false,
        time: "10 AM",
      senderEmail: "", // Empty for other's messages
      senderName: widget.user,
    ),
    ChatMessage(
      text: "Sed Do Eusmod Tempor Incididunt Ut\nLabore Et",
      isMe: true,
      time: "10 AM",
      senderName: "",
      senderEmail: widget.email,
    ),
    ChatMessage(
      text: "OK",
      isMe: false,
      time: "10 AM",
      senderEmail: "", // Empty for other's messages
      senderName: widget.user,
    ),
  ];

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

    // For tablet/desktop, limit maximum scaling to 1.2x to prevent huge elements
    final double limitedScale = (isTablet || !isMobile)
        ? (scale > 1.2 ? 1.2 : scale)
        : scale;

    // Scale function
    double scaled(double value) => value * limitedScale;

    // Update constants
    Constants.updateFromContext(context);

    return Scaffold(
      body: Container(
        width: Responsive.screenWidth(context),
        height: Responsive.screenHeight(context),
        decoration: BoxDecoration(
          color: Colors.deepPurple,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
                height: Responsive.value(
                    context,
                    mobile: 44,
                    tablet: 48,
                    desktop: 52,
                )
            ),

            SizedBox(
              height: Responsive.value<double>(
                context,
                mobile: scaled(48),
                tablet: scaled(48) * 1.1,
                desktop: scaled(48) * 1.2,
              ),
              width: Responsive.screenWidth(context)*0.88,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                          mobile: 28,
                          tablet: 32,
                          desktop: 36,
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

                  SizedBox(width: Constants.getSpacingLittle(context)),

                  // Welcome Text
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        widget.user,
                        style: TextStyle(
                          fontFamily: Constants.primaryfont,
                          fontSize: Constants.getFontMedium(context),
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'example.com',
                        style: TextStyle(
                          fontFamily: Constants.primaryfont,
                          fontSize: Constants.getFontSmall(context),
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(width: Constants.getSpacingLarge(context)),

                  Align(
                    alignment: .centerRight,
                    child: Row(
                      mainAxisAlignment: .center,
                      crossAxisAlignment: .start,
                      children: [

                        //Bell Icon
                        IconButton(
                          onPressed: (){
                            print("Clicked on Notification Button");
                            Navigator.pop(context);
                          },
                          icon: Icon(
                            Icons.notifications_active,
                            color: Colors.white,
                            size: Responsive.value<double>(
                              context,
                              mobile: 28,
                              tablet: 32,
                              desktop: 36,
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

                        // Menu Button
                        IconButton(
                          onPressed: (){
                            print("Clicked on Menu Button");
                            Navigator.pop(context);
                          },
                          icon: Icon(
                            Icons.more_vert,
                            color: Colors.white,
                            size: Responsive.value<double>(
                              context,
                              mobile: 28,
                              tablet: 32,
                              desktop: 36,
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
                      ],
                    ),
                  )
                ],
              ),
            ),
            
            SizedBox(height: Constants.getSpacingMedium(context)),

            Expanded(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  height: screenHeight*0.85,
                  decoration: BoxDecoration(
                    color: Colors.white,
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
                      horizontal: scaled(16) * limitedScale,
                      vertical: scaled(12) * limitedScale,
                    ),
                    height: screenHeight*0.85 - (scaled(40) * limitedScale),
                    child: Column(
                      children: [
                        // Chat Message
                        Expanded(
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: scaled(8) * limitedScale,
                              ),
                              child: ListView.builder(
                                  reverse: false,
                                  padding: EdgeInsets.only(
                                      top: scaled(8)*limitedScale,
                                      bottom: scaled(8)*limitedScale,
                                  ),
                                  itemCount: _messages.length,
                                  itemBuilder: (context, index){
                                    return ChatBubble(
                                      message: _messages[index],
                                      isLastInSequence: index == _messages.length - 1 ||
                                          _messages[index].isMe != _messages[index + 1].isMe,
                                      email: widget.email,
                                    );
                                  }
                              ),
                            ),
                        ),

                        //Message Input
                        Container(
                          height: Responsive.value<double>(
                            context,
                            mobile: 52,
                            tablet: 56,
                            desktop: 60,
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
                                    padding:  EdgeInsets.only(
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
                                    Icons.emoji_emotions_outlined,
                                    size: Responsive.value<double>(
                                      context,
                                      mobile: 28,
                                      tablet: 30,
                                      desktop: 32,
                                    ),
                                    color: Colors.grey[600],
                                  ),
                                ),

                                // TextField
                                Expanded(
                                    child: Align(
                                      alignment: Alignment.center,
                                      child: TextField(
                                        controller: _messageController,
                                        decoration: InputDecoration(
                                          border: InputBorder.none,
                                          hintText: 'Type message here...',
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
                                        onChanged: (value){
                                          // Handle Text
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
                                  child: Container(
                                    alignment: Alignment.center,
                                    height: Responsive.value<double>(
                                      context,
                                      mobile: 40,
                                      tablet: 42,
                                      desktop: 44,
                                    ),
                                    width: Responsive.value<double>(
                                      context,
                                      mobile: 40,
                                      tablet: 42,
                                      desktop: 44,
                                    ),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.deepPurple,
                                    ),
                                    child: Transform.rotate(
                                      angle: -45 * (3.14159 / 180), // -45 degrees in radians
                                      child: IconButton(
                                          icon: Icon(
                                              Icons.send_rounded,
                                              color: Colors.white,
                                          ),
                                          onPressed: (){
                                            if(_messageController.text.isNotEmpty){
                                              setState(() {
                                                _messages.add(ChatMessage(
                                                    text: _messageController.text,
                                                    isMe: true,
                                                    time: _getCurrentTime(),
                                                    senderEmail: widget.email,
                                                    senderName: '',
                                                ));
                                                _messageController.clear();
                                              });
                                            }
                                          },
                                      ),
                                    ),
                                  ),
                                ),

                              ],
                            ),
                          ),
                        ),
                        
                        SizedBox(height: Constants.getSpacingSmall(context)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getCurrentTime(){
    final now = DateTime.now();
    final hour = now.hour > 12 ? now.hour - 12: now.hour;
    final period = now.hour >= 12 ? 'PM' : 'AM';
    return '${hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')} $period';
  }
}

