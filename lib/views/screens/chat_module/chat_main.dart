// ignore_for_file: prefer_const_constructors
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:paramount_credit_pathway/constants/app_colors.dart';
import 'package:paramount_credit_pathway/generated/assets.dart';
import 'package:paramount_credit_pathway/views/screens/bottomsheets/bottom_sheets_2.dart';
import 'package:paramount_credit_pathway/views/screens/chat_module/chat_messages.dart';
import 'package:paramount_credit_pathway/views/screens/education_hub/action_detail.dart';
import 'package:paramount_credit_pathway/views/widget/common_image_view_widget.dart';
import 'package:paramount_credit_pathway/views/widget/drawer.dart';
import 'package:paramount_credit_pathway/views/widget/my_button_new.dart';
import 'package:paramount_credit_pathway/views/widget/my_text_widget.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: const CustomDrawer(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const Gap(50),
            Row(
              children: [
                Bounce(
                  onTap: () => _scaffoldKey.currentState?.openDrawer(),
                  child: CommonImageView(
                    imagePath: Assets.imagesDrawer,
                    height: 50,
                  ),
                ),
                const SizedBox(width: 10),
                MyText(
                  text: "Credit Advisor",
                  size: 18,
                  color: kBlack,
                  weight: FontWeight.w600,
                ),
              ],
            ),
            const Gap(30),
            Container(
              width: Get.width,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                gradient: kContainerBackgroundGradeintColor2,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Gap(10),
                  CommonImageView(
                    imagePath: Assets.imagesNotificationCredit,
                    height: 16,
                  ),
                  const SizedBox(width: 5),
                  MyText(
                    text: "Last session: 2 days ago",
                    size: 14,
                    color: kWhite,
                    weight: FontWeight.w500,
                  ),
                ],
              ),
            ),
            const Spacer(),
            CommonImageView(
              imagePath:
                  Assets
                      .imagesChatMain, // Assume asset exists or replace with actual path
              height: 200,
              fit: BoxFit.cover,
            ),
            const Gap(20),
            MyText(
              text: "Your Credit Advisor",
              size: 24,
              color: kBlack,
              weight: FontWeight.w700,
            ),
            const Gap(5),
            MyText(
              text: "Get expert guidance and track your one-on-one sessions.",
              size: 16,
              color: kSubText2,
              weight: FontWeight.w500,
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            MyButton(
              onTap: () {
                UpgradeAdvisorBottomSheet(context);
              },
              buttonText: "Start a Chat",
              backgroundColor: kBlack,
              fontColor: Colors.white,
              height: 60,
              radius: 30,
              fontSize: 18,
              hasgrad: false,
            ),
            Gap(10),
            MyButton(
              onTap: () {
                UpgradeAdvisorBottomSheet(context);
              },
              buttonText: "Schedule a Call",
              backgroundColor: kWhite,
              fontColor: kBlack,
              height: 60,
              radius: 30,
              fontSize: 18,
              hasgrad: false,
            ),
            const Gap(40),
          ],
        ),
      ),
    );
  }
}
