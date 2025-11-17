// ignore_for_file: prefer_const_constructors
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:paramount_credit_pathway/constants/app_colors.dart';
import 'package:paramount_credit_pathway/generated/assets.dart';
import 'package:paramount_credit_pathway/views/widget/common_image_view_widget.dart';
import 'package:paramount_credit_pathway/views/widget/my_button_new.dart';
import 'package:paramount_credit_pathway/views/widget/my_text_widget.dart';

class DocumentsScreen extends StatefulWidget {
  const DocumentsScreen({super.key});

  @override
  State<DocumentsScreen> createState() => _DocumentsScreenState();
}

class _DocumentsScreenState extends State<DocumentsScreen> {
  // Sample documents (same as your design)
  final List<Map<String, String>> documents = [
    {"name": "Lorem ipsum.pdf", "size": "1.6 mb"},
    {"name": "Lorem ipsum.pdf", "size": "1.6 mb"},
    {"name": "Lorem ipsum.pdf", "size": "1.6 mb"},
    {"name": "Lorem ipsum.pdf", "size": "1.6 mb"},
    {"name": "Lorem ipsum.pdf", "size": "1.6 mb"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
                const Gap(10),
                MyText(
                  text: "Documents",
                  size: 16,
                  color: kBlack,
                  weight: FontWeight.w600,
                ),
              ],
            ),

            const Gap(30),

            // Documents List
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(0),
                itemCount: documents.length,
                itemBuilder: (context, index) {
                  final doc = documents[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // PDF Icon
                          Row(
                            children: [
                              CommonImageView(
                                imagePath: Assets.imagesPdf, // Add this asset
                                height: 44,
                                radius: 12,
                              ),

                              const Gap(16),

                              // File Name + Size
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  MyText(
                                    text: doc["name"]!,
                                    size: 16,
                                    weight: FontWeight.w500,
                                    color: kBlack,
                                    maxLines: 1,
                                  ),
                                  const Gap(2),
                                  MyText(
                                    text: doc["size"]!,
                                    size: 14,
                                    color: kBlack.withOpacity(0.6),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          MyButton(
                            width: 85,
                            buttonText: "Download",
                            onTap: () {},
                            backgroundColor: kPrimaryColor2,
                            fontColor: kWhite,
                            radius: 12,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const Gap(20),
          ],
        ),
      ),
    );
  }
}
