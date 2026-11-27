// import 'dart:typed_data';
// import 'package:flutter/services.dart';
// import 'package:pdf/pdf.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:resume/localization/localization.dart';
// import 'package:resume/assets/app_assets.dart';
//
// class PdfGenerator {
//   Future<Uint8List> generatePdf() async {
//     final pdf = pw.Document();
//     final experiences = Strings.experienceRecords;
//
//     final fontData = await rootBundle.load(AppAssets.robotoRegular);
//     final ttf = pw.Font.ttf(fontData);
//     final fontBoldData = await rootBundle.load(AppAssets.robotoBold);
//     final ttfBold = pw.Font.ttf(fontBoldData);
//
//     pdf.addPage(
//       pw.MultiPage(
//         pageFormat: PdfPageFormat.a4,
//         theme: pw.ThemeData.withFont(
//           base: ttf,
//           bold: ttfBold,
//         ),
//         build: (pw.Context context) {
//           return [
//             _buildHeader(ttf, ttfBold),
//             pw.Divider(),
//             _buildExperienceSection(experiences, ttf, ttfBold),
//           ];
//         },
//       ),
//     );
//
//     return pdf.save();
//   }
//
//   pw.Widget _buildHeader(pw.Font font, pw.Font boldFont) {
//     return pw.Column(
//       crossAxisAlignment: pw.CrossAxisAlignment.start,
//       children: [
//         pw.Text(Strings.myName(),
//             style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold, font: boldFont)),
//         pw.Text(Strings.myPosition(), style: pw.TextStyle(fontSize: 18, font: boldFont)),
//         pw.SizedBox(height: 10),
//         pw.Row(
//           mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//           children: [
//             pw.Text('${Strings.phone()}: ${contactData.phone}', style: pw.TextStyle(font: font)),
//             pw.Text('${Strings.email()}: ${contactData.email}', style: pw.TextStyle(font: font)),
//           ],
//         ),
//         pw.SizedBox(height: 5),
//         pw.Row(
//           mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//           children: [
//             pw.Text('${Strings.location()}: ${Strings.myLocation()}', style: pw.TextStyle(font: font)),
//             pw.Text('${Strings.github()}: ${contactData.github}', style: pw.TextStyle(font: font)),
//           ],
//         ),
//         pw.SizedBox(height: 5),
//         pw.Row(
//           mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//           children: [
//             pw.Text('${Strings.linkedin()}: ${contactData.linkedin}', style: pw.TextStyle(font: font)),
//           ],
//         ),
//       ],
//     );
//   }
//
//   pw.Widget _buildExperienceSection(List experiences, pw.Font font, pw.Font boldFont) {
//     return pw.Container(
//       margin: const pw.EdgeInsets.only(top: 20),
//       child: pw.Column(
//         crossAxisAlignment: pw.CrossAxisAlignment.start,
//         children: [
//           pw.Header(level: 1, text: Strings.workExperience()),
//           pw.SizedBox(height: 10),
//           ...experiences.map((experience) => _buildExperienceItem(experience, font, boldFont)).toList(),
//         ],
//       ),
//     );
//   }
//
//   pw.Widget _buildExperienceItem(dynamic experience, pw.Font font, pw.Font boldFont) {
//     return pw.Container(
//       margin: const pw.EdgeInsets.only(top: 10),
//       child: pw.Column(
//         crossAxisAlignment: pw.CrossAxisAlignment.start,
//         children: [
//           pw.Row(
//             mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
//             children: [
//               pw.Text(experience.company,
//                   style: pw.TextStyle(fontWeight: pw.FontWeight.bold, font: boldFont)),
//               pw.Text(experience.period, style: pw.TextStyle(font: font)),
//             ],
//           ),
//           pw.SizedBox(height: 5),
//           pw.Text(experience.position,
//               style: pw.TextStyle(fontStyle: pw.FontStyle.italic, font: font)),
//           pw.SizedBox(height: 5),
//           if (experience.duration.isNotEmpty)
//             pw.Text('${Strings.duration()}: ${experience.duration}', style: pw.TextStyle(font: font)),
//           pw.SizedBox(height: 10),
//           pw.Text(Strings.responsibilities(),
//               style: pw.TextStyle(fontWeight: pw.FontWeight.bold, font: boldFont)),
//           pw.SizedBox(height: 5),
//           ...experience.responsibilities.map((responsibility) =>
//             pw.Container(
//               margin: const pw.EdgeInsets.only(left: 10, top: 2),
//               child: pw.Text('• $responsibility', style: pw.TextStyle(font: font)),
//             )
//           ).toList(),
//           pw.SizedBox(height: 10),
//           pw.Text(Strings.skills(),
//               style: pw.TextStyle(fontWeight: pw.FontWeight.bold, font: boldFont)),
//           pw.SizedBox(height: 5),
//           pw.Wrap(
//             spacing: 5,
//             runSpacing:5,
//             children: experience.skills.map((skill) =>
//               pw.Container(
//                 padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                 decoration: pw.BoxDecoration(
//                   border: pw.Border.all(color: PdfColors.grey300),
//                   borderRadius: pw.BorderRadius.circular(4),
//                 ),
//                 child: pw.Text(skill, style: pw.TextStyle(font: font, fontSize: 10)),
//               )
//             ).toList(),
//           ),
//         ],
//       ),
//     );
//   }
// }
