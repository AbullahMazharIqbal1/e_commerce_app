import 'package:e_commerce_app/consts/consts.dart';
import 'package:e_commerce_app/controllers/auth_controller.dart';
import 'package:e_commerce_app/views/home_screen/home.dart';
import 'package:e_commerce_app/widgets/applogo_widget.dart';
import 'package:e_commerce_app/widgets/bg_widget.dart';
import 'package:e_commerce_app/widgets/custom_textfield.dart';
import 'package:e_commerce_app/widgets/our_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  var Controller = Get.put(AuthController());

  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var passwordRetypeController = TextEditingController();

  bool? isCheck = false;
  @override
  Widget build(BuildContext context) {
    return bgWidget(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Center(
          child: Column(
            children: [
              (context.screenHeight * 0.1).heightBox,
              appLogoWidget(),
              10.heightBox,
              "Join the $appname".text.fontFamily(bold).white.size(18).make(),
              20.heightBox,

              Obx(
                () =>
                    Column(
                          children: [
                            customTextField(
                              hint: nameHint,
                              title: name,
                              controller: nameController,
                              isPass: false,
                            ),
                            customTextField(
                              hint: emailHint,
                              title: email,
                              controller: emailController,
                              isPass: false,
                            ),
                            customTextField(
                              hint: passwordHint,
                              title: password,
                              controller: passwordController,
                              isPass: true,
                            ),
                            customTextField(
                              hint: passwordHint,
                              title: retypePassword,
                              controller: passwordRetypeController,
                              isPass: true,
                            ),

                            5.heightBox,

                            Row(
                              children: [
                                Checkbox(
                                  activeColor: redColor,
                                  checkColor: whiteColor,
                                  value: isCheck,
                                  onChanged: (newValue) {
                                    setState(() {
                                      isCheck = newValue;
                                    });
                                  },
                                ),
                                10.widthBox,
                                Expanded(
                                  child: RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: "I Agree to the ",
                                          style: TextStyle(
                                            fontFamily: regular,
                                            color: fontGrey,
                                          ),
                                        ),
                                        TextSpan(
                                          text: termsAndConditions,
                                          style: TextStyle(
                                            fontFamily: bold,
                                            color: redColor,
                                          ),
                                        ),
                                        TextSpan(
                                          text: " &",
                                          style: TextStyle(
                                            fontFamily: regular,
                                            color: fontGrey,
                                          ),
                                        ),
                                        TextSpan(
                                          text: privacyPolicy,
                                          style: TextStyle(
                                            fontFamily: bold,
                                            color: redColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            5.heightBox,
                            Controller.isLoading.value
                                ? CircularProgressIndicator(
                                    valueColor: AlwaysStoppedAnimation(
                                      redColor,
                                    ),
                                  )
                                : ourButton(
                                    color: isCheck == true
                                        ? redColor
                                        : lightGrey,
                                    title: signup,
                                    textColor: whiteColor,
                                    onPress: () async {
                                      if (isCheck != false) {
                                        Controller.isLoading(true);
                                        try {
                                          await Controller.signupMethod(
                                                context: context,
                                                email: emailController.text,
                                                password:
                                                    passwordController.text,
                                              )
                                              .then((value) {
                                                return Controller.storeUserData(
                                                  email: emailController.text,
                                                  password:
                                                      passwordController.text,
                                                  name: nameController.text,
                                                );
                                              })
                                              .then((value) {
                                                VxToast.show(
                                                  context,
                                                  msg: logedin,
                                                );
                                                Get.offAll(() => Home());
                                              });
                                        } catch (e) {
                                          Controller.isLoading(false);
                                          auth.signOut();
                                          VxToast.show(
                                            context,
                                            msg: e.toString(),
                                          );
                                        }
                                      }
                                    },
                                  ).box.width(context.screenWidth - 50).make(),
                            10.heightBox,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                alreadyhaveaccount.text.color(fontGrey).make(),
                                login.text.color(redColor).make().onTap(() {
                                  Get.back();
                                }),
                              ],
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
