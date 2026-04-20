import 'package:flutter/material.dart';
import 'package:shopping_list/screens/item.dart';
import 'package:shopping_list/screens/item_screen.dart';

List<Item> SampleItems = [
  Item("Apple", 1500, 18, Category.food),
  Item("orange", 500, 8, Category.accessories),
  Item("Banana", 200, 5, Category.books),
  Item("Mango", 400, 15, Category.other),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ၶူဝ်းၶွင်ဢၼ်သိုဝ်ႉဝႆႉ"),
        actions: [
          IconButton(
            onPressed: () async {
              final returnedValue = await Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (ctx) => ItemScreen()));
              if (returnedValue != null) {
                setState(() {
                  SampleItems.add(returnedValue);
                });
              }
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 500,
          mainAxisExtent: 100,
        ),
        itemCount: SampleItems.length,
        itemBuilder: (ctx, index) {
          final item = SampleItems[index];
          return Dismissible(
            key: ValueKey(item),
            onDismissed: (direction) {
              setState(() {
                SampleItems.remove(item);
              });
            },
            child: Card(
              color: item.category.color.withAlpha(50),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 10,
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: item.category.color,
                    child: Text(index.toString()),
                  ),
                  trailing: Text("${item.price}, ၵျၢပ်ႈ"),
                  title: Text(item.name),
                  subtitle: Text("ၵိုတ်းဝႆႉထႅင်ႈ ${item.quantity} လုၵ်ႈ"),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
