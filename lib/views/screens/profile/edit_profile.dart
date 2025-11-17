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
import 'package:paramount_credit_pathway/views/widget/my_textfeild.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final TextEditingController fullNameController = TextEditingController(
    text: "Chris Henry",
  );
  final TextEditingController emailController = TextEditingController(
    text: "christop234@gmail.com",
  );
  final TextEditingController phoneController = TextEditingController(
    text: "+ (56) 3646 565 5",
  );

  final FocusNode _focusNodeName = FocusNode();
  final FocusNode _focusNodeEmail = FocusNode();
  final FocusNode _focusNodePhone = FocusNode();

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    _focusNodeName.dispose();
    _focusNodeEmail.dispose();
    _focusNodePhone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(50),

              // Header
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
                    text: "Edit Profile",
                    size: 18,
                    color: kBlack,
                    weight: FontWeight.w600,
                  ),
                ],
              ),

              const Gap(40),

              // Profile Photo Section
              Center(
                child: Column(
                  children: [
                    CommonImageView(
                      imagePath: Assets.imagesUpload,
                      height: 120,
                      width: 120,
                    ),
                    const Gap(24),
                    MyText(
                      text: "Upload Profile Photo",
                      size: 18,
                      color: kBlack,
                      weight: FontWeight.w500,
                    ),
                    const Gap(8),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        spacing: 20,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: MyButton(
                              buttonText: "Remove Photo",
                              onTap: () {},
                              backgroundColor: kWhite,
                              fontColor: kSubText2,
                              radius: 25,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          Expanded(
                            child: MyButton(
                              buttonText: "Change Photo",
                              onTap: () {},
                              backgroundColor: kPrimaryColor2.withOpacity(0.2),
                              fontColor: kPrimaryColor2,
                              radius: 25,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const Gap(40),

              // Personal Information Section
              MyText(
                text: "PERSONAL INFORMATION",
                size: 12,
                color: kBlack.withOpacity(0.5),
                weight: FontWeight.w500,
                letterSpacing: 1,
              ),

              const Gap(20),

              // Full Name Field
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyTextField(
                    label: "Full name",
                    labelColor: kSubText2,
                    hint: "Full Name",
                    hintColor: kBlack.withOpacity(0.4),
                    controller: fullNameController,
                    focusNode: _focusNodeName,
                    radius: 25,
                    onChanged: (value) => setState(() {}),
                  ),
                ],
              ),

              MyTextField(
                label: "Email address",
                labelColor: kSubText2,
                hint: "Email address",
                hintColor: kBlack.withOpacity(0.4),
                controller: emailController,
                focusNode: _focusNodeEmail,
                radius: 25,
                onChanged: (value) => setState(() {}),
              ),

              // Phone Number Field
              MyTextField(
                label: "Phone number",
                labelColor: kSubText2,
                hint: "Phone number",
                hintColor: kBlack.withOpacity(0.4),
                controller: phoneController,
                focusNode: _focusNodePhone,
                radius: 25,
                onChanged: (value) => setState(() {}),
              ),

              const Gap(160),

              // Update Button
              MyButton(
                height: 60,
                buttonText: "Update",
                onTap: () {},
                backgroundColor: kBlack,
                fontColor: kWhite,
                radius: 30,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),

              const Gap(30),
            ],
          ),
        ),
      ),
    );
  }
}
