// ignore_for_file: prefer_const_constructors
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import 'package:paramount_credit_pathway/constants/app_colors.dart';
import 'package:paramount_credit_pathway/generated/assets.dart';
import 'package:paramount_credit_pathway/views/screens/notifications/notifications.dart';
import 'package:paramount_credit_pathway/views/widget/common_image_view_widget.dart';
import 'package:paramount_credit_pathway/views/widget/custom_animated_column.dart';
import 'package:paramount_credit_pathway/views/widget/drawer.dart';
import 'package:paramount_credit_pathway/views/widget/my_button_new.dart';
import 'package:paramount_credit_pathway/views/widget/my_text_widget.dart';

import 'home_widgets.dart'; // <-- Import all widgets

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: const CustomDrawer(),
      backgroundColor: kbackground,
      body: AnimatedListView(
        padding: EdgeInsets.all(20),
        children: [
          Gap(50),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Bounce(
                onTap: () => _scaffoldKey.currentState?.openDrawer(),
                child: CommonImageView(
                  imagePath: Assets.imagesDrawer,
                  height: 50,
                ),
              ),
              CommonImageView(
                imagePath: Assets.imagesLogoWhite,
                height: 52,
                radius: 12,
              ),
              Bounce(
                onTap: () => Get.to(() => NotificationScreen()),
                child: CommonImageView(
                  imagePath: Assets.imagesNotifcartion,
                  height: 50,
                ),
              ),
            ],
          ),
          Gap(30),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyText(
                text: "Christopher Henry!",
                size: 16,
                color: kSubText2,
                weight: FontWeight.w500,
              ),
              MyText(
                text: "Welcome to your Dashboard",
                paddingTop: 5,
                size: 24,
                color: kBlack,
                weight: FontWeight.w600,
              ),

              const Gap(20),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: MyButton(
                      onTap: () {},
                      buttonText: "Message us",
                      backgroundColor: kWhite,
                      radius: 24,
                      fontColor: kBlack,
                    ),
                  ),
                  const Gap(12),
                  Expanded(
                    child: MyButton(
                      onTap: () {},
                      buttonText: "Upload Document",
                      backgroundColor: kPrimaryColor2,
                      radius: 24,
                      fontColor: kWhite,
                    ),
                  ),
                ],
              ),
              const Gap(20),

              MyText(
                text: "Latest Scores & Repair Status",

                size: 20,
                color: kBlack,
                weight: FontWeight.w600,
              ),

              const Gap(16),
              Row(
                spacing: 10,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  buildScoreCard(
                    bureau: Assets.imagesEquifaxukOgo,
                    change: '+31',
                    current: 610,
                    start: 579,
                    date: 'Oct 2, 2025',
                  ),
                  buildScoreCard(
                    bureau: Assets.imagesExperianLogo,
                    change: '+31',
                    current: 610,
                    start: 579,
                    date: 'Oct 2, 2025',
                  ),
                  buildScoreCard(
                    bureau: Assets.imagesTransunionLogo1,
                    change: '+31',
                    current: 610,
                    start: 579,
                    date: 'Oct 2, 2025',
                  ),
                ],
              ),
              const Gap(30),

              // Credit Report Status
              MyText(
                text: "Credit Report Status",

                size: 18,
                weight: FontWeight.bold,
                color: Colors.black87,
              ),
              const Gap(16),
              Row(
                children: [
                  buildStatusBox("00", "\nInitial Negative\nItems"),
                  const Gap(12),
                  buildStatusBox("00", "\nDeleted &\nRepaired"),
                  const Gap(12),
                  buildStatusBox("00\n", "Recently\nAdded Items"),
                ],
              ),
              const Gap(16),

              MyText(
                text: "Dispute Results",

                size: 18,
                weight: FontWeight.w600,
                color: kBlack,
              ),

              const Gap(16),
              buildDisputeTable(),
              const Gap(30),

              // Scores History
              MyText(
                text: "Scores History",
                size: 18,
                weight: FontWeight.w600,
                color: kBlack,
              ),
              const Gap(16),
              // buildScoresHistoryTable(),
              buildScoresHistoryTable(context),
              const Gap(40),
            ],
          ),
        ],
      ),
    );
  }
}
