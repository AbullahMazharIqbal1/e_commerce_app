import 'package:e_commerce_app/consts/consts.dart';
import 'package:e_commerce_app/consts/lists.dart';
import 'package:e_commerce_app/controllers/auth_controller.dart';
import 'package:e_commerce_app/controllers/profile_controller.dart';
import 'package:e_commerce_app/views/auth_screen/login_screen.dart';
import 'package:e_commerce_app/views/profile_screen/components/details_card.dart';
import 'package:e_commerce_app/views/profile_screen/edit_profile_screen.dart';
import 'package:e_commerce_app/widgets/bg_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(ProfileController());
    return bgWidget(
      child: Scaffold(
        body: SafeArea(
          child: Obx(
            () => Column(
              children: [
                10.heightBox,
                Align(
                  alignment: Alignment.topRight,
                  child: Icon(Icons.edit, color: Colors.white),
                ).onTap(() {
                  Get.to(() => EditProfileScreen());
                }),
                15.heightBox,
                Row(
                  children: [
                    Image.asset(
                      imgProfile2,
                      width: 80,
                      fit: BoxFit.cover,
                    ).box.roundedFull.clip(Clip.antiAlias).make(),
                    5.widthBox,
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          "Dummy User".text.fontFamily(semibold).white.make(),
                          "abdullahmazhar5689@gmail.com".text
                              .size(8)
                              .white
                              .make(),
                        ],
                      ),
                    ),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.white),
                      ),
                      onPressed: () async {
                        await Get.put(AuthController()).signoutMethod();
                        Get.offAll(() => const LoginScreen());
                      },
                      child: logout.text.fontFamily(semibold).white.make(),
                    ),
                  ],
                ),

                20.heightBox,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    detailsCard(
                      count: "00",
                      title: "in your cart",
                      width: context.screenWidth / 3.5,
                    ),
                    detailsCard(
                      count: "55",
                      title: "in your wishlist",
                      width: context.screenWidth / 3.5,
                    ),
                    detailsCard(
                      count: "675",
                      title: "your orders",
                      width: context.screenWidth / 3.5,
                    ),
                  ],
                ),
                20.heightBox,
                ListView.separated(
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        return ListTile(
                          leading: Image.asset(
                            profileButtonIcon[index],
                            width: 22,
                          ),
                          title: profileButtonList[index].text
                              .fontFamily(semibold)
                              .color(darkFontGrey)
                              .make(),
                        );
                      },
                      separatorBuilder: (context, index) {
                        return Divider(color: lightGrey);
                      },
                      itemCount: profileButtonList.length,
                    ).box.rounded.white
                    .padding(EdgeInsets.symmetric(horizontal: 16))
                    .shadow
                    .margin(EdgeInsets.all(15))
                    .make()
                    .box
                    .color(redColor)
                    .make(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
