import 'package:e_commerce_app/consts/colors.dart';
import 'package:e_commerce_app/consts/lists.dart';
import 'package:e_commerce_app/consts/strings.dart';
import 'package:e_commerce_app/consts/styles.dart';
import 'package:e_commerce_app/controllers/auth_controller.dart';
import 'package:e_commerce_app/views/auth_screen/signup_screen.dart';
import 'package:e_commerce_app/views/home_screen/home.dart';
import 'package:e_commerce_app/widgets/applogo_widget.dart';
import 'package:e_commerce_app/widgets/bg_widget.dart';
import 'package:e_commerce_app/widgets/custom_textfield.dart';
import 'package:e_commerce_app/widgets/our_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:velocity_x/velocity_x.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(AuthController());
    return bgWidget(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Center(
          child: Column(
            children: [
              (context.screenHeight * 0.1).heightBox,
              appLogoWidget(),
              10.heightBox,
              "Log in to $appname".text.fontFamily(bold).white.size(18).make(),
              20.heightBox,

              Obx(
                () =>
                    Column(
                          children: [
                            customTextField(
                              hint: emailHint,
                              title: email,
                              isPass: false,
                              controller: controller.emailController,
                            ),
                            customTextField(
                              hint: passwordHint,
                              title: password,
                              isPass: true,
                              controller: controller.passwordController,
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () {},
                                child: forgetPass.text.color(Vx.blue700).make(),
                              ),
                            ),
                            5.heightBox,
                            controller.isLoading.value
                                ? CircularProgressIndicator(
                                    valueColor: AlwaysStoppedAnimation(
                                      redColor,
                                    ),
                                  )
                                : ourButton(
                                    color: redColor,
                                    title: login,
                                    textColor: whiteColor,
                                    onPress: () async {
                                      controller.isLoading(true);
                                      await controller
                                          .loginMethod(context: context)
                                          .then((value) {
                                            if (value != null) {
                                              VxToast.show(context, msg: login);
                                              Get.offAll(() => const Home());
                                            } else {
                                              controller.isLoading(false);
                                            }
                                          });
                                    },
                                  ).box.width(context.screenWidth - 50).make(),
                            10.heightBox,
                            createNewAccount.text.color(fontGrey).make(),
                            10.heightBox,
                            ourButton(
                              color: lightGolden,
                              title: signup,
                              textColor: redColor,
                              onPress: () {
                                Get.to(() => const SignupScreen());
                              },
                            ).box.width(context.screenWidth - 50).make(),
                            10.heightBox,
                            loginwith.text.color(fontGrey).make(),
                            5.heightBox,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                3,
                                (index) => Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: CircleAvatar(
                                    backgroundColor: lightGrey,
                                    radius: 30,
                                    child: Image.asset(
                                      socialIconList[index],
                                      width: 35,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ).box.white.rounded.shadowMax
                        .padding(EdgeInsets.all(16))
                        .width(context.screenWidth - 70)
                        .make(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
