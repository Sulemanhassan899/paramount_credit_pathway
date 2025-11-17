// ignore_for_file: prefer_const_constructors
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:paramount_credit_pathway/constants/app_colors.dart';
import 'package:paramount_credit_pathway/generated/assets.dart';
import 'package:paramount_credit_pathway/views/screens/bottomsheets/bottom_sheets_2.dart';
import 'package:paramount_credit_pathway/views/screens/chat_module/chat_main.dart';
import 'package:paramount_credit_pathway/views/screens/dispute/dispute.dart';
import 'package:paramount_credit_pathway/views/screens/dispute/dispute_center_2.dart';
import 'package:paramount_credit_pathway/views/screens/dispute/dispute_letters.dart';
import 'package:paramount_credit_pathway/views/screens/dispute/dispute_letters_new.dart';
import 'package:paramount_credit_pathway/views/screens/education_hub/education_hub.dart';
import 'package:paramount_credit_pathway/views/screens/home/home.dart';
import 'package:paramount_credit_pathway/views/screens/profile/profile_setting.dart';
import 'package:paramount_credit_pathway/views/widget/common_image_view_widget.dart';
import 'package:paramount_credit_pathway/views/widget/my_text_widget.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({super.key});

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  bool isDisputesExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: kWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Gap(60),
            _buildHeader(),
            Gap(20),
            const Divider(height: 1, color: Colors.black12),
            Gap(16),

            // ✅ Drawer Items
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _buildItem(
                    icon: Assets.imagesHome,
                    title: 'Home',
                    onTap: () => Get.off(() => HomeScreen()),
                  ),
                  Divider(color: kDividerColor),

                  _buildExpandableItem(
                    icon: Assets.imagesDiscover,
                    title: 'Disputes',

                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildSubItem('Disputes List', () {
                              Get.off(() => DisputeLettersScreen());
                            }),
                            _buildSubItem('Dispute Results', () {
                              Get.off(() => DisputeCenter2());
                            }),
                            _buildSubItem('Dispute Letters', () {
                              Get.off(() => DisputesLetterNewScreen());
                            }),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Divider(color: kDividerColor),

                  _buildItem(
                    icon: Assets.imagesReceipt,
                    title: 'Education',
                    onTap: () => Get.off(() => EducationHubScreen()),
                  ),
                  Divider(color: kDividerColor),

                  _buildItem(
                    icon: Assets.imagesAdvisor,
                    title: 'Advisor',
                    onTap: () => Get.off(() => ChatScreen()),
                  ),
                  Divider(color: kDividerColor),
                  _buildItem(
                    icon: Assets.imagesProfile,
                    title: 'User Profile',
                    onTap: () {
                      Get.off(() => UserProfileScreen());
                    },
                  ),
                ],
              ),
            ),

            const Divider(height: 1, color: Colors.black12),
            Gap(12),
            // ✅ Logout Button
            ListTile(
              leading: CommonImageView(
                imagePath: Assets.imagesLogoutNew,
                height: 32,
              ),
              title: MyText(
                text: 'Logout',
                size: 18,
                color: kredColor,
                weight: FontWeight.w500,
              ),
              onTap: () {
                LogoutBottomSheet(context);
              },
            ),
            const Gap(20),
          ],
        ),
      ),
    );
  }

  // ✅ Header Section
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          CommonImageView(imagePath: Assets.imagesChatAvatar, height: 50),
          const Gap(12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              MyText(
                text: 'Christopher H.',
                size: 20,
                weight: FontWeight.w600,
                letterSpacing: 0.5,
                paddingBottom: 5,
              ),
              MyText(
                text: 'christop234@gmail.com',
                size: 14,
                letterSpacing: 0.3,
                weight: FontWeight.w400,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ✅ Standard Item
  Widget _buildItem({
    required String icon,
    required String title,
    required VoidCallback onTap,
    Widget? trailing,
  }) {
    return ListTile(
      leading: CommonImageView(imagePath: icon, height: 32),
      title: MyText(text: title, size: 16, weight: FontWeight.w600),
      trailing: trailing,
      onTap: onTap,
    );
  }

  // ✅ Expandable Section
  Widget _buildExpandableItem({
    required String icon,
    required String title,
    required List<Widget> children,
  }) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        leading: CommonImageView(imagePath: icon, height: 32),
        title: MyText(
          text: title,
          size: 16,
          weight: FontWeight.w600,
          onTap: () => Get.off(() => DisputeScreen()),
        ),
        trailing: Icon(
          isDisputesExpanded ? Icons.expand_less : Icons.expand_more,
          color: kBlack,
          size: 28,
        ),
        onExpansionChanged: (value) {
          setState(() => isDisputesExpanded = value);
        },
        childrenPadding: const EdgeInsets.only(left: 20, bottom: 8),
        children: children,
      ),
    );
  }

  // ✅ Sub-item for expandable menus
  Widget _buildSubItem(String title, VoidCallback onTap) {
    return Bounce(
      onTap: onTap,
      child: ListTile(
        dense: true,
        visualDensity: VisualDensity.compact,
        contentPadding: EdgeInsets.only(left: 24),
        title: MyText(
          text: title,
          size: 16,
          color: kBlack,
          weight: FontWeight.w400,
        ),
      ),
    );
  }
}
