import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/catalog.dart';

class ItemWidget extends StatelessWidget {
  final Item item;

  const ItemWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      child: InkWell(
        onTap: () {
          print("${item.name}pressed");
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              onTap: () {
                print("${item.name} pressed");
              },
              leading: Image.network(
                item.image,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
              title: Text(
                item.name,
              ),
              subtitle: Text(item.desc),
              trailing: Text(
                item.price.toString(),
                textScaleFactor: 1.5,
                style: TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.deepPurple),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
