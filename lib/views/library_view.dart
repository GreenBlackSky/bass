import 'package:flutter/material.dart';
import '../widgets/card_widget.dart';
import '../util/data_models.dart';
import '../util/data_storage.dart';

class ExpandableCard {
  ExpandableCard({required this.note, this.isExpanded = false})
    : expandedValue = BigCard(note),
      headerValue = SmallCard(note);

  NoteModel note;
  Widget headerValue;
  Widget expandedValue;
  bool isExpanded;
}

class LibraryView extends StatefulWidget {
  const LibraryView({super.key});

  @override
  State<LibraryView> createState() => _LibraryViewState();
}

class _LibraryViewState extends State<LibraryView> {
  final _data = allNotes.map((NoteModel n) => ExpandableCard(note: n)).toList();
  int? currentExpanded;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Bass helper")),
      body: SingleChildScrollView(
        child: ExpansionPanelList(
          expansionCallback: (int index, bool isExpanded) {
            setState(() {
              if (currentExpanded != null) {
                _data[currentExpanded!].isExpanded = false;
              }
              _data[index].isExpanded = isExpanded;
              currentExpanded = index;
            });
          },
          children: _data.map<ExpansionPanel>((ExpandableCard item) {
            return ExpansionPanel(
              canTapOnHeader: true,
              headerBuilder: (BuildContext context, bool isExpanded) {
                return item.headerValue;
              },
              body: item.expandedValue,
              isExpanded: item.isExpanded,
            );
          }).toList(),
        ),
      ),
    );
  }
}
