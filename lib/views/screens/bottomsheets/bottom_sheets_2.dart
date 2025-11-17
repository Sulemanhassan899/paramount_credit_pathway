// ignore_for_file: non_constant_identifier_names

import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:paramount_credit_pathway/constants/app_colors.dart';
import 'package:paramount_credit_pathway/generated/assets.dart';
import 'package:paramount_credit_pathway/views/screens/auth/login.dart';
import 'package:paramount_credit_pathway/views/screens/auth/reset_password.dart';
import 'package:paramount_credit_pathway/views/screens/chat_module/chat_messages.dart';
import 'package:paramount_credit_pathway/views/screens/dispute/dispute_center_2.dart';
import 'package:paramount_credit_pathway/views/screens/profile_creation/credit_plan_success.dart';
import 'package:paramount_credit_pathway/views/screens/profile_creation/upload_driving_liscenes.dart';
import 'package:paramount_credit_pathway/views/widget/common_image_view_widget.dart';
import 'package:paramount_credit_pathway/views/widget/custom_checkbox_widget.dart';
import 'package:paramount_credit_pathway/views/widget/custom_dropdown.dart';
import 'package:paramount_credit_pathway/views/widget/double_white_contianers.dart';
import 'package:paramount_credit_pathway/views/widget/my_button_new.dart';
import 'package:paramount_credit_pathway/views/widget/my_text_widget.dart';
import 'package:paramount_credit_pathway/views/widget/my_textfeild.dart';
import 'package:paramount_credit_pathway/views/widget/weekly%20caledner.dart';
import 'package:table_calendar/table_calendar.dart';

void showScheduleCallBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      return DoubleWhiteContainers(
        height: Get.height * 0.96,
        mainColor: kWhite3,
        topColor: kWhite,
        handleHeight: 14,

        borderRadius: BorderRadius.circular(24),

        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ---- Top Bar ----
              const MyText(
                text: "Schedule a Call",
                size: 24,
                paddingTop: 10,
                weight: FontWeight.w700,
                color: Colors.black,
              ),
              const SizedBox(height: 8),
              const MyText(
                text:
                    "Get expert guidance and track your\none-on-one sessions.",
                size: 14,
                textAlign: TextAlign.center,
                color: kSubText,
                weight: FontWeight.w400,
              ),
              const SizedBox(height: 24),

              // ---- Calendar + Time Slots ----
              _ScheduleCalendar(),

              const Gap(24),
              // Confirm Button
              MyButton(
                onTap: () {
                  Get.back();
                  ApointmentConfirmBottomSheet(context);
                },
                buttonText: "Confirm",
                backgroundColor: Colors.black,
                fontColor: Colors.white,
                height: 56,
                radius: 28,
                hasgrad: false,
                fontSize: 17,
              ),
              const Gap(20),

              const Gap(16),
            ],
          ),
        ),
      );
    },
  );
}

void ApointmentConfirmBottomSheet(BuildContext context) {
  Get.bottomSheet(
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    enableDrag: true,
    StatefulBuilder(
      builder: (context, setState) {
        return DoubleWhiteContainers(
          height: 700,
          mainColor: kWhite3,
          topColor: kWhite,
          handleHeight: 14,
          borderRadius: BorderRadius.circular(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CommonImageView(imagePath: Assets.imagesScuess4, height: 200),
              const Gap(42),
              const MyText(
                text: "Appointment Confirmed!",
                size: 24,
                weight: FontWeight.w700,
                color: Colors.black,
              ),
              const Gap(8),
              const MyText(
                text:
                    "Your appointment with our credit advisor has been\nconfirmed. You’ll receive a confirmation mail\nshortly.",
                size: 14,
                color: kSubText2,
                weight: FontWeight.w400,
              ),
              const Gap(20),

              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(54, 234, 234, 234),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MyText(
                          text: "Call Date",
                          size: 14,
                          color: kSubText2,
                          weight: FontWeight.w400,
                        ),
                        MyText(
                          text: "Oct 23 2025",
                          size: 14,
                          color: kBlack,
                          weight: FontWeight.w600,
                        ),
                      ],
                    ),
                    Gap(10),

                    Divider(color: const Color.fromARGB(255, 214, 213, 213)),
                    Gap(10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        MyText(
                          text: "Call Time",
                          size: 14,
                          color: kSubText2,
                          weight: FontWeight.w400,
                        ),
                        MyText(
                          text: "12:00 PM",
                          size: 14,
                          color: kBlack,
                          weight: FontWeight.w600,
                        ),
                      ],
                    ),
                    Gap(10),

                    Divider(color: const Color.fromARGB(255, 214, 213, 213)),
                    Gap(10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        MyText(
                          text: "Call Type",
                          size: 14,
                          color: kSubText2,
                          weight: FontWeight.w400,
                        ),
                        MyText(
                          text: "Phone Call",
                          size: 14,
                          color: kBlack,
                          weight: FontWeight.w600,
                        ),
                      ],
                    ),
                    Gap(10),

                    Gap(10),
                  ],
                ),
              ),
              Gap(20),
              MyButton(
                onTap: () {
                  Get.back();
                },
                buttonText: "Done",
                backgroundColor: Colors.black,
                fontColor: Colors.white,
                height: 56,
                radius: 28,
                hasgrad: false,
                fontSize: 17,
              ),
              const Gap(20),
            ],
          ),
        );
      },
    ),
  );
}

void UpgradeAdvisorBottomSheet(BuildContext context) {
  Get.bottomSheet(
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    enableDrag: true,
    StatefulBuilder(
      builder: (context, setState) {
        return DoubleWhiteContainers(
          height: 550,
          mainColor: kWhite3,
          topColor: kWhite,
          handleHeight: 14,
          borderRadius: BorderRadius.circular(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Gap(20),
              CommonImageView(imagePath: Assets.imagesSucess3, height: 200),
              const Gap(42),
              const MyText(
                textAlign: TextAlign.center,
                text: "Upgrade for\nCredit Advisor Access",
                size: 24,
                weight: FontWeight.w700,
                color: Colors.black,
              ),
              const Gap(10),
              const MyText(
                text:
                    "Get expert guidance and personalized support with \na Pro membership.",
                size: 14,
                textAlign: TextAlign.center,

                color: kSubText2,
                weight: FontWeight.w400,
              ),
              const Gap(20),

              MyButton(
                onTap: () {
                  Get.to(() => ChatMessagesScreen());
                },
                buttonText: "Upgrade Now",
                backgroundColor: Colors.black,
                fontColor: Colors.white,
                height: 56,
                radius: 28,
                hasgrad: false,
                fontSize: 17,
              ),
              const Gap(20),
            ],
          ),
        );
      },
    ),
  );
}

void LogoutBottomSheet(BuildContext context) {
  Get.bottomSheet(
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    enableDrag: true,
    StatefulBuilder(
      builder: (context, setState) {
        return DoubleWhiteContainers(
          height: 500,
          mainColor: kWhite3,
          topColor: kWhite,
          handleHeight: 14,
          borderRadius: BorderRadius.circular(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Gap(20),
              CommonImageView(
                imagePath: Assets.imagesLogoutBottomsheet,
                height: 150,
              ),
              const Gap(42),
              const MyText(
                textAlign: TextAlign.center,
                text: "Logout?",
                size: 24,
                weight: FontWeight.w700,
                color: Colors.black,
              ),
              const Gap(10),
              const MyText(
                text: "Are you sure want to logout from this app?",
                size: 16,
                textAlign: TextAlign.center,

                color: kSubText2,
                weight: FontWeight.w400,
              ),
              const Gap(40),

              MyButton(
                onTap: () {
                  Get.offAll(() => LoginScreen());
                },
                buttonText: "Yes, Logout",
                backgroundColor: Colors.black,
                fontColor: Colors.white,
                height: 56,
                radius: 28,
                hasgrad: false,
                fontSize: 17,
              ),
              const Gap(20),
            ],
          ),
        );
      },
    ),
  );
}

void cardInfoBottomSheet2(BuildContext context) {
  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _cardNameController = TextEditingController();

  final TextEditingController _expiryController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();

  final FocusNode _focusNodeCard = FocusNode();
  final FocusNode _focusNodeCardname = FocusNode();

  final FocusNode _focusNodeExpiry = FocusNode();
  final FocusNode _focusNodeCvv = FocusNode();

  Get.bottomSheet(
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    enableDrag: true,
    StatefulBuilder(
      builder: (context, setState) {
        return DoubleWhiteContainers(
          height: 600,
          mainColor: kWhite3,
          topColor: kWhite,
          handleHeight: 14,
          borderRadius: BorderRadius.circular(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(20),
              GestureDetector(
                onTap: () => Get.back(),
                child: const Row(
                  children: [
                    Icon(Icons.arrow_back, size: 24),
                    Gap(8),
                    MyText(
                      text: "Back",
                      size: 16,
                      weight: FontWeight.w600,
                      color: Colors.black,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const Gap(32),

              // Title & Subtitle
              const MyText(
                text: "Enter Card Information",
                size: 24,
                weight: FontWeight.w700,
                color: Colors.black,
              ),
              const Gap(8),
              const MyText(
                text: "Please enter your credit or debit card details",
                size: 14,
                color: kSubText2,
                weight: FontWeight.w400,
              ),
              const Gap(32),

              // Card Fields
              MyTextField(
                hint: "Card Number",
                hintColor: kBlack,
                controller: _cardNumberController,
                alwaysShowLabel: true,
                focusNode: _focusNodeCard,
                radius: 12,
                suffix: CommonImageView(
                  imagePath: Assets.imagesLogosMastercard,
                  height: 24,
                ),
              ),
              // --- Card Number Field ---
              MyTextField(
                hint: "Card Holder Name",
                hintColor: kBlack,
                controller: _cardNameController,
                alwaysShowLabel: true,
                focusNode: _focusNodeCardname,
                radius: 12,
                suffix: CommonImageView(
                  imagePath: Assets.imagesLogosMastercard,
                  height: 24,
                ),
              ),

              const Gap(20),

              // --- Expiry Date Field ---
              Row(
                children: [
                  Expanded(
                    child: MyTextField(
                      hint: "Expiry Date (MM/YY)",
                      hintColor: kBlack,
                      controller: _expiryController,
                      alwaysShowLabel: true,
                      focusNode: _focusNodeExpiry,
                      radius: 12,
                    ),
                  ),

                  const Gap(20),

                  // --- CVV Field ---
                  Expanded(
                    child: MyTextField(
                      hint: "CVV",

                      hintColor: kBlack,
                      controller: _cvvController,
                      alwaysShowLabel: true,
                      focusNode: _focusNodeCvv,
                      radius: 12,
                    ),
                  ),
                ],
              ),

              const Gap(20),

              MyButton(
                onTap: () {
                  Get.back();
                  Get.back();
                },
                buttonText: "Confirm",
                backgroundColor: Colors.black,
                fontColor: Colors.white,
                height: 56,
                radius: 28,
                hasgrad: false,
                fontSize: 17,
              ),
              const Gap(20),
            ],
          ),
        );
      },
    ),
  );
}

class _ScheduleCalendar extends StatefulWidget {
  @override
  State<_ScheduleCalendar> createState() => _ScheduleCalendarState();
}

class _ScheduleCalendarState extends State<_ScheduleCalendar> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  int selectedTimeIndex = -1;

  final List<String> timeSlots = [
    '08:00 PM',
    '08:00 PM',
    '08:00 PM',
    '08:00 PM',
    '08:00 PM',
    '08:00 PM',
    '08:00 PM',
    '08:00 PM',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Calendar Box with light gray background
        Container(
          decoration: BoxDecoration(
            color: kWhite,
            borderRadius: BorderRadius.circular(20),
          ),
          padding: EdgeInsets.all(16),
          child: TableCalendar(
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.utc(2030, 12, 31),
            focusedDay: _focusedDay,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },
            calendarBuilders: CalendarBuilders(
              headerTitleBuilder: (context, day) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CommonImageView(
                      imagePath: Assets.imagesCalendar,
                      height: 20,
                    ),
                    SizedBox(width: 8),
                    MyText(
                      text: DateFormat('EEE, MMM d, yyyy').format(day),

                      size: 16,
                      weight: FontWeight.w600,
                    ),
                  ],
                );
              },
            ),
            headerStyle: HeaderStyle(
              headerMargin: EdgeInsets.symmetric(horizontal: 0, vertical: 0),
              decoration: BoxDecoration(
                color: kBlack25,
                borderRadius: BorderRadius.circular(12),
              ),

              formatButtonVisible: false,
              titleCentered: true,
              titleTextStyle: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
              leftChevronIcon: Icon(
                Icons.chevron_left,
                color: Colors.black,
                size: 28,
              ),
              rightChevronIcon: Icon(
                Icons.chevron_right,
                color: Colors.black,
                size: 28,
              ),
              headerPadding: EdgeInsets.symmetric(vertical: 16),
            ),
            calendarStyle: CalendarStyle(
              todayDecoration: BoxDecoration(
                color: Colors.transparent,
                shape: BoxShape.circle,
              ),
              todayTextStyle: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.normal,
              ),
              selectedDecoration: BoxDecoration(
                color: kPrimaryColor2,
                shape: BoxShape.circle,
              ),
              selectedTextStyle: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              defaultTextStyle: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              weekendTextStyle: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              outsideTextStyle: TextStyle(
                color: Colors.grey.shade400,
                fontSize: 16,
              ),
              cellMargin: EdgeInsets.all(4),
            ),
            daysOfWeekStyle: DaysOfWeekStyle(
              weekdayStyle: TextStyle(
                color: Colors.grey.shade500,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              weekendStyle: TextStyle(
                color: Colors.grey.shade500,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
        const Gap(24),

        // Divider line

        // Time Slots Title
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: kWhite,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const MyText(
                text: "Available Time Slots",
                size: 18,
                weight: FontWeight.w600,
                color: Colors.black,
              ),
              const Gap(16),

              // Time Slots Grid - 4 columns
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 2.2,
                ),
                itemCount: timeSlots.length,
                itemBuilder: (context, index) {
                  final isSelected = selectedTimeIndex == index;
                  return Bounce(
                    onTap: () {
                      setState(() {
                        selectedTimeIndex = index;
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color:
                            isSelected
                                ? kPrimaryColor2
                                : const Color(0xFFF0F0F0),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: MyText(
                          text: timeSlots[index],
                          color: isSelected ? Colors.white : Colors.black,
                          size: 14,
                          weight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
