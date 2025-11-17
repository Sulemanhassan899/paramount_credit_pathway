// ignore_for_file: prefer_const_constructors

import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:paramount_credit_pathway/constants/app_colors.dart';
import 'package:paramount_credit_pathway/generated/assets.dart';
import 'package:paramount_credit_pathway/views/widget/common_image_view_widget.dart';
import 'package:paramount_credit_pathway/views/widget/custom_animated_column.dart';
import 'package:paramount_credit_pathway/views/widget/my_text_widget.dart';

class ArticleDetailsScreen extends StatefulWidget {
  const ArticleDetailsScreen({super.key});

  @override
  State<ArticleDetailsScreen> createState() => _ArticleDetailsScreenState();
}

class _ArticleDetailsScreenState extends State<ArticleDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kbackground,
      body: Stack(
        children: [
          AnimatedListView(
            padding: const EdgeInsets.all(20),
            children: [
              const Gap(50),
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
                    text: "Article Details",
                    size: 18,
                    color: kBlack,
                    weight: FontWeight.w600,
                  ),
                ],
              ),
              const Gap(30),
              MyText(
                text: "How to Read a Credit Report",
                size: 24,
                color: kBlack,
                weight: FontWeight.w700,
              ),
              const Gap(5),
              Row(
                children: [
                  MyText(
                    text: "Alan Muller",
                    size: 14,
                    color: kSubText2,
                    weight: FontWeight.w500,
                  ),
                  MyText(
                    text: " | 2 days ago",
                    size: 14,
                    color: kSubText2,
                    weight: FontWeight.w500,
                  ),
                  MyText(
                    text: " | Read time: 5 mins",
                    size: 14,
                    color: kSubText2,
                    weight: FontWeight.w500,
                  ),
                ],
              ),
              const Gap(20),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: CommonImageView(
                  imagePath:
                      Assets
                          .imagesRectangle3, // Replace with actual asset path for the credit history image
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              const Gap(30),
              MyText(
                text: "Introduction",
                size: 20,
                color: kBlack,
                weight: FontWeight.w600,
              ),
              const Gap(10),
              MyText(
                text:
                    "Understand your credit report step by step and take control of your financial future.",
                size: 16,
                color: kSubText2,
                weight: FontWeight.w500,
              ),
              Gap(10),
              Divider(color: kDividerColor, height: 4),
              Gap(10),

              MyText(
                text: "What Your Credit Report Shows",
                size: 20,
                color: kBlack,
                weight: FontWeight.w600,
              ),
              const Gap(10),
              MyText(
                text:
                    "Your credit report is a snapshot of your financial activity. It includes your personal details, credit accounts, payment history, and any negative records such as late payments or collections. Learning what each section means helps you identify areas to improve.",
                size: 16,
                color: kSubText2,
                weight: FontWeight.w500,
              ),
              Gap(10),
              Divider(color: kDividerColor, height: 4),
              Gap(10),

              MyText(
                text: "Key Sections to Review",
                size: 20,
                color: kBlack,
                weight: FontWeight.w600,
              ),
              const Gap(10),
              MyText(
                text:
                    "Your credit report is a snapshot of your financial activity. It includes your personal details, credit accounts, payment history, and any negative records such as late payments or collections. Learning what each section means helps you identify areas to improve.",
                size: 16,
                color: kSubText2,
                weight: FontWeight.w500,
              ),
              const Gap(10),
              MyText(
                text:
                    "Lorem ipsum dolor sit amet, consectetur adipiscing elit.",
                size: 16,
                color: kSubText2,
                weight: FontWeight.w500,
              ),
              Gap(10),
              Divider(color: kDividerColor, height: 4),
              Gap(10),
              MyText(
                text: "Key Sections to Review",
                size: 20,
                color: kBlack,
                weight: FontWeight.w600,
              ),
              const Gap(10),
              MyText(
                text:
                    "Your credit report is a snapshot of your financial activity. It includes your personal details, credit accounts, payment history, and any negative records such as late payments or collections. Learning what each section means helps you identify areas to improve.",
                size: 16,
                color: kSubText2,
                weight: FontWeight.w500,
              ),
              const Gap(10),
              MyText(
                text:
                    "Lorem ipsum dolor sit amet, consectetur adipiscing elit.",
                size: 16,
                color: kSubText2,
                weight: FontWeight.w500,
              ),
            ],
          ),

          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
              decoration: BoxDecoration(
                color: kBlack,
                borderRadius: BorderRadius.circular(50),
                border: Border.all(color: Colors.black, width: 2),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Bounce(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 16,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(color: Colors.black, width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Share Icon
                            CommonImageView(
                              imagePath:
                                  Assets.imagesShare, // Add your share icon
                              width: 22,
                              height: 22,
                            ),
                            const Text(
                              "Share",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),

                            // Like Button
                          ],
                        ),
                      ),
                    ),
                  ),
                  Bounce(
                    child: CommonImageView(
                      imagePath: Assets.imagesLike,
                      height: 50,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
