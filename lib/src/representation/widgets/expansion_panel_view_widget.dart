import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:resume/data.dart';

class ExpansionPanelsViewWidget extends StatefulWidget {
  const ExpansionPanelsViewWidget({Key? key}) : super(key: key);

  @override
  _ExpansionPanelsViewWidgetState createState() => _ExpansionPanelsViewWidgetState();
}

class _ExpansionPanelsViewWidgetState extends State<ExpansionPanelsViewWidget> {


  ExpansionPanel myExpansionPanel(
      BuildContext context, InformationParagraph data) {
    return ExpansionPanel(
      canTapOnHeader: true,
      headerBuilder: (context, isOpen) {
        return rowIconAndData(context, data.image, data.information);
      },
      body: Align(
        alignment: Alignment.topLeft,
        child: Padding(
            padding: const EdgeInsets.all(8), child: data.data),
      ),
      isExpanded: data.isOpen,
    );
  }

  Widget rowIconAndData(BuildContext context, Widget image, Widget data) {
    var device = MediaQuery.of(context);
    return Card(
      child: Row(
        children: [
          SizedBox(
            width: device.size.width / 10,
            height: device.size.height / 20,
            child: image,
          ),
          SizedBox(width: device.size.width / 30),
          data,
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final itemRef = Provider.of<ExpandablePanelsProvider>(context);
    itemRef.initializeItems(context);
    return Container(
      child: Column(
        children: [
          ExpansionPanelList(
            children: getChildren(context, itemRef.items).toList(),
            expansionCallback: (item, onEvent) {
              itemRef.openItem(item);
            },
          ),
        ],
      ),
    );
  }

  List<ExpansionPanel> getChildren(
      BuildContext context, List<InformationParagraph> items) {
    final returnable = <ExpansionPanel>[];
    for (var i = 0; i < items.length; i++) {
      final e = items[i];
      if (e.isLeveled) {
        final ep = ExpansionPanelList(
          children:
              e.list?.map((lowerItem) => myExpansionPanel(context, lowerItem)).toList() ??
              [],
          expansionCallback: (item, onEvent) {
            Provider.of<ExpandablePanelsProvider>(context, listen: false)
                .openSubItem(i, item);
          },
        );
        returnable.add(ExpansionPanel(
          canTapOnHeader: true,
          headerBuilder: (context, isOpen) {
            return rowIconAndData(context, e.image, e.information);
          },
          body: ep,
          isExpanded: e.isOpen,
        ));
      } else {
        returnable.add(myExpansionPanel(context, e));
      }
    }
    return returnable;
  }
}