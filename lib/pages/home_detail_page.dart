import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/catalog.dart';
import 'package:flutter_application_1/widgets/themes.dart';
import 'package:velocity_x/velocity_x.dart';

class HomeDetailPage extends StatelessWidget {
  final Item catalog;

  const HomeDetailPage({super.key, required this.catalog})
      : assert(catalog != null);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent),
      backgroundColor: context.canvasColor,
      bottomNavigationBar: Container(
        color: context.cardColor,
        child: ButtonBar(
          alignment: MainAxisAlignment.spaceBetween,
          buttonPadding: Vx.mOnly(right: 30),
          children: [
            "₹${catalog.price}".text.bold.xl4.red800.make(),
            ElevatedButton(
                    onPressed: () {},
                    style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all(
                      context.theme.floatingActionButtonTheme.backgroundColor
                    )),
                    child: "Add to cart".text.color(Colors.white).make())
                .wh(150, 50)
          ],
        ).p32(),
      ),
      body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Hero(
                      tag: Key(catalog.id.toString()),
                      child: Image.network(catalog.image))
                  .h32(context),
              Expanded(
                  child: VxArc(
                height: 30.0,
                arcType: VxArcType.convey,
                edge: VxEdge.top,
                child: Container(
                  color: context.cardColor,
                  width: context.screenWidth,
                  child: Column(children: [
                    //name
                    catalog.name.text.xl4
                        .color(context.accentColor)
                        .bold
                        .make(),
                    //description
                    catalog.desc.text.textStyle(context.captionStyle).xl.make(),
                    10.heightBox,
                    "This smartphone is designed to deliver exceptional performance, stylish looks, and reliable functionality for everyday use. With its powerful processor, ample storage, and vibrant display, it ensures a smooth and enjoyable user experience whether you're browsing, gaming, or multitasking. The high-quality camera system lets you capture stunning photos and videos in any lighting condition. Its long-lasting battery keeps you going all day, while the sleek and lightweight design makes it comfortable to carry and use."
                        .text
                        .textStyle(context.captionStyle)
                        .make()
                        .p16()
                  ]).py64(),
                ),
              ))
            ],
          )),
    );
  }
}
