// // ignore_for_file: prefer_const_constructors
// import 'package:bounce/bounce.dart';
// import 'package:flutter/material.dart';
// import 'package:gap/gap.dart';
// import 'package:get/get.dart';
// import 'package:paramount_credit_pathway/constants/app_colors.dart';
// import 'package:paramount_credit_pathway/generated/assets.dart';
// import 'package:paramount_credit_pathway/views/screens/bottomsheets/bottom_sheets_2.dart';
// import 'package:paramount_credit_pathway/views/screens/profile/change_password.dart';
// import 'package:paramount_credit_pathway/views/screens/profile/help_center.dart';
// import 'package:paramount_credit_pathway/views/screens/profile/privacy_policy.dart';
// import 'package:paramount_credit_pathway/views/screens/profile/terms_condition.dart';
// import 'package:paramount_credit_pathway/views/widget/common_image_view_widget.dart';
// import 'package:paramount_credit_pathway/views/widget/my_text_widget.dart';

// class AccountSettingsScreen extends StatefulWidget {
//   const AccountSettingsScreen({super.key});

//   @override
//   State<AccountSettingsScreen> createState() => _AccountSettingsScreenState();
// }

// class _AccountSettingsScreenState extends State<AccountSettingsScreen> {
//   bool notificationsEnabled = true;

//   // List of settings items
//   final List<Map<String, dynamic>> settingsItems = [
//     {
//       "icon": Assets.imagesPasswordKey,
//       "title": "Change Password",
//       "hasArrow": true,
//       "onTap": () {
//         Get.to(() => ChangePasswordScreen());
//       },
//     },
//     {
//       "icon": Assets.imagesNotificationBlack,
//       "title": "Enable Notifications",
//       "hasToggle": true,
//       "value": true,
//     },
//   ];

//   late final List<Map<String, dynamic>> aboutItems;

//   @override
//   void initState() {
//     super.initState();
//     aboutItems = [
//       {
//         "icon": Assets.imagesHelp,
//         "title": "Help & Support",
//         "hasArrow": true,
//         "onTap": () {
//           Get.to(() => HelpSupportScreen());
//         },
//       },
//       {
//         "icon": Assets.imagesInfo,
//         "title": "Privacy Policy",
//         "hasArrow": true,
//         "onTap": () {
//           Get.to(() => PrivacyPolicyScreen());
//         },
//       },
//       {
//         "icon": Assets.imagesTerms,
//         "title": "Terms & Conditions",
//         "hasArrow": true,
//         "onTap": () {
//           Get.to(() => TermsAndConditionsScreen());
//         },
//       },
//       {
//         "icon": Assets.imagesLogout,
//         "title": "Logout",
//         "hasArrow": true,
//         "onTap": () {
//           LogoutBottomSheet(context);
//         },
//       },
//     ];
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF8F8F8),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 20.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Gap(50),

//             // Header
//             Row(
//               children: [
//                 Bounce(
//                   onTap: () => Get.back(),
//                   child: CommonImageView(
//                     imagePath: Assets.imagesBack,
//                     height: 50,
//                   ),
//                 ),
//                 const Gap(10),
//                 MyText(
//                   text: "Account Settings",
//                   size: 16,
//                   color: kBlack,
//                   weight: FontWeight.w600,
//                 ),
//               ],
//             ),

//             const Gap(30),

//             // Settings List
//             ...settingsItems.map((item) {
//               return _buildSettingItem(
//                 iconPath: item["icon"],
//                 title: item["title"],
//                 hasArrow: item["hasArrow"] ?? false,
//                 hasToggle: item["hasToggle"] ?? false,
//                 value: item["value"],
//                 onToggle: (value) {
//                   setState(() {
//                     notificationsEnabled = value;
//                   });
//                 },
//                 onTap: item["onTap"],
//               );
//             }).toList(),

//             const Gap(20),

//             // ABOUT Section Header
//             MyText(
//               text: "ABOUT",
//               size: 14,
//               letterSpacing: 1,
//               color: kSubText2,
//               weight: FontWeight.w500,
//             ),

//             const Gap(12),

//             // ABOUT Items
//             ...aboutItems.map((item) {
//               return _buildSettingItem(
//                 iconPath: item["icon"],
//                 title: item["title"],
//                 hasArrow: item["hasArrow"] ?? false,
//                 color: item["color"],
//                 onTap: item["onTap"],
//               );
//             }).toList(),

//             const Spacer(),
//           ],
//         ),
//       ),
//     );
//   }

//   // Reusable Setting Item Widget – Uses CommonImageView & Bounce
//   Widget _buildSettingItem({
//     required String iconPath,
//     required String title,
//     bool hasArrow = false,
//     bool hasToggle = false,
//     bool? value,
//     Color? color,
//     VoidCallback? onTap,
//     Function(bool)? onToggle,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: GestureDetector(
//         onTap: onTap,
//         child: Container(
//           padding: const EdgeInsets.all(16),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(16),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.05),
//                 blurRadius: 10,
//                 offset: const Offset(0, 2),
//               ),
//             ],
//           ),
//           child: Row(
//             children: [
//               // Icon
//               CommonImageView(imagePath: iconPath, height: 44),

//               const Gap(16),

//               // Title
//               Expanded(
//                 child: MyText(
//                   text: title,
//                   size: 16,
//                   weight: FontWeight.w500,
//                   color: color ?? kBlack,
//                 ),
//               ),

//               // Toggle or Arrow
//               if (hasToggle)
//                 Switch(
//                   value: value!,
//                   onChanged: onToggle,
//                   activeColor: kPrimaryColor2,
//                   activeTrackColor: kPrimaryColor2,
//                   thumbColor: WidgetStateProperty.all(kWhite),
//                 )
//               else if (hasArrow)
//                 const Icon(Icons.chevron_right, color: kBlack, size: 24),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// ignore_for_file: prefer_const_constructors
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:paramount_credit_pathway/constants/app_colors.dart';
import 'package:paramount_credit_pathway/generated/assets.dart';
import 'package:paramount_credit_pathway/views/screens/bottomsheets/bottom_sheets_2.dart';
import 'package:paramount_credit_pathway/views/screens/profile/change_password.dart';
import 'package:paramount_credit_pathway/views/screens/profile/help_center.dart';
import 'package:paramount_credit_pathway/views/screens/profile/privacy_policy.dart';
import 'package:paramount_credit_pathway/views/screens/profile/terms_condition.dart';
import 'package:paramount_credit_pathway/views/widget/common_image_view_widget.dart';
import 'package:paramount_credit_pathway/views/widget/my_text_widget.dart';

class AccountSettingsScreen extends StatefulWidget {
  const AccountSettingsScreen({super.key});

  @override
  State<AccountSettingsScreen> createState() => _AccountSettingsScreenState();
}

class _AccountSettingsScreenState extends State<AccountSettingsScreen> {
  bool notificationsEnabled = true;

  // List of settings items
  late final List<Map<String, dynamic>> settingsItems;

  late final List<Map<String, dynamic>> aboutItems;

  @override
  void initState() {
    super.initState();

    settingsItems = [
      {
        "icon": Assets.imagesPasswordKey,
        "title": "Change Password",
        "hasArrow": true,
        "onTap": () {
          Get.to(() => ChangePasswordScreen());
        },
      },
      {
        "icon": Assets.imagesNotificationBlack,
        "title": "Enable Notifications",
        "hasToggle": true,
        "value": notificationsEnabled, // Bind to state
        "onToggle": (bool value) {
          setState(() {
            notificationsEnabled = value;
          });
        },
      },
    ];

    aboutItems = [
      {
        "icon": Assets.imagesHelp,
        "title": "Help & Support",
        "hasArrow": true,
        "onTap": () {
          Get.to(() => HelpSupportScreen());
        },
      },
      {
        "icon": Assets.imagesInfo,
        "title": "Privacy Policy",
        "hasArrow": true,
        "onTap": () {
          Get.to(() => PrivacyPolicyScreen());
        },
      },
      {
        "icon": Assets.imagesTerms,
        "title": "Terms & Conditions",
        "hasArrow": true,
        "onTap": () {
          Get.to(() => TermsAndConditionsScreen());
        },
      },
      {
        "icon": Assets.imagesLogout,
        "title": "Logout",
        "hasArrow": true,
        "onTap": () {
          LogoutBottomSheet(context);
        },
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      body: Padding(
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
                  text: "Account Settings",
                  size: 16,
                  color: kBlack,
                  weight: FontWeight.w600,
                ),
              ],
            ),
            const Gap(30),
            // Settings List
            ...settingsItems.map((item) {
              return _buildSettingItem(
                iconPath: item["icon"],
                title: item["title"],
                hasArrow: item["hasArrow"] ?? false,
                hasToggle: item["hasToggle"] ?? false,
                value: item["hasToggle"] == true ? notificationsEnabled : null,
                onToggle: item["onToggle"] as Function(bool)?,
                onTap: item["onTap"],
              );
            }).toList(),
            const Gap(20),
            // ABOUT Section Header
            MyText(
              text: "ABOUT",
              size: 14,
              letterSpacing: 1,
              color: kSubText2,
              weight: FontWeight.w500,
            ),
            const Gap(12),
            // ABOUT Items
            ...aboutItems.map((item) {
              return _buildSettingItem(
                iconPath: item["icon"],
                title: item["title"],
                hasArrow: item["hasArrow"] ?? false,
                color: item["color"],
                onTap: item["onTap"],
              );
            }).toList(),
            const Spacer(),
          ],
        ),
      ),
    );
  }

  // Reusable Setting Item Widget – Uses CommonImageView & Bounce
  Widget _buildSettingItem({
    required String iconPath,
    required String title,
    bool hasArrow = false,
    bool hasToggle = false,
    bool? value,
    Color? color,
    VoidCallback? onTap,
    Function(bool)? onToggle,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: hasToggle ? null : onTap, // Disable tap if toggle is present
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
            children: [
              // Icon
              CommonImageView(imagePath: iconPath, height: 44),
              const Gap(16),
              // Title
              Expanded(
                child: MyText(
                  text: title,
                  size: 16,
                  weight: FontWeight.w500,
                  color: color ?? kBlack,
                ),
              ),
              // Toggle or Arrow
              if (hasToggle)
                Switch(
                  value: value ?? false,
                  onChanged: onToggle,

                  activeColor: kPrimaryColor2,
                  activeTrackColor: kPrimaryColor2,
                  thumbColor: WidgetStateProperty.all(kWhite),
                )
              else if (hasArrow)
                const Icon(Icons.chevron_right, color: kBlack, size: 24),
            ],
          ),
        ),
      ),
    );
  }
}
