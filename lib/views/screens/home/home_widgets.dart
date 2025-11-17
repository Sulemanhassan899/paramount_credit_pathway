// ignore_for_file: prefer_const_constructors
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:paramount_credit_pathway/constants/app_colors.dart';
import 'package:paramount_credit_pathway/generated/assets.dart';
import 'package:paramount_credit_pathway/views/widget/common_image_view_widget.dart';
import 'package:paramount_credit_pathway/views/widget/my_text_widget.dart';

/// ---------------------------------------------------------------------------
///  All reusable widgets used on the HomeScreen are defined here
/// ---------------------------------------------------------------------------

// -------------------------------------------------
//  Score Card (Equifax / Experian / TransUnion)
// -------------------------------------------------

Widget buildScoreCard({
  required String bureau,
  required String change,
  required int current,
  required int start,
  required String date, // e.g. "Oct 2, 2025"
}) {
  // 850 is the maximum possible score for the progress ring
  final double progress = current / 850.0;

  // Colour logic that matches the image:
  // 0-599  → red
  // 600-699→ orange
  // 700+   → green
  final Color progressColor =
      current >= 700
          ? Colors.green
          : current >= 600
          ? Colors.orange
          : Colors.red;

  // +31  → green,  -XX → red
  final bool isPositive = change.startsWith('+');
  final Color changeColor = isPositive ? Colors.green : Colors.red;

  return Expanded(
    child: Bounce(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Bureau name + change badge
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(children: [CommonImageView(imagePath: bureau, height: 15)]),
                Text(
                  change,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: changeColor,
                  ),
                ),
              ],
            ),
            const Gap(8),

            // Circular progress + change text in the centre
            CommonImageView(imagePath: Assets.imagesGradeintHome),
            const Gap(8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              decoration: BoxDecoration(
                color: kPrimaryColor2.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Text(
                    '$start',
                    style: const TextStyle(
                      fontSize: 14,
                      color: kBlack,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Text(
                    'Starting score',
                    style: TextStyle(
                      fontSize: 10,
                      color: kSubText2,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

// -------------------------------------------------
//  Credit Report Status Box
// -------------------------------------------------
Widget buildStatusBox(String text, String text2) {
  return Expanded(
    child: Bounce(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: kPrimaryColor2.withOpacity(0.2),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyText(
              text: text,
              size: 18,
              paddingLeft: 10,
              paddingBottom: 5,
              weight: FontWeight.w600,
              color: Colors.black87,
              textAlign: TextAlign.start,
            ),
            MyText(
              text: text2,
              size: 12,
              paddingLeft: 10,
              weight: FontWeight.w600,
              color: kSubText2,
              textAlign: TextAlign.start,
            ),
          ],
        ),
      ),
    ),
  );
}

// -------------------------------------------------
//  Dispute Results Table
// -------------------------------------------------
// -------------------------------------------------
//  Dispute Results Table
// -------------------------------------------------
Widget buildDisputeTable() {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
      boxShadow: [
        BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
      ],
    ),
    child: Table(
      border: TableBorder.symmetric(
        inside: BorderSide(color: Colors.grey.shade200),
      ),
      children: [
        // Header
        TableRow(
          decoration: const BoxDecoration(
            color: Color.fromARGB(39, 228, 161, 44),
          ),
          children: [
            _tableCell("Status","2", isHeader: true),
            _tableCell("Equifax", "3",isHeader: true),
            _tableCell("Experian","5", isHeader: true),
            _tableCell("TransUnion","6", isHeader: true),
          ],
        ),
        // Rows
        _disputeRow("Deleted", Colors.green, "00", "00", "00"),
        _disputeRow("Repaired", Colors.green, "00", "00", "00"),
        _disputeRow("In Dispute", Colors.orange, "00", "00", "00"),
        _disputeRow("Verified", Colors.red, "00", "00", "00"),
      ],
    ),
  );
}

TableRow _disputeRow(
  String status,
  Color color,
  String e1,
  String e2,
  String e3,
) {
  return TableRow(
    children: [
      _tableCell(status, '', color: color),
      _tableCell(e1, ''),
      _tableCell(e2, ''),
      _tableCell(e3, ''),
    ],
  );
}

Widget _tableCell(
  String text,
  String no, {
  bool isHeader = false,
  Color? color,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          text,
          style: TextStyle(
            fontSize: 13,
            fontWeight: isHeader ? FontWeight.w600 : FontWeight.normal,
            color: isHeader ? kBlack : kBlack,
          ),
        ),
        if (color != null && no.isNotEmpty) ...[
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: MyText(text: no, color: color, size: 12),
          ),
        ],
      ],
    ),
  );
}

Widget buildDisputeResultsTable() {
  // Sample data — replace with your actual data
  final Map<String, Map<String, int>> results = {
    'Deleted': {'Equifax': 0, 'Experian': 0, 'TransUnion': 0},
    'Repaired': {'Equifax': 0, 'Experian': 0, 'TransUnion': 0},
    'In Dispute': {'Equifax': 0, 'Experian': 0, 'TransUnion': 0},
    'Verified': {'Equifax': 0, 'Experian': 0, 'TransUnion': 0},
  };

  final List<String> statuses = [
    'Deleted',
    'Repaired',
    'In Dispute',
    'Verified',
  ];

  return Container(
    margin: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.08),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 20, 20, 16),
          child: Text(
            'Dispute Results',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ),

        // Table
        Table(
          border: TableBorder.symmetric(
            inside: const BorderSide(color: kBorderColor3, width: 1),
          ),
          children: [
            // Header Row
            TableRow(
              decoration: const BoxDecoration(color: Color(0xFFF8F8F8)),
              children: [
                _headerCell('Status'),
                _headerCell('Equifax'),
                _headerCell('Experian'),
                _headerCell('TransUnion'),
              ],
            ),

            // Data Rows
            ...statuses.map((status) {
              final data = results[status]!;
              final int badgeCount = data.values.fold(0, (a, b) => a + b);

              return TableRow(
                children: [
                  _statusCell(status, badgeCount),
                  _valueCell(data['Equifax']!),
                  _valueCell(data['Experian']!),
                  _valueCell(data['TransUnion']!),
                ],
              );
            }),
          ],
        ),
      ],
    ),
  );
}

// Helper: Header cell
Widget _headerCell(String text) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
    child: Text(
      text,
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: Color(0xFF666666),
      ),
    ),
  );
}

// Helper: Status cell with badge
Widget _statusCell(String label, int count) {
  final bool isVerified = label == 'Verified';
  final Color badgeColor =
      isVerified
          ? const Color(0xFFFFEBEE) // light red
          : const Color(0xFFE8F5E9); // light green

  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
          decoration: BoxDecoration(
            color: badgeColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            '$count',
            style: const TextStyle(
              color: Colors.black87,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ),
      ],
    ),
  );
}

// Helper: Value cell (00 format)
Widget _valueCell(int value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
    child: Text(
      value.toString().padLeft(2, '0'),
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        color: Colors.black87,
      ),
    ),
  );
}

Widget buildScoresHistoryTable(BuildContext context) {
  final Color primaryColor = Theme.of(context).primaryColor;

  // Sample data — replace with your real scores history
  final List<Map<String, String>> scoreRows = [
    {
      'date': 'Oct 20, 2000',
      'equifax': '564',
      'experian': '564',
      'transunion': '564',
    },
    {
      'date': 'Oct 20, 2000',
      'equifax': '564',
      'experian': '564',
      'transunion': '564',
    },
    {
      'date': 'Oct 20, 2000',
      'equifax': '564',
      'experian': '564',
      'transunion': '564',
    },
  ];

  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.08),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
       
        Table(
          border: TableBorder.symmetric(
            inside: const BorderSide(color: kBorderColor3, width: 1),
          ),
          children: [
            // Header
            TableRow(
              decoration: const BoxDecoration(
                color: Color.fromARGB(56, 228, 161, 44),
              ),
              children: [
                _headerCellHistory('Date'),
                _headerCellHistory('Equifax'),
                _headerCellHistory('Experian'),
                _headerCellHistory('TransUnion'),
              ],
            ),

            // Data Rows
            ...scoreRows.map((row) {
              return TableRow(
                children: [
                  _dateCell(row['date']!),
                  _scoreCell(row['equifax']!),
                  _scoreCell(row['experian']!),
                  _scoreCell(row['transunion']!),
                ],
              );
            }),
          ],
        ),
      ],
    ),
  );
}

// Reusable: Header cell
Widget _headerCellHistory(String text) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
    child: MyText(
      text: text,
      textAlign: TextAlign.center,
      size: 13,
      weight: FontWeight.w400,
      color: kBlack,
    ),
  );
}

// Reusable: Date cell (left-aligned, bold)
Widget _dateCell(String date) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
    child: MyText(
      text: date,
      textAlign: TextAlign.center,
      size: 13,
      weight: FontWeight.w700,
      color: kBlack,
    ),
  );
}

// Reusable: Score cell (centered, medium weight)
Widget _scoreCell(String score) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
    child: Text(
      score,
      textAlign: TextAlign.center,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        color: Colors.black87,
      ),
    ),
  );
}
