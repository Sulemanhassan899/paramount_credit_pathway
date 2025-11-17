// dispute_widget.dart
// ignore_for_file: prefer_const_constructors
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:paramount_credit_pathway/constants/app_colors.dart';
import 'package:paramount_credit_pathway/generated/assets.dart';
import 'package:paramount_credit_pathway/views/screens/bottomsheets/bottom_sheets.dart';
import 'package:paramount_credit_pathway/views/widget/common_image_view_widget.dart';
import 'package:paramount_credit_pathway/views/widget/custom_animated_row.dart';
import 'package:paramount_credit_pathway/views/widget/my_button_new.dart';
import 'package:paramount_credit_pathway/views/widget/my_text_widget.dart';

/// ──────────────────────────────────────────────────────────────────────
/// REUSABLE WIDGETS FOR DISPUTE CENTER
/// ──────────────────────────────────────────────────────────────────────

/// Four stat boxes
class DisputeStatsRow extends StatelessWidget {
  const DisputeStatsRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          spacing: 5,
          children: const [
            Expanded(
              child: DisputeStatBox(title: "Negative accounts", value: "01"),
            ),
            Expanded(
              child: DisputeStatBox(title: "Negative inquiries", value: "00"),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: DisputeStatBox(title: "Negative personal", value: "00"),
            ),
            Expanded(
              child: DisputeStatBox(
                title: "Negative public record",
                value: "00",
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class DisputeStatBox extends StatelessWidget {
  final String title;
  final String value;
  const DisputeStatBox({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyText(text: value, size: 24, weight: FontWeight.w600),
          const Gap(4),
          MyText(
            text: title,
            size: 12,
            color: kSubText,
            weight: FontWeight.w500,
          ),
        ],
      ),
    );
  }
}

/// "5 Chosen to Dispute this round" + buttons
class DisputeChosenSection extends StatelessWidget {
  const DisputeChosenSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            MyText(
              text: "5 Chosen ",
              size: 18,
              weight: FontWeight.w600,
              color: kredColor, // Using your orange
            ),
            MyText(
              text: " to Dispute this round",
              size: 18,
              weight: FontWeight.w600,
              color: kBlack, // Using your orange
            ),
          ],
        ),
        const Gap(4),
        MyText(
          text: "Confirm all items to dispute this round are added below.",
          size: 14,
          color: kSubText,
          weight: FontWeight.w500,
        ),
        const Gap(12),
        Row(
          children: [
            MyButton(
              width: 200,
              onTap: () {},
              radius: 16,
              fontWeight: FontWeight.w500,
              buttonText: "Remove all Reasons",
              backgroundColor: kWhite,
              fontColor: kPrimaryColor2,
            ),
            const Gap(12),
            MyButton(
              width: 140,
              onTap: () {},
              radius: 16,
              fontWeight: FontWeight.w500,
              buttonText: "Mass Update",
              backgroundColor: kPrimaryColor2,
              fontColor: kWhite,
            ),
          ],
        ),
      ],
    );
  }
}

/// One Jefferson Capital dispute item (EXACTLY like your screenshot)
class DisputeItemWidget extends StatefulWidget {
  const DisputeItemWidget({super.key});

  @override
  State<DisputeItemWidget> createState() => _DisputeItemWidgetState();
}

class _DisputeItemWidgetState extends State<DisputeItemWidget> {
  // String selectedRound = "This Round";

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Bureau Tabs
          const Row(
            children: [
              BureauTab(label: "Equifax"),
              BureauTab(label: "Experian", selected: true),
              BureauTab(label: "Transunion"),
            ],
          ),
          const Gap(12),

          // Creditor + Badge
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyText(
                      paddingTop: 6,
                      paddingBottom: 5,
                      text: "Jefferson Capital System",
                      size: 18,
                      weight: FontWeight.w600,
                      color: kBlack,
                    ),
                    MyText(
                      text: "Sprint: \$300",
                      size: 14,
                      color: kSubText2,
                      weight: FontWeight.w600,
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: kSecondaryGreenColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: MyText(
                  text: "In Dispute",
                  size: 13,
                  color: kSecondaryGreenColor,
                  weight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const Gap(16),
          const Divider(height: 1, color: kBorderColor),
          const Gap(16),

          // Date & Type
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyText(text: "Date", size: 12, color: kSubText),
                  const Gap(4),
                  MyText(
                    text: "Oct 23, 2025",
                    size: 16,
                    weight: FontWeight.w600,
                  ),
                ],
              ),
              Gap(60),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyText(text: "Type", size: 12, color: kSubText),
                  const Gap(4),
                  MyText(text: "Collection", size: 16, weight: FontWeight.w600),
                ],
              ),
            ],
          ),
          const Gap(16),
          const Divider(height: 1, color: kBorderColor),
          const Gap(16),

          // Dispute Label + Dropdown
          // MyText(
          //   text: "Dispute",
          //   size: 14,
          //   color: kSubText,
          //   weight: FontWeight.w600,
          // ),
          // const Gap(8),
          // CustomDropDown(
          //   hint: "This Round",
          //   items: const ["This Round", "Next Round", "Hold"],
          //   selectedValue: selectedRound,
          //   onChanged: (value) => setState(() => selectedRound = value),
          //   bgColor: kbackground,

          //   width: double.infinity,
          // ),
          MyButton(
            onTap: () {
              showDisputeReasonBottomSheet(context);
            },
            buttonText: "Dispute now",
            backgroundColor: kPrimaryColor2.withOpacity(0.2),
            fontColor: kPrimaryColor2,
            height: 56,
            outlineColor: kPrimaryColor2,
            radius: 12,
            hasgrad: false,
            fontSize: 17,
          ),
          const Gap(20),
        ],
      ),
    );
  }
}

/// Bureau Tab – Rounded, orange when selected
class BureauTab extends StatelessWidget {
  final String label;
  final bool selected;
  const BureauTab({super.key, required this.label, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? kPrimaryColor2 : kWhite,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: selected ? kPrimaryColor2 : kBorderColor),
      ),
      child: MyText(
        text: label,
        size: 13,
        color: selected ? kWhite : kBlack,
        weight: FontWeight.w600,
      ),
    );
  }
}

/// ──────────────────────────────────────────────────────────────────────
/// YOUR CUSTOM DROPDOWN (unchanged, just placed here)
/// ──────────────────────────────────────────────────────────────────────
class CustomDropDown extends StatelessWidget {
  const CustomDropDown({
    super.key,
    required this.hint,
    required this.items,
    required this.selectedValue,
    required this.onChanged,
    this.bgColor,
    this.marginBottom,
    this.width,
    this.labelText,
    this.prefixIcon,
  });

  final List<dynamic>? items;
  final String selectedValue;
  final ValueChanged<dynamic>? onChanged;
  final String hint;
  final String? labelText;
  final Color? bgColor;
  final double? marginBottom, width;
  final Widget? prefixIcon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: marginBottom ?? 16),
      child: Animate(
        effects: const [
          MoveEffect(
            duration: Duration(milliseconds: 500),
            begin: Offset(20, 0),
          ),
        ],
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (labelText != null)
              Animate(
                effects: const [
                  MoveEffect(
                    duration: Duration(milliseconds: 500),
                    begin: Offset(20, 0),
                  ),
                ],
                child: MyText(
                  paddingBottom: 10,
                  text: labelText!,
                  size: 16,
                  color: kBlack,
                  textAlign: TextAlign.start,
                  weight: FontWeight.w600,
                ),
              ),
            Animate(
              effects: const [
                MoveEffect(
                  duration: Duration(milliseconds: 500),
                  begin: Offset(20, 0),
                ),
              ],
              child: DropdownButtonHideUnderline(
                child: DropdownButton2(
                  items:
                      items!
                          .map(
                            (item) => DropdownMenuItem<dynamic>(
                              value: item,
                              child: MyText(
                                text: item,
                                size: 12,
                                color: kBlack,
                                weight: FontWeight.w600,
                              ),
                            ),
                          )
                          .toList(),
                  value: selectedValue == hint ? null : selectedValue,
                  hint: MyText(
                    text: hint,
                    size: 12,
                    color: kSubText2,
                    textAlign: TextAlign.start,
                    weight: FontWeight.w500,
                  ),
                  onChanged: onChanged,
                  iconStyleData: const IconStyleData(icon: SizedBox()),
                  isDense: true,
                  isExpanded: true,
                  customButton: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    height: 58,
                    width: width,
                    decoration: BoxDecoration(
                      color: bgColor ?? kWhite,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: kBorderColor),
                    ),
                    child: AnimatedRow(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            if (prefixIcon != null) ...[
                              prefixIcon!,
                              const SizedBox(width: 8),
                            ],
                            MyText(
                              paddingLeft: 8,
                              text:
                                  selectedValue == hint ? hint : selectedValue,
                              size: 16,
                              color: kBlack,
                              weight: FontWeight.w400,
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            CommonImageView(
                              imagePath: Assets.imagesArrowDown,
                              height: 24,
                            ),
                            const Gap(16),
                          ],
                        ),
                      ],
                    ),
                  ),
                  menuItemStyleData: const MenuItemStyleData(height: 35),
                  dropdownStyleData: DropdownStyleData(
                    elevation: 6,
                    maxHeight: 300,
                    offset: const Offset(0, -5),
                    decoration: BoxDecoration(
                      border: Border.all(color: kBorderColor),
                      borderRadius: BorderRadius.circular(10),
                      color: kWhite,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
