import 'package:e_commerce_app/consts/consts.dart';

Widget detailsCard({width, String? count, String? title}) {
  return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          count!.text.fontFamily(bold).color(darkFontGrey).size(16).make(),
          5.heightBox,
          title!.text.color(darkFontGrey).make(),
        ],
      ).box.white.shadow.rounded
      .width(width)
      .height(70)
      .padding(const EdgeInsets.all(4))
      .make();
}
