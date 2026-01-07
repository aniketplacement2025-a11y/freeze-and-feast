import 'package:cloudwapp_login_registration/models/rest_client.dart';
import 'package:cloudwapp_login_registration/settings/print_value.dart';
import 'package:flutter/material.dart';

class LoginProvider extends ChangeNotifier{
  bool isLoading = false;

  login(
      Map<dynamic, dynamic> userData,
      BuildContext context,
      ) async {
    try {
      isLoading =true;
      notifyListeners();

      printValue(userData, tag: "API REQUEST");

      dynamic value = await RestClient.login(userData);
      isLoading = false;
      printValue(value, tag: "API RESPONSE");
      notifyListeners();

      if (value['status'] == true) {
        print("MISSION COMMERCIAL PAGE SUCCESS");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(value['message'] ?? 'SUCCESS NOW U ARE LOGED IN'),
            backgroundColor: Colors.green,
          ),
        );
      }
      else if(value['status'] == true){
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(value['message'] ?? 'LOGIN FAILED'),
            backgroundColor: Colors.red,
          ),
        );
      }
      else {
        // Show error message
        isLoading = false;
        notifyListeners();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(value['message'] ?? 'Login failed'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e){
      isLoading = false;
      notifyListeners();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('SIGN UP COMMERCIAL FAILED BECAUSE OF ${e.toString()} ERROR'),
          backgroundColor: Colors.red,
        ),
      );

      printValue(e.toString(), tag: "CATCH ERROR");
    }
    }
  }