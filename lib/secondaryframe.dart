import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resume/data.dart';

class SecondaryFrame extends StatefulWidget {
  SecondaryFrame({Key? key}) : super(key: key);

  @override
  _SecondaryFrameState createState() => _SecondaryFrameState();
}

class _SecondaryFrameState extends State<SecondaryFrame> {
  @override
  void initState() {
    super.initState();
  }

  ExpansionPanel myExpansionPanel(BuildContext context, InformationParagraph data) {
    return ExpansionPanel(
      canTapOnHeader: true,
      headerBuilder: (context, isOpen) {
        return rowIconAndData(context, data.image, data.information);
      },
      body: Align(
          alignment: Alignment.topLeft,
          child: Padding(padding: EdgeInsets.all(8), child: data.data)),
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
        SizedBox(
          width: device.size.width / 30,
        ),
        data
      ],
    ));
  }

  @override
  Widget build(BuildContext context) {
    var itemRef = Provider.of<DataProvider>(context);
    itemRef.initializeItems();
    return Container(
        child: Column(
          children: [
            ExpansionPanelList(
              children: getChildren(context, itemRef.items).toList(),
              expansionCallback: (item, onEvent) {
                // setState(() {
                // Provider.of<DataProvider>(context, listen: false)
                //         .items[item]
                //         .isOpen =
                //     !Provider.of<DataProvider>(context, listen: false)
                //         .items[item]
                //         .isOpen;
                // var list =
                //     Provider.of<DataProvider>(context, listen: false).items;
                // list[item].isOpen = !list[item].isOpen;
                // Provider.of<DataProvider>(context, listen: false).items = list;

                itemRef.openItem(item);

                print("expansionCallback1");

                // });
              },
            ),
          ],
        ),
      );
  }

  List<ExpansionPanel> getChildren(
      BuildContext context, List<InformationParagraph> items) {
    List<ExpansionPanel> returnable = [];
    for (int i = 0; i < items.length; i++) {
      var e = items[i];
      if (e.isLeveled) {
        ExpansionPanelList ep = ExpansionPanelList(
          children: e.list?.map((lowerItem) => myExpansionPanel(context, lowerItem)).toList() ?? [],
          expansionCallback: (item, onEvent) {
            // setState(() {
            // e.list[item].isOpen = !e.list[item].isOpen;
            Provider.of<DataProvider>(context, listen: false)
                .openSubItem(i, item);
            // });
          },
        );
        returnable.add(ExpansionPanel(
            canTapOnHeader: true,
            headerBuilder: (context, isOpen) {
              return rowIconAndData(context, e.image, e.information);
            },
            body: ep,
            isExpanded: e.isOpen));
      } else {
        returnable.add(myExpansionPanel(context, e));
      }
    }
    ;
    return returnable;
  }

  List<ExpansionPanel> getChildren1(
      BuildContext context, List<InformationParagraph> items) {
    return items.map((e) {
      if (e.isLeveled) {
        ExpansionPanelList ep = ExpansionPanelList(
          children: e.list?.map((lowerItem) => myExpansionPanel(context, lowerItem)).toList() ?? [],
          expansionCallback: (item, onEvent) {
            // setState(() {
            e.list?[item].isOpen = !(e.list?[item].isOpen ?? false);
            // });
          },
        );
        return ExpansionPanel(
            canTapOnHeader: true,
            headerBuilder: (context, isOpen) {
              return rowIconAndData(context, e.image, e.information);
            },
            body: ep,
            isExpanded: e.isOpen);
      } else {
        return myExpansionPanel(context, e);
      }
    }).toList();
  }
}
