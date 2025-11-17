// ignore_for_file: prefer_const_constructors
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:paramount_credit_pathway/constants/app_colors.dart';
import 'package:paramount_credit_pathway/generated/assets.dart';
import 'package:paramount_credit_pathway/views/widget/common_image_view_widget.dart';
import 'package:paramount_credit_pathway/views/widget/custom_animated_column.dart';
import 'package:paramount_credit_pathway/views/widget/custom_dropdown.dart';
import 'package:paramount_credit_pathway/views/widget/drawer.dart';
import 'package:paramount_credit_pathway/views/widget/my_button_new.dart';
import 'package:paramount_credit_pathway/views/widget/my_text_widget.dart';
import 'package:paramount_credit_pathway/views/widget/my_textfeild.dart';

class DisputesLetterNewScreen extends StatefulWidget {
  const DisputesLetterNewScreen({super.key});

  @override
  State<DisputesLetterNewScreen> createState() =>
      _DisputesLetterNewScreenState();
}

class _DisputesLetterNewScreenState extends State<DisputesLetterNewScreen> {
  int _selectedTabIndex = 0;
  String? _selectedRewrite;
  final TextEditingController _letterController = TextEditingController();
  bool _isBold = false;
  bool _isItalic = false;
  bool _isUnderline = false;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<String> _tabs = ["Equifax", "Experian", "Transunion"];

  final List<String> _rewriteOptions = [
    "Initial Letter Re write",
    "Response Level 1",
    "Response Level 2",
  ];

  @override
  void initState() {
    super.initState();
    _letterController.text =
        """Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.

Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.

Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.

Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.

Lorem ipsum dolor sit amet,
consectetur elit,
sed do""";
  }

  @override
  void dispose() {
    _letterController.dispose();
    super.dispose();
  }

  final List<String> _options = [
    "Round 1 - E Oscar Bee Letter",
    "E-Oscar",
    "Simple Alternative",
  ];

  String round1 = "Round 1 - E Oscar Bee Letter";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: const CustomDrawer(),
      body: AnimatedListView(
        padding: EdgeInsets.all(20),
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
              const Gap(10),
              MyText(
                text: "Disputes Letter",
                size: 18,
                color: kBlack,
                weight: FontWeight.w600,
              ),
            ],
          ),
          const Gap(30),

          // Tabs
          Container(
            padding: EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: kWhite,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              children: List.generate(_tabs.length, (index) {
                final isSelected = _selectedTabIndex == index;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedTabIndex = index),
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color:
                            isSelected
                                ? kPrimaryColor2.withOpacity(0.2)
                                : Colors.transparent,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Center(
                        child: MyText(
                          text: _tabs[index],
                          size: 14,
                          weight: FontWeight.w600,
                          color:
                              isSelected ? kPrimaryColor2 : Color(0xFF9CA3AF),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),

          const Gap(24),

          // Template Selection Card
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyText(
                  text: "Chosen ${_tabs[_selectedTabIndex]} Letter Template",
                  size: 18,
                  weight: FontWeight.w600,
                  color: kBlack,
                ),
                const Gap(8),
                MyText(
                  text: "You can change the template on the fly if needed.",
                  size: 14,
                  color: kSubText,
                  weight: FontWeight.w400,
                ),
                const Gap(16),
                CustomDropDown2(
                  hint: "Select",
                  selectedValue: round1,
                  items: _options,
                  onChanged: (v) => setState(() => round1 = v!),
                  bgColor: const Color(0xFFF5F5F5),
                ),
              ],
            ),
          ),

          const Gap(24),

          // AI Rewrite Section
          MyText(
            text: "Use AI to Further Re - write",
            size: 20,
            weight: FontWeight.w600,
            color: kBlack,
          ),
          const Gap(4),
          MyText(
            text: "Selected Text Below",
            size: 20,
            weight: FontWeight.w600,
            color: kBlack,
          ),
          const Gap(12),
          MyText(
            text:
                "Highlight the text and then choose one of the options to\nhave AI rewrite it in real time.",
            size: 14,
            color: kSubText,
            weight: FontWeight.w400,
          ),

          const Gap(16),

          // Rewrite Options
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children:
                  _rewriteOptions.map((option) {
                    final isSelected = _selectedRewrite == option;
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedRewrite = option),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color:
                                isSelected
                                    ? kPrimaryColor2.withOpacity(0.2)
                                    : kWhite,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color:
                                  isSelected
                                      ? Color(0xFFF59E0B)
                                      : Colors.transparent,
                              width: 1,
                            ),
                          ),
                          child: MyText(
                            text: option,
                            size: 13,
                            weight: FontWeight.w500,
                            color: kPrimaryColor2,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
            ),
          ),

          const Gap(24),

          // Text Editor
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                // Formatting Toolbar
                Row(
                  children: [
                    _formatButton(
                      icon: Icons.format_italic,
                      isActive: _isItalic,

                      onTap: () => setState(() => _isItalic = !_isItalic),
                    ),
                    const Gap(8),
                    _formatButton(
                      icon: Icons.format_bold,
                      isActive: _isBold,
                      onTap: () => setState(() => _isBold = !_isBold),
                    ),
                    const Gap(8),
                    _formatButton(
                      icon: Icons.format_underline,
                      isActive: _isUnderline,
                      onTap: () => setState(() => _isUnderline = !_isUnderline),
                    ),
                  ],
                ),
                const Gap(16),
                Divider(color: Color(0xFFE5E7EB)),
                // Text Field
                MyTextField(
                  maxLines: 20,
                  hint: "Enter letter content...",

                  hintColor: kBlack,
                  controller: _letterController,
                  radius: 24,
                  onChanged: (value) => setState(() {}),
                ),
              ],
            ),
          ),

          const Gap(24),

          // Action Buttons
          Row(
            children: [
              Expanded(
                child: MyButton(
                  onTap: () {},
                  buttonText: "Send Mail",
                  backgroundColor: kBlack,
                  fontColor: Colors.white,
                  height: 60,
                  radius: 30,
                  fontSize: 16,
                  hasgrad: false,
                ),
              ),
              const Gap(24),
              Expanded(
                child: MyButton(
                  onTap: () {},
                  buttonText: "Download & Mail",
                  backgroundColor: kPrimaryColor2,
                  fontColor: Colors.white,
                  height: 60,
                  radius: 30,
                  fontSize: 16,
                  hasgrad: false,
                ),
              ),
            ],
          ),

          const Gap(40),
        ],
      ),
    );
  }

  Widget _formatButton({
    required IconData icon,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isActive ? Color(0xFFF5F5F5) : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(icon, size: 24, color: kBlack),
      ),
    );
  }
}
