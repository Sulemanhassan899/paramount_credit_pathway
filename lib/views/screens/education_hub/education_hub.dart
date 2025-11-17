// ignore_for_file: prefer_const_constructors
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:paramount_credit_pathway/constants/app_colors.dart';
import 'package:paramount_credit_pathway/generated/assets.dart';
import 'package:paramount_credit_pathway/views/screens/education_hub/action_detail.dart';
import 'package:paramount_credit_pathway/views/widget/common_image_view_widget.dart';
import 'package:paramount_credit_pathway/views/widget/drawer.dart';
import 'package:paramount_credit_pathway/views/widget/my_text_widget.dart';

class EducationHubScreen extends StatefulWidget {
  const EducationHubScreen({super.key});

  @override
  State<EducationHubScreen> createState() => _EducationHubScreenState();
}

class _EducationHubScreenState extends State<EducationHubScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: const CustomDrawer(),
      backgroundColor: kbackground,
      body: ListView(
        padding: const EdgeInsets.all(20),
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
                text: "Education Hub",
                size: 18,
                color: kBlack,
                weight: FontWeight.w600,
              ),
            ],
          ),
          const Gap(30),

          // Follow the Path Section
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyText(
                text: "Follow the Path",
                size: 24,
                color: kBlack,
                weight: FontWeight.w700,
              ),
              MyText(
                text:
                    "Your Pathway to Success. Explore tips and education that are crafted to help you reach your goals.",
                paddingTop: 5,
                size: 16,
                color: kSubText2,
                weight: FontWeight.w500,
              ),
              const Gap(20),
              SizedBox(
                height: 180,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildFollowPathCard(),
                    const SizedBox(width: 10),

                    _buildFollowPathCard(),
                    const SizedBox(width: 10),

                    _buildFollowPathCard(),
                    const SizedBox(width: 10),
                    // Add more cards if needed
                  ],
                ),
              ),
            ],
          ),

          const Gap(10),
          MyText(
            text: "Video Tutorials",
            size: 24,
            color: kBlack,
            weight: FontWeight.w700,
          ),
          const Gap(10),
          _buildVideoCard(
            title: "Boost Your Score in 5 Steps",
            description:
                "Understand your credit report step by step and take control of your...",
            author: "Alan Muller",
            duration: "5 mins",
            imagePath: Assets.imagesRetangle2, // Replace with actual asset
            showTimeAgo: false,
          ),
          const Gap(10),
          _buildVideoCard(
            title: "Boost Your Score in 5 Steps",
            description:
                "Understand your credit report step by step and take control of your...",
            author: "Alan Muller",
            duration: "5 mins",
            imagePath: Assets.imagesRetangle2, // Replace with actual asset
            showTimeAgo: false,
          ),
          const Gap(10),
          _buildVideoCard(
            title: "Boost Your Score in 5 Steps",
            description:
                "Understand your credit report step by step and take control of your...",
            author: "Alan Muller",
            duration: "5 mins",
            imagePath: Assets.imagesRetangle2, // Replace with actual asset
            showTimeAgo: false,
          ),
          const Gap(10),
          _buildVideoCard(
            title: "Boost Your Score in 5 Steps",
            description:
                "Understand your credit report step by step and take control of your...",
            author: "Alan Muller",
            duration: "5 mins",
            imagePath: Assets.imagesRetangle2, // Replace with actual asset
            showTimeAgo: false,
          ),
          const Gap(10),

          _buildVideoCard(
            title: "Boost Your Score in 5 Steps",
            description:
                "Understand your credit report step by step and take control of your...",
            author: "Alan Muller",
            duration: "5 mins",
            imagePath: Assets.imagesRetangle2, // Replace with actual asset
            showTimeAgo: false,
          ),
          const Gap(10),
          _buildVideoCard(
            title: "Boost Your Score in 5 Steps",
            description:
                "Understand your credit report step by step and take control of your...",
            author: "Alan Muller",
            duration: "5 mins",
            imagePath: Assets.imagesRetangle2, // Replace with actual asset
            showTimeAgo: false,
          ),
          const Gap(10),
        ],
      ),
    );
  }

  Widget _buildFollowPathCard() {
    return Container(
      width: MediaQuery.of(context).size.width - 60, // Constrain width
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: CommonImageView(
              imagePath: Assets.imagesRetangle2, // Ensure this asset exists
              width: 122,
              height: 160,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 10),
          // Use Flexible instead of Expanded to avoid unbounded error
          Flexible(
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    MyText(
                      text: "Understanding the Differences Between...",
                      size: 18,
                      color: kBlack,
                      paddingTop: 15,
                      paddingBottom: 6,
                      paddingLeft: 10,
                      weight: FontWeight.w600,
                      maxLines: 2,
                      textOverflow: TextOverflow.ellipsis,
                    ),
                    MyText(
                      text:
                          "Understand your credit report step by step and take control of your...",
                      size: 14,
                      color: kSubText2,
                      paddingBottom: 6,
                      paddingLeft: 10,
                      weight: FontWeight.w500,
                      maxLines: 2,
                      textOverflow: TextOverflow.ellipsis,
                    ),
                    MyText(
                      text: "Presented by Paramount Credit Pathway",
                      size: 14,
                      color: kSubText2,
                      paddingTop: 8,
                      paddingLeft: 10,
                      weight: FontWeight.w500,
                    ),
                  ],
                ),
                Positioned(
                  right: 10,
                  top: 0,
                  child: MyText(
                    text: "2 days ago",
                    size: 12,
                    color: kSubText2,
                    weight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoCard({
    required String title,
    required String description,
    required String author,
    required String duration,
    required String imagePath,
    required bool showTimeAgo,
  }) {
    return Bounce(
      onTap: () => Get.to(() => ArticleDetailsScreen()),

      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: kWhite,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: CommonImageView(
                imagePath: imagePath,
                width: 122,
                height: 122,
                fit: BoxFit.cover,
              ),
            ),
                           
            const SizedBox(width: 10),
            Expanded(
              child: Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MyText(
                        text: title,
                        size: 18,
                        color: kBlack,
                        paddingTop: 15,
                        paddingBottom: 6,
                        paddingLeft: 10,
                        weight: FontWeight.w600,
                        maxLines: 2,
                        textOverflow: TextOverflow.ellipsis,
                      ),
                      MyText(
                        text: description,
                        size: 14,
                        color: kSubText2,
                        paddingBottom: 6,
                        paddingLeft: 10,
                        weight: FontWeight.w500,
                        maxLines: 2,
                        textOverflow: TextOverflow.ellipsis,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 10, top: 8),
                        child: Row(
                          children: [
                            MyText(
                              text: author,
                              size: 14,
                              color: kSubText2,
                              weight: FontWeight.w500,
                            ),
                            MyText(
                              text: " | Read: $duration",
                              size: 14,
                              color: kSubText2,
                              weight: FontWeight.w500,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (showTimeAgo)
                    Positioned(
                      right: 10,
                      top: 0,
                      child: MyText(
                        text: "2 days ago",
                        size: 12,
                        color: kSubText2,
                        weight: FontWeight.w500,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
