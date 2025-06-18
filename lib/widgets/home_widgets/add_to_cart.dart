import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/store.dart';
import 'package:flutter_application_1/models/cart.dart';
import 'package:flutter_application_1/models/catalog.dart';
import 'package:flutter_application_1/pages/home_detail_page.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:flutter_application_1/widgets/themes.dart';

class Addtocart extends StatelessWidget {
  final Item catalog;
  Addtocart({super.key, required this.catalog});

  @override
  Widget build(BuildContext context) {
    VxState.Listen(context, to: [AddMutation]);
    final CartModel _cart = (VxState.store as MyStore).cart;
    bool isaInCart = _cart.items.contains(catalog) ?? false;
    return ElevatedButton(
        onPressed: () {
          isaInCart = isaInCart.toggle();
          if (!isaInCart) {
            AddMutation(catalog);
            // setState(() {});
          }
        },
        style: ButtonStyle(
            backgroundColor: MaterialStateProperty.all(
                context.theme.floatingActionButtonTheme.backgroundColor),
            shape: MaterialStateProperty.all(
              StadiumBorder(),
            )),
        child: isaInCart
            ? Icon(Icons.done)
            : Icon(CupertinoIcons.cart_badge_plus));
  }
}
