import 'package:cheating_pwa/screens/detail_page.dart';
import 'package:flutter/material.dart';
import '../../utils/constants.dart';
import '../../utils/responsive_media_query.dart';

class ChatBubble extends StatelessWidget {
  final ChatMessage message;
  final bool isLastInSequence;
  final String email;

  ChatBubble({
    super.key,
    required this.email,
    required this.message,
    required this.isLastInSequence,
  });

  @override
  Widget build(BuildContext context) {
    final double screenWidth = Responsive.screenWidth(context);
    final bool isMobile = Responsive.isMobile(context);
    final bool isTablet = Responsive.isTablet(context);

    // Scaling logic
    final double baseWidth = 375.0;
    final double baseHeight = 812.0;
    final double widthScale = screenWidth / baseWidth;
    final double heightScale = Responsive.screenHeight(context) / baseHeight;
    final double scale = widthScale < heightScale ? widthScale : heightScale;
    final double limitedScale = (isTablet || !isMobile)
        ? (scale > 1.2 ? 1.2 : scale)
        : scale;

    double scaled(double value) => value * limitedScale;

    return Container( // WRAP with Container
      width: double.infinity, // TAKE FULL WIDTH
      child: Column(
        children: [
          Row(
            mainAxisAlignment: message.isMe
                ? MainAxisAlignment.end
                : MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // AVATAR FOR RECEIVED MESSAGES (LEFT SIDE)
              if (!message.isMe)
                Container(
                  margin: EdgeInsets.only(right: scaled(8) * limitedScale),
                  child: isLastInSequence
                      ? CircleAvatar(
                    radius: Responsive.value<double>(
                      context,
                      mobile: 24,
                      tablet: 26,
                      desktop: 28,
                    ),
                    backgroundColor: Colors.deepPurple,
                    child: Text(
                      message.senderName.isNotEmpty
                          ? message.senderName[0].toUpperCase()
                          : '?',
                      style: TextStyle(
                        fontSize: Constants.getFontMedium(context),
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                      : SizedBox(
                    width: Responsive.value<double>(
                      context,
                      mobile: 32,
                      tablet: 36,
                      desktop: 40,
                    ),
                  ),
                ),

              // MESSAGE BUBBLE
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: screenWidth * 0.75,
                ),
                child: Column(
                  crossAxisAlignment: message.isMe
                      ? CrossAxisAlignment.end
                      : CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: scaled(16) * limitedScale,
                        vertical: scaled(12) * limitedScale,
                      ),
                      decoration: BoxDecoration(
                        color: message.isMe
                            ? Color.fromRGBO(173, 135, 228, 1)
                            : Color.fromRGBO(222, 207, 244, 1),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(scaled(20) * limitedScale),
                          topRight: Radius.circular(scaled(20) * limitedScale),
                          bottomLeft: message.isMe
                              ? Radius.circular(scaled(20) * limitedScale)
                              : Radius.circular(scaled(4) * limitedScale),
                          bottomRight: message.isMe
                              ? Radius.circular(scaled(4) * limitedScale)
                              : Radius.circular(scaled(20) * limitedScale),
                        ),
                      ),
                      child: Text(
                        message.text,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: Responsive.value(
                              context,
                              mobile: 13,
                              tablet: 15,
                              desktop: 17,
                          ),
                          fontFamily: Constants.primaryfont,
                          height: scaled(1.4) * limitedScale,
                        ),
                      ),
                    ),
                    SizedBox(height: scaled(4) * limitedScale),
                    Padding(
                      padding: EdgeInsets.only(
                        right: message.isMe ? scaled(4) * limitedScale : 0,
                        left: !message.isMe ? scaled(4) * limitedScale : 0,
                      ),
                      child: Text(
                        message.time,
                        style: TextStyle(
                          fontFamily: Constants.primaryfont,
                          fontStyle: FontStyle.italic,
                          fontSize: scaled(10) * limitedScale,
                          color: Colors.grey[600],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // AVATAR FOR SENT MESSAGES (RIGHT SIDE)
              if (message.isMe)
                Container(
                  margin: EdgeInsets.only(left: scaled(8) * limitedScale),
                  child: isLastInSequence
                      ? CircleAvatar(
                    radius: Responsive.value<double>(
                      context,
                      mobile: 24,
                      tablet: 26,
                      desktop: 28,
                    ),
                    backgroundColor: Colors.deepPurple,
                    child: Text(
                      message.senderEmail.isNotEmpty
                          ? message.senderEmail[0].toUpperCase()
                          : '?',
                      style: TextStyle(
                        fontSize: Constants.getFontMedium(context),
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                      : SizedBox(
                    width: Responsive.value<double>(
                      context,
                      mobile: 32,
                      tablet: 36,
                      desktop: 40,
                    ),
                  ),
                ),
            ],
          ),

          SizedBox(height: Constants.spacingSmall),
        ],
      ),
    );
  }
}