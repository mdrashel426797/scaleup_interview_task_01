import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../core/constants/App_Strings.dart';

class HomePageController extends GetxController {



  final emailController = TextEditingController();

  final passwordController = TextEditingController();


  final formKey = GlobalKey<FormState>();


  // this is a Custom Show Snackbar

  void validateLogin(BuildContext context) {

    if (formKey.currentState!.validate()) {

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppStrings.loginSuccess),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Colors.green,
          ),
        );
      }
    }
  }
}