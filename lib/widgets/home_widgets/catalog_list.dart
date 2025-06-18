
import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/catalog.dart';
import 'package:flutter_application_1/pages/home_detail_page.dart';
import 'package:velocity_x/velocity_x.dart';
import 'package:flutter_application_1/widgets/themes.dart';

import 'catalog_image.dart';
class CatalogList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: CatalogModel.items.length,
      itemBuilder: (context, index) {
        final catalog = CatalogModel.getByPosition(index);
        return InkWell(
          onTap: () => Navigator.push(
            context, 
            MaterialPageRoute(
            builder:(context)=>HomeDetailPage(
              catalog: catalog)
              )
              ),
          child: CatalogItem(
            catalog: catalog,
          ),
        );
      },
    );
  }
}
class CatalogItem extends StatelessWidget {
  final Item catalog;
  const CatalogItem({Key? key, required this.catalog})
      : assert(catalog != null),
        super(key: key);

  @override
  Widget build(BuildContext context) {
    return VxBox(
        child: Row(
      children: [
        Hero(
          tag: Key(catalog.id.toString()),
          child: CatalogImage(
            image: catalog.image)),
        Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
              //name
              catalog.name.text.lg.color(context.accentColor).bold.make(),

              //description
              catalog.desc.text.textStyle(context.captionStyle).make(),
              //button

              ButtonBar(
                alignment: MainAxisAlignment.spaceBetween,
                // buttonPadding: Vx.mOnly(right: 30),
                children: [
                  catalog.price.text.bold.xl.make(),
                  ElevatedButton(
                      onPressed: () {},
                      style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all(
                        context.theme.floatingActionButtonTheme.backgroundColor
                      )
                      ),
                      child: "Add to cart".text.color(Colors.white).make()
                      ).w(120)
                ],
              )
            ]
            )
            )
      ],
    )
    ).color(context.cardColor).rounded.square(150).make().p16();
  }
}
            