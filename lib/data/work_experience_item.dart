import 'package:material_ui/material_ui.dart';
import 'package:resume/theme/materialvscupertino.dart';

/// Builds a work-experience header block used by [DataProvider.dataPopulate].
/// All parameters are named for clarity.
class WorkExperienceItem extends StatelessWidget {
  const WorkExperienceItem({
    super.key,
    required this.dates,
    required this.position,
    required this.asset,
    required this.data,
  });

  final String dates;
  final String position;
  final String asset;
  final String data;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AdaptiveText(
            dates,
            textScaleFactor: MediaQuery.textScalerOf(context).scale(1.2),
          ),
          AdaptiveText(
            position,
            textScaleFactor: MediaQuery.textScalerOf(context).scale(1.2),
          ),
          AdaptiveText(
            asset,
            textScaleFactor: MediaQuery.textScalerOf(context).scale(1.0),
          ),
          AdaptiveText(
            data,
            textScaleFactor: MediaQuery.textScalerOf(context).scale(1.0),
          ),
        ],
      ),
    );
  }
}



