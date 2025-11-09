import 'package:e_commerce_app/consts/colors.dart';
import 'package:e_commerce_app/consts/consts.dart';
import 'package:e_commerce_app/consts/lists.dart';
import 'package:e_commerce_app/widgets/our_button.dart';
import 'package:flutter/material.dart';

class ItemDetails extends StatelessWidget {
  final String? title;
  const ItemDetails({super.key, this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightGrey,
      appBar: AppBar(
        title: title!.text.color(darkFontGrey).make(),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.share)),
          IconButton(onPressed: () {}, icon: Icon(Icons.favorite_outline)),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(8),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    VxSwiper.builder(
                      aspectRatio: 16 / 9,
                      autoPlay: true,
                      height: 350,
                      itemCount: 3,
                      itemBuilder: (context, index) {
                        return Image.asset(
                          imgFc5,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        );
                      },
                    ),

                    10.heightBox,

                    title!.text
                        .size(16)
                        .color(darkFontGrey)
                        .fontFamily(bold)
                        .make(),

                    10.heightBox,
                    VxRating(
                      onRatingUpdate: (value) {},
                      normalColor: textfieldGrey,
                      selectionColor: golden,
                      count: 5,
                      size: 25,
                      stepInt: true,
                    ),

                    10.heightBox,

                    "\$3000".text
                        .color(redColor)
                        .fontFamily(bold)
                        .size(18)
                        .make(),

                    10.heightBox,
                    Row(
                          children: [
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  "Seller".text
                                      .color(redColor)
                                      .fontFamily(bold)
                                      .make(),
                                  5.heightBox,
                                  "In House Brands".text
                                      .fontFamily(semibold)
                                      .color(darkFontGrey)
                                      .size(16)
                                      .make(),
                                ],
                              ),
                            ),
                            const CircleAvatar(
                              backgroundColor: Colors.white,
                              child: Icon(
                                Icons.message_rounded,
                                color: darkFontGrey,
                              ),
                            ),
                          ],
                        ).box.roundedSM
                        .height(70)
                        .color(textfieldGrey)
                        .padding(EdgeInsets.symmetric(horizontal: 16))
                        .make(),
                    20.heightBox,

                    Column(
                      children: [
                        Row(
                          children: [
                            SizedBox(
                              width: 100,
                              child: "Color: ".text.color(darkFontGrey).make(),
                            ),
                            Row(
                              children: List.generate(
                                3,
                                (index) => VxBox()
                                    .size(40, 40)
                                    .roundedFull
                                    .color(Vx.randomPrimaryColor)
                                    .margin(EdgeInsets.symmetric(horizontal: 4))
                                    .make(),
                              ),
                            ),
                          ],
                        ).box.padding(EdgeInsets.all(8)).make(),
                      ],
                    ).box.white.roundedSM.shadowSm.make(),

                    Row(
                      children: [
                        SizedBox(
                          width: 100,
                          child: "Quantity: ".text.color(darkFontGrey).make(),
                        ),
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.remove),
                            ),
                            "0".text
                                .size(16)
                                .color(darkFontGrey)
                                .fontFamily(bold)
                                .make(),
                            IconButton(onPressed: () {}, icon: Icon(Icons.add)),
                            10.widthBox,
                            "(0 available)".text.color(darkFontGrey).make(),
                          ],
                        ),
                      ],
                    ).box.padding(EdgeInsets.all(8)).make(),

                    Row(
                          children: [
                            SizedBox(
                              width: 100,
                              child: "Total: ".text.color(darkFontGrey).make(),
                            ),
                            10.heightBox,
                            "\$0.00".text
                                .color(redColor)
                                .size(18)
                                .fontFamily(bold)
                                .make(),
                          ],
                        ).box
                        .color(lightGolden)
                        .rounded
                        .padding(EdgeInsets.all(14))
                        .make(),

                    15.heightBox,
                    "   Description".text
                        .color(darkFontGrey)
                        .fontFamily(bold)
                        .make(),

                    10.heightBox,
                    "   This is a Dummy item and also a dummy description here..."
                        .text
                        .color(Colors.black)
                        .make(),

                    10.heightBox,
                    ListView(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      children: List.generate(
                        itemDetailsButtonList.length,
                        (index) => ListTile(
                          title: "${itemDetailsButtonList[index]}".text
                              .fontFamily(semibold)
                              .color(darkFontGrey)
                              .make(),
                          trailing: Icon(Icons.forward),
                        ),
                      ),
                    ),

                    10.heightBox,
                    productsyoumaylike.text
                        .color(darkFontGrey)
                        .size(16)
                        .fontFamily(semibold)
                        .make(),
                    10.heightBox,

                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(
                          6,
                          (index) =>
                              Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Image.asset(
                                        imgP1,
                                        height: 150,
                                        width: 130,
                                        fit: BoxFit.cover,
                                      ),
                                      10.heightBox,
                                      "Laptop 4gb/64gb".text
                                          .color(darkFontGrey)
                                          .fontFamily(semibold)
                                          .make(),
                                      10.heightBox,
                                      "\$600".text
                                          .color(redColor)
                                          .fontFamily(bold)
                                          .size(18)
                                          .make(),
                                    ],
                                  ).box.white.rounded
                                  .margin(
                                    const EdgeInsets.symmetric(horizontal: 4),
                                  )
                                  .padding(EdgeInsets.all(8))
                                  .make(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            width: double.infinity,
            height: 60,
            child: ourButton(
              color: redColor,
              onPress: () {},
              title: "Add to Cart",
            ),
          ),
        ],
      ),
    );
  }
}
