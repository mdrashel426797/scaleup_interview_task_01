import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart' show GetBuilder;
import 'package:scaleup_task_one/Screen/Home_Controller.dart';

import '../Widgets/Custom_Button/custom_button.dart';
import '../Widgets/Custom_textfield/custom_textfield.dart' show CustomTextField;
import '../core/Utils/validators.dart';
import '../core/constants/App_Colors.dart';
import '../core/constants/App_Strings.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomePageController>(
      init: HomePageController(),
      builder: (controller) {
        return Scaffold(
          body: Center(
            child: Padding(
              padding:  EdgeInsets.all(20),
              child: Form(
                key: controller.formKey,
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [


                          Center(
                            child: Container(
                              height: 200,
                              width: 200,
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,

                              ),
                              child: Center(child: Text(AppStrings.login,style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),)),
                            ),
                          ),


                     SizedBox(height: 40,),

                      //this is email TextField

                      CustomTextField(
                        controller: controller.emailController,
                        hint: AppStrings.email,
                        validator: Validators.validateEmail,
                      ),
                       SizedBox(height: 20),


                      // THIS is a PssWord TextField


                      CustomTextField(
                        controller: controller.passwordController,
                        // controller field
                        hint: AppStrings.password,
                        obscure: true,
                        validator: Validators.validatePassword,
                      ),
                       SizedBox(height: 30),

                      //this is a custombatton

                      CustomButton(
                        text: AppStrings.login,
                        textStyle: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        color: AppColors.primary,
                        onTap: () => controller.validateLogin(
                          context,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}