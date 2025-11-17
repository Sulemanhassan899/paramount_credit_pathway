import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:paramount_credit_pathway/constants/app_colors.dart';
import 'package:paramount_credit_pathway/generated/assets.dart';
import 'package:paramount_credit_pathway/views/screens/bottomsheets/bottom_sheets_2.dart';
import 'package:paramount_credit_pathway/views/screens/profile/account_setting.dart';
import 'package:paramount_credit_pathway/views/screens/profile/documents.dart';
import 'package:paramount_credit_pathway/views/screens/profile/edit_profile.dart';
import 'package:paramount_credit_pathway/views/screens/profile/language.dart';
import 'package:paramount_credit_pathway/views/screens/subscriptions/subscription_setting.dart';
import 'package:paramount_credit_pathway/views/widget/common_image_view_widget.dart';
import 'package:paramount_credit_pathway/views/widget/drawer.dart';
import 'package:paramount_credit_pathway/views/widget/my_text_widget.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({Key? key}) : super(key: key);

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: const CustomDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Header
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
                  text: 'User Profile',

                  size: 18,
                  color: kBlack,
                  weight: FontWeight.w600,
                ),
              ],
            ),
            const Gap(20),

            // Profile Card
            Container(
              margin: const EdgeInsets.symmetric(vertical: 10),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(width: 40),
                      // Profile Image
                      CommonImageView(
                        imagePath: Assets.imagesProfileMainChatAvatar,
                        height: 60,
                      ), // Edit Icon
                      Bounce(
                        onTap: () {
                          Get.to(() => EditProfileScreen());
                        },
                        child: CommonImageView(
                          imagePath: Assets.imagesEdit,
                          height: 44,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  MyText(
                    text: 'Christopher Henry',

                    size: 16,
                    color: kBlack,
                    weight: FontWeight.w600,
                  ),

                  const SizedBox(height: 8),
                  MyText(
                    text: 'christopherhenry34@gmail.com',

                    size: 14,
                    color: kSubText2,
                    weight: FontWeight.w400,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Settings Label
            Align(
              alignment: Alignment.centerLeft,
              child: MyText(
                text: 'SETTINGS',
                size: 14,
                letterSpacing: 1,
                color: kSubText2,
                weight: FontWeight.w400,
              ),
            ),

            const SizedBox(height: 12),

            // Settings Items
            _buildSettingItem(
              icon: Assets.imagesSetting,
              title: 'Account Settings',
              onTap: () {
                Get.to(() => const AccountSettingsScreen());
              },
            ),
            _buildSettingItem(
              icon: Assets.imagesBlackCrown,
              title: 'Subscriptions',
              onTap: () {
                Get.to(() => SubscriptionScreen());
              },
            ),
            _buildSettingItem(
              icon: Assets.imagesRecieptBlack,
              title: 'Documents',
              onTap: () {
                Get.to(() => DocumentsScreen());
              },
            ),
            _buildSettingItem(
              icon: Assets.imagesGlobal,
              title: 'Language',
              onTap: () {
                Get.to(() => LanguageScreen());
              },
            ),
            _buildSettingItem(
              icon: Assets.imagesLogout,
              title: 'Logout',

              onTap: () {
                LogoutBottomSheet(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingItem({
    required String icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Bounce(
      onTap: onTap,

      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 4,
          ),
          title: Row(
            spacing: 6,
            children: [
              CommonImageView(imagePath: icon, height: 40),
              MyText(
                text: title,

                size: 16,
                color: kBlack,
                weight: FontWeight.w500,
              ),
            ],
          ),

          trailing: const Icon(Icons.chevron_right, color: kBlack, size: 24),
        ),
      ),
    );
  }
}
