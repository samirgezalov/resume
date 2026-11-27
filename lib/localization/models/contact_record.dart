part of '../localization.dart';

/// Record for contact information that doesn't need translation
typedef ContactRecord = ({
  String myName,
  String myPosition,
  String myLocation,
  String degree,
  String education,
  String maritalStatus,
  String selfEvaluationData,
  List<String> hobbiesData,
  List<String> honorsData,
  String preferredWorkFormat,
  Map<String, List<String>> skillsData,
  List<(String name, String? asset)> trainings,
});

typedef ExperienceRecord  = ({
String company,
String position,
String period,
String duration,
List<String> responsibilities,
List<String> skills,
String? iconAsset,
});

/// This is for data that doesn't require localization
extension ContactRecordExtension on ContactRecord {

  String get birthDate =>  '20.09.1985';
  String get phone=> '+994 70 272 13 13';
  String get email=> 'samirgozalov@outlook.com';
  String get github=> 'github.com/samirgezalov';
  String get linkedin=> 'linkedin.com/in/samirgezalov';
  String get telegram=> '@itiSamiRacle113';
  String get thisResume=> 'https://samirgezalov.github.io/flutterCV/';

}