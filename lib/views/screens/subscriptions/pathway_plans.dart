import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:paramount_credit_pathway/constants/app_colors.dart';
import 'package:paramount_credit_pathway/generated/assets.dart';
import 'package:paramount_credit_pathway/views/screens/bottomsheets/bottom_sheets.dart'
    show selectPaymentBottomSheet;
import 'package:paramount_credit_pathway/views/screens/profile/privacy_policy.dart';
import 'package:paramount_credit_pathway/views/screens/profile/terms_condition.dart';
import 'package:paramount_credit_pathway/views/widget/common_image_view_widget.dart';
import 'package:paramount_credit_pathway/views/widget/my_button_new.dart';
import 'package:paramount_credit_pathway/views/widget/my_text_widget.dart';

class PathwayPlansScreen extends StatefulWidget {
  @override
  State<PathwayPlansScreen> createState() => _PathwayPlansScreenState();
}

class _PathwayPlansScreenState extends State<PathwayPlansScreen> {
  final PageController _pageController = PageController(viewportFraction: 0.85);

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: kContainerBackgroundGradeintColor,
        ),
        child: Column(
          children: [
            const SizedBox(height: 100),

            CommonImageView(imagePath: Assets.imagesSucess3, height: 124),

            const SizedBox(height: 40),

            // Title
            MyText(
              text: "Pathway Plans",
              size: 24,
              weight: FontWeight.w500,
              color: kBlack,
            ),

            const SizedBox(height: 8),

            MyText(
              text: "Select Your Plan to Get Started",
              size: 14,
              weight: FontWeight.w500,
              color: Color(0xFF757575),
            ),

            const SizedBox(height: 20),

            // Swipeable Plans
            Expanded(
              child: PageView(
                
                padEnds: true,
                pageSnapping: false,
                controller: _pageController,
                children: const [
                  PlanCard(
                    title: "Pathway Lite",
                    price: r"$9.95",
                    features: [
                      "Import credit report",
                      "Generate dispute letters",
                      "Basic credit tips",
                    ],
                    isMiddle: false,
                  ),
                  PlanCard(
                    title: "Pathway Core",
                    price: r"$19.95",
                    features: [
                      "Import credit report",
                      "Generate & download dispute letters",
                      "Personalized Credit Blueprint",
                      "1 on 1 credit advisor",
                    ],
                    isMiddle: true,
                  ),
                  PlanCard(
                    title: "Pathway Pro",
                    price: r"$29.95",
                    features: [
                      "Everything in Core",
                      "Unlimited dispute letters",
                      "Priority support",
                      "Monthly coaching calls",
                    ],
                    isMiddle: false,
                  ),
                  PlanCard(
                    title: "Pathway Elite",
                    price: r"$49.95",
                    features: [
                      "Everything in Pro",
                      "Dedicated credit specialist",
                      "Identity theft protection",
                      "Credit monitoring alerts",
                    ],
                    isMiddle: false,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 60),

            // Terms Text
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    spacing: 5,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      MyText(
                        text: "By clicking continue you agree to",
                        size: 14,
                        weight: FontWeight.w500,
                        color: kSubText2,
                      ),

                      MyText(
                        onTap: () {
                          Get.to(() => TermsAndConditionsScreen());
                        },
                        text: "Terms & Conditions",
                        size: 14,
                        weight: FontWeight.w500,
                        color: kPrimaryColor2,
                      ),
                    ],
                  ),
                  Row(
                    spacing: 5,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const MyText(
                        text: "and our",
                        size: 14,
                        weight: FontWeight.w500,
                        color: kSubText2,
                      ),
                      MyText(
                        onTap: () {
                          Get.to(() => PrivacyPolicyScreen());
                        },
                        text: "Privacy Policy",
                        size: 14,
                        weight: FontWeight.w500,
                        color: kPrimaryColor2,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class PlanCard extends StatelessWidget {
  final String title;
  final String price;
  final List<String> features;
  final bool isMiddle;

  const PlanCard({
    super.key,
    required this.title,
    required this.price,
    required this.features,
    required this.isMiddle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyText(text: title, size: 24, weight: FontWeight.w700, color: kBlack),
          const SizedBox(height: 16),
          MyText(
            text:
                "AI powered credit analysis and Disputes, ready to send DIY Credit Repair letters, score boosting education and tips",
            size: 16,
            weight: FontWeight.w400,
            color: kSubText2,
          ),
          const SizedBox(height: 12),
          MyText(
            text: price, // Now uses passed price
            size: 32,
            weight: FontWeight.w700,
            color: kBlack,
          ),
          const SizedBox(height: 12),
          MyText(text: "This includes:", size: 16, color: kSubText2),
          const SizedBox(height: 10),

          // Features List
          ...features.map(
            (feature) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CommonImageView(imagePath: Assets.imagesTick, height: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: MyText(text: feature, size: 16, color: kBlack),
                  ),
                ],
              ),
            ),
          ),

          MyButton(
            onTap: () {
              selectPaymentBottomSheet(context);
            },
            buttonText: "Continue",
            backgroundColor: kPrimaryColor2,
            fontColor: kWhite,
            height: 56,
            radius: 28,
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
    );
  }
}
