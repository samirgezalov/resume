import 'package:flutter/material.dart';
import 'package:resume/localization/localization.dart';
import 'package:resume/localization/models/experience_record.dart';

class ExperienceWidget extends StatelessWidget {
  const ExperienceWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final experiences = Strings.experienceRecords;
    
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
      child: ExpansionTile(
        leading: SizedBox(
          width: 24,
          height: 24,
          child: Image.asset('assets/icons/workexperience.png'),
        ),
        title: Text(
          Strings.workExperience(),
          style: Theme.of(context).textTheme.titleLarge,
        ),
        childrenPadding: const EdgeInsets.all(8.0),
        children: experiences
            .map((experience) => _buildExperienceItem(context, experience))
            .toList(),
      ),
    );
  }

  Widget _buildExperienceItem(BuildContext context, ExperienceRecord experience) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset('assets/icons/business.png', width: 20, height: 20),
              SizedBox(width: 8),
              Text(
                experience.company,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
          SizedBox(height: 4),
          Row(
            children: [
              Image.asset('assets/icons/based.png', width: 20, height: 20),
              SizedBox(width: 8),
              Text(
                experience.position,
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
            ],
          ),
          SizedBox(height: 4),
          Row(
            children: [
              Image.asset('assets/icons/training.png', width: 20, height: 20),
              SizedBox(width: 8),
              Text(experience.period),
              if (experience.duration.isNotEmpty) ...[
                SizedBox(width: 16),
                Text('(${experience.duration})'),
              ],
            ],
          ),
          SizedBox(height: 8),
          if (experience.responsibilities.isNotEmpty) ...[
            Row(
              children: [
                Image.asset('assets/icons/responsibilities.png', width: 20, height: 20),
                SizedBox(width: 8),
                Text(
                  Strings.responsibilities(),
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 4),
            ...experience.responsibilities.map((responsibility) => Padding(
              padding: const EdgeInsets.only(left: 16.0, top: 2.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('• ', style: TextStyle(fontWeight: FontWeight.bold)),
                  Expanded(child: Text(responsibility)),
                ],
              ),
            )),
            SizedBox(height: 8),
          ],
          if (experience.skills.isNotEmpty) ...[
            Row(
              children: [
                Image.asset('assets/icons/skills.png', width: 20, height: 20),
                SizedBox(width: 8),
                Text(
                  Strings.skills(),
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 4),
            Wrap(
              spacing: 8.0,
              runSpacing: 4.0,
              children: experience.skills.map((skill) => Chip(
                label: Text(skill),
                backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
              )).toList(),
            ),
          ],
        ],
      ),
    );
  }
}
