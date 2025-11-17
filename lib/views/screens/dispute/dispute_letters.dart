// ignore_for_file: prefer_const_constructors
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:paramount_credit_pathway/constants/app_colors.dart';
import 'package:paramount_credit_pathway/generated/assets.dart';
import 'package:paramount_credit_pathway/views/widget/common_image_view_widget.dart';
import 'package:paramount_credit_pathway/views/widget/custom_animated_column.dart';
import 'package:paramount_credit_pathway/views/widget/drawer.dart';
import 'package:paramount_credit_pathway/views/widget/my_text_widget.dart';

class DisputeLettersScreen extends StatefulWidget {
  const DisputeLettersScreen({super.key});

  @override
  State<DisputeLettersScreen> createState() => _DisputeLettersScreenState();
}

class _DisputeLettersScreenState extends State<DisputeLettersScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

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
          ),
          Gap(30),
          Expanded(
            child: AnimatedListView(
              padding: EdgeInsets.symmetric(horizontal: 20),
              children: [
                MyText(
                  text: "Disputes Letters",
                  size: 24,
                  color: kBlack,
                  weight: FontWeight.w600,
                ),
                Gap(8),
                MyText(
                  text: "View, Edit or delete your dispute letters",
                  size: 14,
                  color: kSubText,
                  weight: FontWeight.w400,
                ),
                Gap(25),
                _buildDisputeLetterCard(),
                Gap(15),
                _buildDisputeLetterCard(),
                Gap(15),
                _buildDisputeLetterCard(),
                Gap(15),
                _buildDisputeLetterCard(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDisputeLetterCard() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(
                      text: "Experian",
                      size: 18,
                      color: kBlack,
                      weight: FontWeight.w600,
                    ),
                    Gap(4),
                    MyText(
                      text: "Round 1 - E Oscar letter",
                      size: 14,
                      color: kSubText,
                      weight: FontWeight.w400,
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: MyText(
                  text: "3 Pages",
                  size: 12,
                  color: Color(0xFF4CAF50),
                  weight: FontWeight.w500,
                ),
              ),
            ],
          ),
          Gap(20),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(
                      text: "Created Date",
                      size: 12,
                      color: kSubText,
                      weight: FontWeight.w400,
                    ),
                    Gap(6),
                    MyText(
                      text: "Oct 23, 2025",
                      size: 14,
                      color: kBlack,
                      weight: FontWeight.w600,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(
                      text: "Letter Type",
                      size: 12,
                      color: kSubText,
                      weight: FontWeight.w400,
                    ),
                    Gap(6),
                    MyText(
                      text: "Collection",
                      size: 14,
                      color: kBlack,
                      weight: FontWeight.w600,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(
                      text: "Print Status",
                      size: 12,
                      color: kSubText,
                      weight: FontWeight.w400,
                    ),
                    Gap(6),
                    Row(
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: Color(0xFF4CAF50),
                            shape: BoxShape.circle,
                          ),
                        ),
                        Gap(6),
                        MyText(
                          text: "Pending Print",
                          size: 12,
                          color: Color(0xFF4CAF50),
                          weight: FontWeight.w500,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          Gap(20),
          Row(
            children: [
              Expanded(
                child: Bounce(
                  onTap: () {},
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: Color(0xFFFFEBEE),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: MyText(
                        text: "Delete",
                        size: 14,
                        color: Color(0xFFE53935),
                        weight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              Gap(10),
              Expanded(
                child: Bounce(
                  onTap: () {},
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: MyText(
                        text: "Edit",
                        size: 14,
                        color: kBlack,
                        weight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              Gap(10),
              Expanded(
                child: Bounce(
                  onTap: () {},
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    decoration: BoxDecoration(
                      color: kPrimaryColor2,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: MyText(
                        text: "View",
                        size: 14,
                        color: Colors.white,
                        weight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
