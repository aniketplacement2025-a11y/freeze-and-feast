import 'package:cloudwapp_login_registration/Screen/login_page.dart';
import 'package:flutter/material.dart';

import '../models/rest_client.dart';
import '../settings/print_value.dart';

class SignUpProvider extends ChangeNotifier{
  bool isLoading = false;

  signUpScreenCommercial(
      Map<dynamic, dynamic> userData,
      BuildContext context,
      ) async {
    try {

      isLoading = true;
      notifyListeners();

      printValue(userData, tag: "API REQUEST");

      dynamic value = await RestClient.signUpScreenCommercial(userData);

      isLoading = false;
      printValue(value, tag: "API RESPONSE");
      notifyListeners();

      if (value['status'] == true) {
        print("MISSION COMMERCIAL PAGE SUCCESS");
        Navigator.push(context, MaterialPageRoute(builder: (context) => LoginPage()));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(value['message'] ?? 'SUCCESS LOGIN THATS WHY U NAVIGATED TO LOGIN PAGE'),
            backgroundColor: Colors.green,
          ),
        );
      }
      else if(value['status'] == false){
        isLoading = false;
        notifyListeners();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(value['message'] ?? 'Registration failed'),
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
            content: Text(value['message'] ?? 'Registration failed'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
        catch (e){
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