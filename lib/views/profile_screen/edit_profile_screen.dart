import 'dart:io';

import 'package:e_commerce_app/controllers/profile_controller.dart';
import 'package:e_commerce_app/widgets/bg_widget.dart';
import 'package:e_commerce_app/widgets/custom_textfield.dart';
import 'package:e_commerce_app/widgets/our_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:get/instance_manager.dart';
import 'package:get/utils.dart';

import '../../consts/consts.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = Get.find<ProfileController>();
    return bgWidget(
      child: Scaffold(
        appBar: AppBar(),
        body:
            Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    controller.profileImgPath.isEmpty
                        ? Image.asset(
                            imgProfile2,
                            width: 80,
                            fit: BoxFit.cover,
                          ).box.roundedFull.clip(Clip.antiAlias).make()
                        : Image.file(
                            File(controller.profileImgPath.value),
                            width: 80,
                            fit: BoxFit.cover,
                          ).box.roundedFull.clip(Clip.antiAlias).make(),
                    10.heightBox,
                    ourButton(
                      color: redColor,
                      onPress: () {
                        controller.changeImage(context);
                      },
                      textColor: whiteColor,
                      title: "Change",
                    ),
                    Divider(),
                    20.heightBox,
                    customTextField(hint: nameHint, title: name, isPass: false),
                    customTextField(
                      hint: passwordHint,
                      title: password,
                      isPass: true,
                    ),
                    20.heightBox,
                    SizedBox(
                      width: context.screenWidth - 60,
                      child: ourButton(
                        color: redColor,
                        onPress: () {},
                        textColor: whiteColor,
                        title: "Save",
                      ),
                    ),
                  ],
                ).box.white.shadow
                .padding(EdgeInsets.all(16))
                .rounded
                .margin(EdgeInsets.only(top: 50, left: 12, right: 12))
                .make(),
      ),
    );
  }
}
