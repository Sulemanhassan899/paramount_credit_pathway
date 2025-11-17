// ignore_for_file: prefer_const_constructors
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:paramount_credit_pathway/constants/app_colors.dart';
import 'package:paramount_credit_pathway/generated/assets.dart';
import 'package:paramount_credit_pathway/views/screens/auth/otp.dart';
import 'package:paramount_credit_pathway/views/widget/common_image_view_widget.dart';
import 'package:paramount_credit_pathway/views/widget/custom_animated_column.dart';
import 'package:paramount_credit_pathway/views/widget/custom_checkbox_widget.dart';
import 'package:paramount_credit_pathway/views/widget/custom_dropdown.dart';
import 'package:paramount_credit_pathway/views/widget/my_button_new.dart';
import 'package:paramount_credit_pathway/views/widget/my_text_widget.dart';
import 'package:paramount_credit_pathway/views/widget/my_textfeild.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final FocusNode _focusNodeName = FocusNode();
  final FocusNode _focusNodeEmail = FocusNode();
  final FocusNode _focusNodePhone = FocusNode();
  final FocusNode _focusNodePass = FocusNode();
  final FocusNode _focusNodeConfirm = FocusNode();
  final FocusNode _focusNodeAddress = FocusNode();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  bool _agreeToTerms = false;
  String _howDidYouHear = "How did you hear about us?"; // Default hint
  bool get _isButtonActive =>
      _nameController.text.trim().isNotEmpty &&
      _emailController.text.trim().isNotEmpty &&
      _phoneController.text.trim().isNotEmpty &&
      _passController.text.trim().isNotEmpty &&
      _confirmController.text.trim().isNotEmpty &&
      _addressController.text.trim().isNotEmpty &&
      _agreeToTerms;

  @override
  void dispose() {
    _focusNodeName.dispose();
    _focusNodeEmail.dispose();
    _focusNodePhone.dispose();
    _focusNodePass.dispose();
    _focusNodeConfirm.dispose();
    _focusNodeAddress.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passController.dispose();
    _confirmController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: kbackground,
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Terms Checkbox
              CustomCheckbox(
                text: "I agree to the ",
                text2: "Terms and Conditions",
                textcolor: kBlack,
                onChanged: (value) {
                  setState(() {
                    _agreeToTerms = value;
                  });
                },
              ),
              Gap(16),
              MyButton(
                onTap: () {
                  Get.to(() => OtpScreen());
                  ;
                },
                fontSize: 18,
                radius: 30,
                height: 60,
                buttonText: "Continue",
                backgroundColor: _isButtonActive ? kBlack : kBlack100,
                fontColor: Colors.white,
                hasgrad: false,
              ),
              Gap(20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MyText(
                    text: "Already have an Account?",
                    size: 16,
                    color: kSubText2,
                    weight: FontWeight.w600,
                  ),
                  Gap(6),
                  Bounce(
                    onTap: () {
                      Get.back(); // Go back to Login
                    },
                    child: MyText(
                      text: "Back to Login",
                      size: 16,
                      color: kPrimaryColor2,
                      weight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Gap(20),
            ],
          ),
        ),
        body: AnimatedListView(
          physics: BouncingScrollPhysics(),
          padding: const EdgeInsets.all(16),
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(50),
                // Back Button
                Align(
                  alignment: Alignment.centerLeft,
                  child: Bounce(
                    onTap: () => Get.back(),
                    child: CommonImageView(
                      imagePath: Assets.imagesBack,
                      height: 50,
                    ),
                  ),
                ),
                Gap(20),
                MyText(
                  text: "Join the Path to Better Credit!",
                  size: 24,
                  color: kFontText,
                  weight: FontWeight.w700,
                ),
                Gap(8),
                MyText(
                  text: "Please enter your information to register.",
                  size: 14,
                  color: kSubText2,
                  weight: FontWeight.w500,
                ),
                Gap(32),

                // Full Name
                MyTextField(
                  hint: "Full name",
                  hintColor: kBlack,
                  controller: _nameController,
                  alwaysShowLabel: true,
                  focusNode: _focusNodeName,
                  radius: 24,
                  suffix: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: CommonImageView(
                      imagePath:
                          Assets.imagesProfile, // assume you have user icon
                      height: 20,
                      width: 20,
                    ),
                  ),
                  onChanged: (_) => setState(() {}),
                ),

                // Email Address
                MyTextField(
                  hint: "Email address",
                  hintColor: kBlack,
                  controller: _emailController,
                  alwaysShowLabel: true,
                  focusNode: _focusNodeEmail,
                  radius: 24,
                  suffix: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: CommonImageView(
                      imagePath: Assets.imagesEmail,
                      height: 20,
                      width: 20,
                    ),
                  ),
                  onChanged: (_) => setState(() {}),
                ),

                // Phone Number
                MyTextField(
                  hint: "Phone number",
                  hintColor: kBlack,
                  controller: _phoneController,
                  alwaysShowLabel: true,
                  focusNode: _focusNodePhone,
                  radius: 24,
                  keyboardType: TextInputType.phone,
                  suffix: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: CommonImageView(
                      imagePath: Assets.imagesCall, // assume phone icon exists
                      height: 20,
                      width: 20,
                    ),
                  ),
                  onChanged: (_) => setState(() {}),
                ),

                // Create Password
                MyTextField(
                  hint: "Create Password",
                  hintColor: kBlack,
                  controller: _passController,
                  isObSecure: true,
                  alwaysShowLabel: true,
                  focusNode: _focusNodePass,
                  radius: 24,
                  suffix: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: CommonImageView(
                      imagePath: Assets.imagesEye,
                      height: 20,
                      width: 20,
                    ),
                  ),
                  onChanged: (_) => setState(() {}),
                ),

                // Confirm Password
                MyTextField(
                  hint: "Confirm Password",
                  hintColor: kBlack,
                  controller: _confirmController,
                  isObSecure: true,
                  alwaysShowLabel: true,
                  focusNode: _focusNodeConfirm,
                  radius: 24,
                  suffix: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: CommonImageView(
                      imagePath: Assets.imagesEye,
                      height: 20,
                      width: 20,
                    ),
                  ),
                  onChanged: (_) => setState(() {}),
                ),

                // How did you hear about us?
                CustomDropDown(
                  hint: "How did you hear about us?",
                  items: [
                    "Lender",
                    "Realtor",
                    "Friend",

                    "Instagram",
                    "Facebook",
                    "TikTok",
                    "App Store",
                    "Google",
                  ],
                  selectedValue: _howDidYouHear,
                  onChanged: (value) {
                    setState(() {
                      _howDidYouHear = value;
                    });
                  },
                ),
                // Mailing Address
                MyTextField(
                  hint: "Mailing Address",
                  hintColor: kBlack,
                  controller: _addressController,
                  alwaysShowLabel: true,
                  focusNode: _focusNodeAddress,
                  radius: 24,
                  suffix: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: CommonImageView(
                      imagePath: Assets.imagesEmail, // or location icon
                      height: 20,
                      width: 20,
                    ),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                Gap(40),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
