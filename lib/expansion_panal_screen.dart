import 'package:material_ui/material_ui.dart';

class Item {
  String headerValue;
  String expandedValue;
  bool isExpanded;

  Item({
    required this.headerValue,
    required this.expandedValue,
    this.isExpanded = false,
  });
}

class ExpansionPanalScreen extends StatefulWidget {
  const ExpansionPanalScreen({super.key});

  @override
  State<ExpansionPanalScreen> createState() => _ExpansionPageState();
}

class _ExpansionPageState extends State<ExpansionPanalScreen> {
  List<Item> items = [
    Item(headerValue: 'Flutter', expandedValue: 'Flutter is a UI framework.'),
    Item(headerValue: 'Dart', expandedValue: 'Dart is a programming language.'),
    Item(
      headerValue: 'Widgets',
      expandedValue: 'Widgets are the building blocks of Flutter.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ExpansionPanel Example')),

      body: SingleChildScrollView(
        child: ExpansionPanelList(
          expansionCallback: (int index, bool isExpanded) {
            setState(() {
              for (var item in items) item.isExpanded = false;
              items[index].isExpanded = isExpanded;
            });
          },

          children: items.map<ExpansionPanel>((Item item) {
            return ExpansionPanel(
              headerBuilder: (BuildContext context, bool isExpanded) {
                return ListTile(title: Text(item.headerValue));
              },

              body: ListTile(title: Text(item.expandedValue)),

              isExpanded: item.isExpanded,
            );
          }).toList(),
        ),
      ),
    );
  }
}
