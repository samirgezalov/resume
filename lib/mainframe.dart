import 'package:material_ui/material_ui.dart';
import 'package:resume/src/data/base/common.dart';
import 'package:resume/src/representation/widgets/single_line_info_widget.dart';

import 'assets/app_assets.dart';
import 'localization/localization.dart';

class Mainframe extends StatelessWidget with LanguagesMixin {
  Mainframe({super.key});

  @override
  Widget build(BuildContext context) {
    final contact = Strings.contactData.contacts;
    final profile = Strings.contactData.profile;
    final profileUntranslatable = Strings.contactData.contacts;

    return Column(
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.2,
          child: GestureDetector(
            onTap: () => _showAvatarDialog(context),
            child: Image.asset(AppAssets.photo_micro),
          ),
        ),
        _buildHeaderText(context, profile.myName),
        _buildHeaderText(context, profile.myPosition),
        const Divider(),
        SingleLineInfoWidget(
          image: Image.asset(AppAssets.cell),
          linkedText: contact.phone,
        ),
        SingleLineInfoWidget(
          image: Image.asset(AppAssets.email),
          linkedText: contact.email,
        ),
        SingleLineInfoWidget(
          image: Image.asset(AppAssets.linkedin),
          linkedText: contact.linkedin,
        ),
        SingleLineInfoWidget(
          image: Image.asset(AppAssets.github),
          linkedText: contact.github,
        ),
        SingleLineInfoWidget(
          image: Image.asset(AppAssets.telegram),
          linkedText: contact.telegram,
        ),
        SingleLineInfoWidget(
          image: Image.asset(AppAssets.backlink),
          linkedText: contact.thisResume,
        ),
        SingleLineInfoWidget(
          image: Image.asset(AppAssets.based),
          text: profile.myLocation,
        ),
        SingleLineInfoWidget(
          image: Image.asset(AppAssets.born),
          text: profile.birthDate,
        ),
        SingleLineInfoWidget(
          image: Image.asset(AppAssets.marrital),
          text: profile.maritalStatus,
        ),
        SingleLineInfoWidget(
          image: Image.asset(AppAssets.education),
          text: profile.degree,
        ),
        SingleLineInfoWidget(
          image: Image.asset(AppAssets.academy),
          text: profile.education,
        ),
        SingleLineInfoWidget(
          image: Image.asset(AppAssets.hobby),
          text: profile.hobbiesData.join(', '),
        ),
        SingleLineInfoWidget(
          image: Image.asset(AppAssets.personalAssessment),
          text: profile.selfEvaluationData,
        ),
        SingleLineInfoWidget(
          image: Image.asset(AppAssets.preferredWorkFormat),
          text: profile.preferredWorkFormat,
        ),
        SingleLineInfoWidget(
          image: Image.asset(AppAssets.status),
          text: Strings.statusData(),
        ),
        const Divider(),
      ],
    );
  }

  Widget _buildHeaderText(BuildContext context, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 8),
      child: Text(
        value,
        style: Theme.of(context).textTheme.titleLarge,
        textAlign: TextAlign.center,
      ),
    );
  }

  void _showAvatarDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          content: SingleChildScrollView(
            child: InteractiveViewer(
              child: Image.asset(AppAssets.photo_mini),
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Ok'),
              onPressed: () => Navigator.of(dialogContext).pop(),
            ),
          ],
        );
      },
    );
  }
}