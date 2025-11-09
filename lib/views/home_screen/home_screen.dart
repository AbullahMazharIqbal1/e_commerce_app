import 'package:e_commerce_app/consts/colors.dart';
import 'package:e_commerce_app/consts/consts.dart';
import 'package:e_commerce_app/consts/lists.dart';
import 'package:e_commerce_app/views/home_screen/components/featured_button.dart';
import 'package:e_commerce_app/widgets/home_buttons.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(5),
      color: lightGrey,
      width: context.screenWidth,
      height: context.screenHeight,
      child: SafeArea(
        child: Column(
          children: [
            Container(
              height: 60,
              alignment: Alignment.center,
              color: lightGrey,
              child: TextFormField(
                decoration: InputDecoration(
                  border: InputBorder.none,
                  suffixIcon: Icon(Icons.search),
                  filled: true,
                  fillColor: whiteColor,
                  hintText: searchAnything,
                  hintStyle: TextStyle(color: textfieldGrey),
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: Column(
                  children: [
                    VxSwiper.builder(
                      enlargeCenterPage: true,
                      aspectRatio: 16 / 9,
                      autoPlay: true,
                      height: 150,
                      itemCount: slidersList.length,
                      itemBuilder: (context, index) {
                        return Container(
                          child:
                              Image.asset(slidersList[index], fit: BoxFit.fill)
                                  .box
                                  .rounded
                                  .clip(Clip.antiAlias)
                                  .margin(EdgeInsets.symmetric(horizontal: 8))
                                  .make(),
                        );
                      },
                    ),

                    10.heightBox,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(
                        2,
                        (index) => homeButtons(
                          height: context.screenHeight * 0.13,
                          width: context.screenWidth / 2.5,
                          icon: index == 0 ? icTodaysDeal : icFlashDeal,
                          title: index == 0 ? todaydeal : flashsale,
                        ),
                      ),
                    ),
                    10.heightBox,
                    VxSwiper.builder(
                      enlargeCenterPage: true,
                      aspectRatio: 16 / 9,
                      autoPlay: true,
                      height: 130,
                      itemCount: secondSlidersList.length,
                      itemBuilder: (context, index) {
                        return Container(
                          child:
                              Image.asset(
                                    secondSlidersList[index],
                                    fit: BoxFit.fill,
                                  ).box.rounded
                                  .clip(Clip.antiAlias)
                                  .margin(EdgeInsets.symmetric(horizontal: 8))
                                  .make(),
                        );
                      },
                    ),
                    10.heightBox,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(
                        3,
                        (index) => homeButtons(
                          height: context.screenHeight * 0.13,
                          width: context.screenWidth / 3.5,
                          icon: index == 0
                              ? icTopCategories
                              : index == 1
                              ? icBrands
                              : icTopSeller,
                          title: index == 0
                              ? topCategories
                              : index == 1
                              ? brand
                              : topSellers,
                        ),
                      ),
                    ),
                    20.heightBox,
                    Align(
                      alignment: Alignment.centerLeft,
                      child: featuredCategories.text
                          .color(darkFontGrey)
                          .size(18)
                          .fontFamily(bold)
                          .make(),
                    ),
                    20.heightBox,
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(
                          3,
                          (index) => Column(
                            children: [
                              featuredButton(
                                icon: featuredList1[index],
                                title: featuredtitle1[index],
                              ),
                              10.heightBox,
                              featuredButton(
                                icon: featuredList2[index],
                                title: featuredtitle2[index],
                              ),
                            ],
                          ),
                        ).toList(),
                      ),
                    ),

                    20.heightBox,

                    Container(
                      padding: const EdgeInsets.all(12),
                      width: double.infinity,
                      decoration: BoxDecoration(color: redColor),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          featuredproducts.text.white
                              .size(18)
                              .fontFamily(bold)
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
                                          const EdgeInsets.symmetric(
                                            horizontal: 4,
                                          ),
                                        )
                                        .padding(EdgeInsets.all(8))
                                        .make(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    10.heightBox,
                    VxSwiper.builder(
                      enlargeCenterPage: true,
                      aspectRatio: 16 / 9,
                      autoPlay: true,
                      height: 130,
                      itemCount: secondSlidersList.length,
                      itemBuilder: (context, index) {
                        return Container(
                          child:
                              Image.asset(
                                    secondSlidersList[index],
                                    fit: BoxFit.fill,
                                  ).box.rounded
                                  .clip(Clip.antiAlias)
                                  .margin(EdgeInsets.symmetric(horizontal: 8))
                                  .make(),
                        );
                      },
                    ),

                    20.heightBox,
                    GridView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: 6,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 8,
                        crossAxisSpacing: 8,
                        mainAxisExtent: 300,
                      ),
                      itemBuilder: (context, index) {
                        return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.asset(
                                  imgP5,
                                  height: 200,
                                  width: 200,
                                  fit: BoxFit.cover,
                                ),
                                const Spacer(),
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
                            ).box.white.roundedSM
                            .margin(const EdgeInsets.symmetric(horizontal: 4))
                            .padding(EdgeInsets.all(12))
                            .make();
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
