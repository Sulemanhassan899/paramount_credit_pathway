// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:paramount_credit_pathway/constants/app_colors.dart';
import 'package:paramount_credit_pathway/generated/assets.dart';
import 'package:paramount_credit_pathway/views/screens/bottomsheets/bottom_sheets.dart';
import 'package:paramount_credit_pathway/views/screens/subscriptions/pathway_plans.dart';
import 'package:paramount_credit_pathway/views/screens/subscriptions/subscription_setting.dart';
import 'package:paramount_credit_pathway/views/widget/my_button_new.dart';
import 'package:paramount_credit_pathway/views/widget/my_text_widget.dart';
import 'package:paramount_credit_pathway/views/widget/common_image_view_widget.dart';

class ConnectCreditAccountScreen extends StatefulWidget {
  const ConnectCreditAccountScreen({super.key});

  @override
  State<ConnectCreditAccountScreen> createState() =>
      _ConnectCreditAccountScreenState();
}

class _ConnectCreditAccountScreenState
    extends State<ConnectCreditAccountScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MyButton(
              buttonText: "Connect Now",
              backgroundColor: kBlack,
              fontColor: Colors.white,
              onTap: () {
                Get.to(() => PathwayPlansScreen());
              },
              height: 55,
              radius: 30,
              hasgrad: false,
            ),
            Gap(16),
            MyText(
              text:
                  "We’ll use your unique connection code to\nsecurely import your credit report.",
              size: 16,
              weight: FontWeight.w400,
              color: kSubText2,
              textAlign: TextAlign.center,
            ),
            Gap(40),
          ],
        ),
      ),
      backgroundColor: kbackground,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Gap(100),
            Align(
              alignment: Alignment.centerLeft,
              child: MyText(
                text: "Step 2/2",
                size: 14,
                color: kPrimaryColor2,
                weight: FontWeight.w500,
              ),
            ),
            Gap(8),
            Align(
              alignment: Alignment.centerLeft,
              child: MyText(
                text: "Complete your profile",
                size: 24,
                color: kFontText,
                weight: FontWeight.w600,
              ),
            ),
            Spacer(),
            // Icon Circle
            CommonImageView(imagePath: Assets.imagesWallet, height: 80),
            Gap(30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  MyText(
                    text: "Connect your Credit Account",
                    size: 18,
                    weight: FontWeight.w700,
                    color: kFontText,
                  ),
                  Gap(10),
                  MyText(
                    text:
                        "Setup & Link your Smart Credit monitoring to import your report automatically.",
                    size: 16,
                    color: kSubText2,

                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            Spacer(),
          ],
        ),
      ),
    );
  }
}
