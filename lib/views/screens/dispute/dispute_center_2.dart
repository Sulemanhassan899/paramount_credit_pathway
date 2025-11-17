// ignore_for_file: prefer_const_constructors
import 'package:bounce/bounce.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:paramount_credit_pathway/constants/app_colors.dart';
import 'package:paramount_credit_pathway/generated/assets.dart';
import 'package:paramount_credit_pathway/views/screens/bottomsheets/bottom_sheets.dart';
import 'package:paramount_credit_pathway/views/widget/common_image_view_widget.dart';
import 'package:paramount_credit_pathway/views/widget/custom_animated_column.dart';
import 'package:paramount_credit_pathway/views/widget/custom_animated_row.dart';
import 'package:paramount_credit_pathway/views/widget/custom_dropdown.dart';
import 'package:paramount_credit_pathway/views/widget/drawer.dart';
import 'package:paramount_credit_pathway/views/widget/my_text_widget.dart';
import 'package:paramount_credit_pathway/views/widget/my_textfeild.dart';

class DisputeCenter2 extends StatefulWidget {
  const DisputeCenter2({super.key});

  @override
  State<DisputeCenter2> createState() => _DisputeCenter2State();
}

class _DisputeCenter2State extends State<DisputeCenter2> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: const CustomDrawer(),
      backgroundColor: kbackground,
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
                text: "Disputes Center",
                size: 18,
                color: kBlack,
                weight: FontWeight.w600,
              ),
            ],
          ),

          const Gap(20),

          // Search field

          // Section title
          Align(
            alignment: Alignment.centerLeft,
            child: MyText(
              text: "Disputes Results",
              size: 20,
              weight: FontWeight.w600,
              color: kBlack,
            ),
          ),

          const Gap(8),

          // Subtitle
          Align(
            alignment: Alignment.centerLeft,
            child: MyText(
              text:
                  "Enter dispute results for all your active disputes & Mass update results.",
              size: 16,
              color: kSubText,
              weight: FontWeight.w400,
            ),
          ),

          const Gap(20),

          DisputeItemWidget(),
          Gap(15),
          DisputeItemWidget(),
          Gap(15),
          DisputeItemWidget(),
          Gap(15),
          DisputeItemWidget(),
        ],
      ),
    );
  }
}

class DisputeItemWidget extends StatefulWidget {
  final String creditor;
  final String accountNumber;
  final bool isActive;

  const DisputeItemWidget({
    super.key,
    this.creditor = "Capital One",
    this.accountNumber = "576667567 45756 657",
    this.isActive = true,
  });

  @override
  State<DisputeItemWidget> createState() => _DisputeItemWidgetState();
}

class _DisputeItemWidgetState extends State<DisputeItemWidget> {
  final List<String> _options = [
    "Select",
    "Inaccurate Information",
    "Outdated Information",
    "Fraudulent Account",
    "Duplicate Entry",
    "Not Mine",
  ];

  String _equifax = "Select";
  String _experian = "Select";
  String _transunion = "Select";
  String _instructions = "Select";

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Creditor + Active badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyText(
                    text: widget.creditor,
                    size: 16,
                    weight: FontWeight.w600,
                    color: kBlack,
                  ),
                  const Gap(4),
                  MyText(
                    text: "Acc no: ${widget.accountNumber}",
                    size: 14,
                    color: kBlack,
                    weight: FontWeight.w500,
                  ),
                ],
              ),
              if (widget.isActive)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: MyText(
                    text: "Active",
                    size: 12,
                    color: const Color(0xFF2E7D32),
                    weight: FontWeight.w500,
                  ),
                ),
            ],
          ),
          const Gap(10),
          Divider(color: const Color.fromARGB(255, 212, 212, 212)),
          const Gap(10),
          _buildDropdownRow(
            "Equifax",
            _equifax,
            (v) => setState(() => _equifax = v!),
          ),
          const Gap(12),
          _buildDropdownRow(
            "Experian",
            _experian,
            (v) => setState(() => _experian = v!),
          ),
          const Gap(12),
          _buildDropdownRow(
            "Transunion",
            _transunion,
            (v) => setState(() => _transunion = v!),
          ),
          const Gap(12),
          _buildDropdownRow(
            "Instructions",
            _instructions,
            (v) => setState(() => _instructions = v!),
          ),
        ],
      ),
    );
  }

  // Helper – label + dropdown in ONE row
  Widget _buildDropdownRow(
    String label,
    String value,
    ValueChanged<dynamic>? onChanged,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        MyText(text: label, size: 14, weight: FontWeight.w600, color: kBlack),
        Gap(18),
        Expanded(
          child: CustomDropDown2(
            hint: "Select",
            selectedValue: value,
            items: _options,
            onChanged: onChanged,
            bgColor: const Color(0xFFF5F5F5),
          ),
        ),
      ],
    );
  }
}
