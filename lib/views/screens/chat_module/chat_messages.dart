// ignore_for_file: prefer_const_constructors
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:paramount_credit_pathway/constants/app_colors.dart';
import 'package:paramount_credit_pathway/generated/assets.dart';
import 'package:paramount_credit_pathway/views/screens/bottomsheets/bottom_sheets.dart';
import 'package:paramount_credit_pathway/views/screens/bottomsheets/bottom_sheets_2.dart';
import 'package:paramount_credit_pathway/views/screens/chat_module/chat_bubble.dart';
import 'package:paramount_credit_pathway/views/screens/education_hub/action_detail.dart';
import 'package:paramount_credit_pathway/views/widget/common_image_view_widget.dart';
import 'package:paramount_credit_pathway/views/widget/drawer.dart';
import 'package:paramount_credit_pathway/views/widget/my_button_new.dart';
import 'package:paramount_credit_pathway/views/widget/my_text_widget.dart';
import 'package:paramount_credit_pathway/views/widget/my_textfeild.dart';

class ChatMessagesScreen extends StatefulWidget {
  const ChatMessagesScreen({super.key});

  @override
  State<ChatMessagesScreen> createState() => _ChatMessagesScreenState();
}

class _ChatMessagesScreenState extends State<ChatMessagesScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController _scrollController = ScrollController();

  // Sample chat messages
  final List<Map<String, dynamic>> _messages = [
    {"text": "I'm doing good", "isMe": true, "time": "12:22 am"},

    {
      "text":
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt",
      "isMe": false,
      "time": "12:22 am",
    },
    {
      "text": "Hello there ! Hope you are doing well",
      "isMe": false,
      "time": "12:22 am",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: const CustomDrawer(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Gap(50),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Bounce(
                          onTap: () => Get.back(),
                          child: CommonImageView(
                            imagePath: Assets.imagesBack,
                            height: 50,
                          ),
                        ),
                        const SizedBox(width: 10),
                        MyText(
                          text: "Your Credit Advisor",
                          size: 14,
                          color: kBlack,
                          weight: FontWeight.w600,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        MyButton(
                          onTap: () {
                            showScheduleCallBottomSheet(context);
                          },
                          width: 120,
                          radius: 25,
                          buttonText: "Schedule a Call",
                          backgroundColor: kBlack,
                          fontColor: kWhite,
                          fontSize: 12,
                        ),
                        Gap(10),
                      ],
                    ),
                    //   Row(
                    //     children: [
                    //       Bounce(
                    //         onTap: () {
                    //           showScheduleCallBottomSheet(context);
                    //         },
                    //         child: Container(
                    //           padding: EdgeInsets.symmetric(
                    //             horizontal: 20,
                    //             vertical: 12,
                    //           ),
                    //           decoration: BoxDecoration(
                    //             color: kBlack,
                    //             borderRadius: BorderRadius.circular(30),
                    //           ),
                    //           child: MyText(
                    //             text: "Schedule a Call",
                    //             size: 12,
                    //             color: kWhite,
                    //             weight: FontWeight.w600,
                    //           ),
                    //         ),
                    //       ),
                    //       Gap(10),
                    //     ],
                    //   ),
                  ],
                ),
              ],
            ),
          ),
          // Chat Messages
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              reverse: true,
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return ChatBubble(
                  message: msg["text"],
                  time: msg["time"],
                  isMe: msg["isMe"],
                  showCheck: true,
                );
              },
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.symmetric(vertical: 24, horizontal: 12),
                decoration: BoxDecoration(
                  color: kWhite,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: Offset(0, -2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // Text Field
                    Expanded(
                      child: // Email Field
                          MyTextField(
                        marginBottom: 0,
                        hint: "Type your message here...",
                        hintColor: kBlack,
                        alwaysShowLabel: true,
                        radius: 24,
                        backgroundColor: Color(0xFFF4F4F4),
                        suffix: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: CommonImageView(
                            imagePath: Assets.imagesCameraNew,
                            height: 24,
                          ),
                        ),
                        onChanged: (value) => setState(() {}),
                      ),
                    ),
                    Gap(8),

                    // Camera Button

                    // Send Button
                    Bounce(
                      onTap: () {},
                      child: CommonImageView(
                        imagePath: Assets.imagesSend,
                        height: 52,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
