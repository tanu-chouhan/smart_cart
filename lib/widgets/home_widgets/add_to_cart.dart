import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/store.dart';
import 'package:flutter_application_1/models/cart.dart';
import 'package:flutter_application_1/models/catalog.dart';
import 'package:velocity_x/velocity_x.dart';


class Addtocart extends StatelessWidget {
  final Item catalog;
  Addtocart({super.key, required this.catalog});

  @override
  Widget build(BuildContext context) {
    return VxBuilder(
      mutations: {AddMutation,RemoveMutation},
      builder: (context, _, __) {
        final CartModel _cart = (VxState.store as MyStore).cart;
        bool isInCart = _cart.items.any((element) => element.id == catalog.id);

        return ElevatedButton(
          onPressed: () {
            if (!isInCart) {
              AddMutation(catalog);
            }
          },
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(
              context.theme.floatingActionButtonTheme.backgroundColor,
            ),
            shape: WidgetStateProperty.all(
              StadiumBorder(),
            ),
            padding: WidgetStateProperty.all(
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
          ),
          child: FittedBox(
  child: Text(
    isInCart ? "Added to Cart" : "Add to Cart",
    style: const TextStyle(
      color: Colors.white,
      fontSize: 14,
      fontWeight: FontWeight.bold,
    ),
  ),
),

        );
      },
    );
  }
}
