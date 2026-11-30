part of '../localization.dart';
//
// /// Record for contact information that fits few lines
// typedef ContactRecord = ({
//   String myName,
//   String myPosition,
//   String myLocation,
//   String degree,
//   String education,
//   String maritalStatus,
//   String selfEvaluationData,
//   List<String> hobbiesData,
//   List<String> honorsData,
//   String preferredWorkFormat,
//   Map<String, List<String>> skillsData,
//   List<(String name, String? asset)> trainings,
// });
//
// typedef ExperienceRecord  = ({
// String company,
// String position,
// String period,
// String duration,
// List<String> responsibilities,
// List<String> skills,
// String? iconAsset,
// });
//
// /// This is for data that doesn't require localization
// extension ContactRecordExtension on ContactRecord {
//   String get birthDate => '20.09.1985';
//   LinkedText get phone => '+994 70 272 13 13'.asPhone;
//   LinkedText get email => 'samirgozalov@outlook.com'.asEmail;
//   LinkedText get github => 'github.com/samirgezalov'.asLink;
//   LinkedText get linkedin => 'linkedin.com/in/samirgezalov'.asLink;
//   LinkedText get telegram => '@itiSamiRacle113'.asTelegram;
//   LinkedText get thisResume =>
//       'https://samirgezalov.github.io/flutterCV/'.asLink;
// }
//
// enum LinkType{
//   link,
//   email,
//   phone,
//   telegram,
//   none;
// }
//
// typedef LinkedText = ({
//   String data,
//   LinkType type,
// });
//
// extension StringToLinkedText on String {
//   LinkedText get plain => (data: this, type: LinkType.none);
//   LinkedText get asLink => (data: this, type: LinkType.link);
//   LinkedText get asEmail => (data: this, type: LinkType.email);
//   LinkedText get asPhone => (data: this, type: LinkType.phone);
//   LinkedText get asTelegram => (data: this, type: LinkType.telegram);
// }