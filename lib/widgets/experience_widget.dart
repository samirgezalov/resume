// import 'package:material_ui/material_ui.dart';
// import 'package:resume/localization/localization.dart';
//
// import '../src/data/models/data_models.dart';
//
// class ExperienceWidget extends StatelessWidget {
//   const ExperienceWidget({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     final experiences = Strings.contactData.experience;
//
//     return Card(
//       margin: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
//       child: Column(
//         children: experiences
//             .map((experience) => _buildExperienceItem(context, experience))
//             .toList(),
//       ),
//     );
//   }
//
//   Widget _buildExperienceItem(
//       BuildContext context, ExperienceRecord experience) {
//     return Padding(
//       padding: const EdgeInsets.only(top: 16.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               experience.iconAsset?.isNotEmpty ?? false
//                   ? Image.asset(
//                       experience.iconAsset!,
//                       height: 20,
//                       width: 20,
//                     )
//                   : Icon(Icons.business, size: 20),
//               SizedBox(width: 8),
//               Text(
//                 experience.company,
//                 style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//               ),
//             ],
//           ),
//           SizedBox(height: 4),
//           Row(
//             children: [
//               Icon(Icons.work, size: 20),
//               SizedBox(width: 8),
//               Text(
//                 experience.position,
//                 style: TextStyle(fontStyle: FontStyle.italic),
//               ),
//             ],
//           ),
//           SizedBox(height: 4),
//           Row(
//             children: [
//               Icon(Icons.date_range, size: 20),
//               SizedBox(width: 8),
//               Text(experience.period),
//               if (experience.duration.isNotEmpty) ...[
//                 SizedBox(width: 16),
//                 Text('(${Strings.duration()}: ${experience.duration})'),
//               ],
//             ],
//           ),
//           SizedBox(height: 8),
//           if (experience.responsibilities.isNotEmpty) ...[
//             Text(
//               Strings.responsibilities(),
//               style: TextStyle(fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 4),
//             ...experience.responsibilities.map((responsibility) => Padding(
//                   padding: const EdgeInsets.only(left: 16.0, top: 2.0),
//                   child: Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text('• ', style: TextStyle(fontWeight: FontWeight.bold)),
//                       Expanded(child: Text(responsibility)),
//                     ],
//                   ),
//                 )),
//             SizedBox(height: 8),
//           ],
//           if (experience.skills.isNotEmpty) ...[
//             Text(
//               Strings.skills(),
//               style: TextStyle(fontWeight: FontWeight.bold),
//             ),
//             SizedBox(height: 4),
//             Wrap(
//               spacing: 8.0,
//               runSpacing: 4.0,
//               children: experience.skills
//                   .map((skill) => Chip(
//                         label: Text(skill),
//                         backgroundColor: Theme.of(context)
//                             .primaryColor
//                             .withValues(alpha: 0.1),
//                       ))
//                   .toList(),
//             ),
//           ],
//         ],
//       ),
//     );
//   }
// }
