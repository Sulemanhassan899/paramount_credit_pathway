// ignore_for_file: prefer_const_constructors
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:paramount_credit_pathway/constants/app_colors.dart';
import 'package:paramount_credit_pathway/generated/assets.dart';
import 'package:paramount_credit_pathway/views/screens/bottomsheets/bottom_sheets.dart';
import 'package:paramount_credit_pathway/views/screens/dispute/dispute_letters_new.dart';
import 'package:paramount_credit_pathway/views/screens/dispute/dispute_widget.dart';
import 'package:paramount_credit_pathway/views/widget/common_image_view_widget.dart';
import 'package:paramount_credit_pathway/views/widget/custom_animated_column.dart';
import 'package:paramount_credit_pathway/views/widget/drawer.dart';
import 'package:paramount_credit_pathway/views/widget/my_text_widget.dart';
import 'package:paramount_credit_pathway/views/widget/my_textfeild.dart';

class DisputeScreen extends StatefulWidget {
  const DisputeScreen({super.key});

  @override
  State<DisputeScreen> createState() => _DisputeScreenState();
}

class _DisputeScreenState extends State<DisputeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool _showActiveDisputes = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: const CustomDrawer(),
      backgroundColor: kbackground,
      body: Column(
        children: [
          Gap(60),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Bounce(
                      onTap: () => _scaffoldKey.currentState?.openDrawer(),
                      child: CommonImageView(
                        imagePath: Assets.imagesDrawer,
                        height: 50,
                      ),
                    ),
                    const Gap(10),
                    MyText(
                      text: "Disputes Center",
                      size: 18,
                      color: kBlack,
                      weight: FontWeight.w600,
                    ),
                  ],
                ),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 400),
                  transitionBuilder:
                      (child, animation) =>
                          FadeTransition(opacity: animation, child: child),
                  child:
                      _showActiveDisputes
                          ? Bounce(
                            onTap: () {
                              Get.to(() => DisputesLetterNewScreen());
                            },
                            child: CommonImageView(
                              imagePath: Assets.imagesAddNew,
                              height: 50,
                            ),
                          )
                          : null,
                ),
              ],
            ),
          ),

          // ───── Animated Content Switch ─────
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              transitionBuilder:
                  (child, animation) =>
                      FadeTransition(opacity: animation, child: child),
              child:
                  _showActiveDisputes
                      ? _buildActiveDisputesView()
                      : GestureDetector(
                        onTap: () => setState(() => _showActiveDisputes = true),
                        child: _buildEmptyView(),
                      ),
            ),
          ),
        ],
      ),
    );
  }

  // ───── Empty State (Tappable) ─────
  Widget _buildEmptyView() {
    return Container(
      key: const ValueKey("empty"),
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Gap(20),
          MyText(
            text: "No Active Disputes Yet",
            size: 18,
            weight: FontWeight.w600,
          ),
          const Gap(10),
          MyText(
            text:
                "Review your report and follow the path to start improving your reports and credit scores",
            size: 14,
            color: kSubText,
            weight: FontWeight.w500,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // ───── Full Disputes View (Reuses widgets from dispute_widget.dart) ─────
  Widget _buildActiveDisputesView() {
    return Container(
      key: const ValueKey("active"),
      child: AnimatedListView(
        padding: EdgeInsets.all(20),
        children: [
          // Email Field
          MyTextField(
            marginBottom: 10,
            hint: "Search by creditors...",
            hintColor: kBlack,
            hintWeight: FontWeight.w400,
            alwaysShowLabel: true,
            radius: 24,
            prefix: CommonImageView(
              imagePath: Assets.imagesMynauiSearch,
              height: 26,
            ),
            onChanged: (value) => setState(() {}),
          ),

          const DisputeStatsRow(),
          const Gap(20),
          const DisputeChosenSection(),
          const Gap(20),
          DisputeItemWidget(),
          Gap(15),
          DisputeItemWidget(),
          Gap(15),
          DisputeItemWidget(),
        ],
      ),
    );
  }
}
