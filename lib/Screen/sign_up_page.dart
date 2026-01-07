import 'package:cloudwapp_login_registration/provider/sign_up_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool _acceptItems = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery
        .of(context)
        .size;
    final isSmallScreen = size.width < 375;
    final isLargeScreen = size.width > 812;

    return Scaffold(
     body: SingleChildScrollView(
       child: Container(
         width: size.width,
         height: size.height,
         child: Column(
           mainAxisAlignment: MainAxisAlignment.center,
           crossAxisAlignment: CrossAxisAlignment.center,
           children: [

             Container(
               width: isSmallScreen
                   ? size.width * 0.85 // 85% of screen width on small screens
                   : isLargeScreen
                   ? 375 // Fixed max width for large screens
                   : 355,
               // Original width for medium screens
               height: isSmallScreen
                   ? size.height * 0.2 // 20% of screen height on small screens
                   : isLargeScreen
                   ? 250 // Slightly larger for big screens
                   : 200,
               // Original height for medium screens
               margin: EdgeInsets.symmetric(
                 vertical: size.height * 0.02, // 2% of screen height
                 horizontal: size.width * 0.05, // 5% of screen width
               ),
               padding: EdgeInsets.all(size.width * 0.04),
               // 4% of screen width
               decoration: BoxDecoration(
                 borderRadius: BorderRadius.circular(30),
                 // Add color if needed for visual reference
                 // color: Colors.grey[100],
               ),
               child: Column(
                 mainAxisAlignment: MainAxisAlignment.center,
                 crossAxisAlignment: CrossAxisAlignment.center,
                 children: [
                   // Logo Image - Responsive
                   Container(
                     width: isSmallScreen
                         ? size.width * 0.5 // 50% of screen width
                         : 187.63, // Original size for normal screens
                     height: isSmallScreen
                         ? size.width * 0.5 * 0.344 // Maintain aspect ratio
                         : 64.62,
                     child: Image.asset(
                       'assets/Images/Group 2.png',
                       fit: BoxFit.contain,
                     ),
                   ),

                   SizedBox(height: size.height * 0.01), // 2% of screen height

                   Container(
                     width: isSmallScreen?
                     size.width*0.5
                         : 355,
                     height: isSmallScreen?
                     size.height*0.5
                         : 85,
                     child: Column(
                       mainAxisAlignment: .center,
                       crossAxisAlignment: .center,
                       children: [
                         Text(
                           'Register',
                           style: TextStyle(
                             fontSize: isSmallScreen ? 16 : 26, // Fixed sizes
                             fontWeight: .bold,
                             fontFamily: 'SF Pro',
                             color: Colors.blue,
                           ),
                         ),

                         Text(
                           'A link to set a new password will be sent to your email address.',
                           style: TextStyle(
                             fontSize: isSmallScreen? 8 : 16,
                             fontWeight: .bold,
                             fontFamily: 'SF Pro',
                             color: Colors.grey,
                           ),
                         )
                       ],
                     ),
                   ),
                 ],
               ),
             ),

             Padding(
                 padding: EdgeInsets.symmetric(
                   horizontal: size.width * 0.08,
                   vertical: size.height * 0.02,
                 ),
                 child: Container(
                   width: isSmallScreen
                       ? size.width *
                       0.85 // 85% of screen width on small screens
                       : isLargeScreen
                       ? 375 // Fixed max width for large screens
                       : 355,
                   // Original width for medium screens
                   height: isSmallScreen
                       ? size.height *
                       0.2 // 20% of screen height on small screens
                       : isLargeScreen
                       ? 450 // Slightly larger for big screens
                       : 400,

                   child: Form(
                       key: _formKey,
                       child: Column(
                         children: [

                           // FULL NAME
                           Column(
                             mainAxisAlignment: .center,
                             crossAxisAlignment: .start,

                             children: [
                               TextFormField(
                                 controller: nameController,
                                 decoration: InputDecoration(
                                   hintText: 'Enter Full Name',
                                   labelText: 'Full Name',
                                   border: OutlineInputBorder(
                                     borderRadius: BorderRadius.circular(10),
                                   ),
                                 ),
                                 validator: (value) {
                                   if (value == null || value.isEmpty) {
                                     return 'Please enter your Name';
                                   }
                                   return null;
                                 },
                               ),
                             ],
                           ),

                           SizedBox(height: size.height * 0.02),

                           // Email Field
                           Column(
                             mainAxisAlignment: .center,
                             crossAxisAlignment: .start,

                             children: [
                               TextFormField(
                                 controller: emailController,
                                 decoration: InputDecoration(
                                   hintText: 'example@gmail.com',
                                   labelText: 'Email Address',
                                   border: OutlineInputBorder(
                                     borderRadius: BorderRadius.circular(10),
                                   ),
                                 ),
                                 keyboardType: TextInputType.emailAddress,
                                 validator: (value) {
                                   if (value == null || value.isEmpty) {
                                     return 'Please enter your email';
                                   }
                                   if (!value.contains('@')) {
                                     return 'Please enter a valid email';
                                   }
                                   return null;
                                 },
                               ),
                             ],
                           ),

                           SizedBox(height: size.height * 0.02),

                           // PASSWORD FIELD
                           Column(
                             mainAxisAlignment: .center,
                             crossAxisAlignment: .start,

                             children: [
                               TextFormField(
                                 controller: passwordController,
                                 obscureText: _obscurePassword,
                                 decoration: InputDecoration(
                                     hintText: '8+ characters',
                                     labelText: 'Password',
                                     border: OutlineInputBorder(
                                       borderRadius: BorderRadius.circular(10),
                                     ),
                                     suffixIcon: IconButton(
                                       onPressed: (){
                                         setState(() {
                                           _obscurePassword = !_obscurePassword;
                                         });
                                       },
                                       icon: Icon(
                                           _obscurePassword ? Icons.visibility_off : Icons.visibility,
                                           color: Colors.grey[600],
                                           size: 20
                                       ),
                                       padding: EdgeInsets.all(
                                           8
                                       ),
                                     )
                                 ),
                                 validator: (value) {
                                   if (value == null || value.isEmpty) {
                                     return 'Please enter your password';
                                   }
                                   if (value.length < 6) {
                                     return 'Password must be at least 6 characters';
                                   }
                                   return null;
                                 },
                               ),
                             ],
                           ),

                           SizedBox(height: size.height * 0.02),

                           // PASSWORD FIELD
                           Column(
                             mainAxisAlignment: .center,
                             crossAxisAlignment: .start,

                             children: [
                               TextFormField(
                                 controller: confirmPasswordController,
                                 obscureText: _obscureConfirmPassword,
                                 decoration: InputDecoration(
                                   hintText: '8+ characters',
                                   labelText: 'Confirm Password',
                                   border: OutlineInputBorder(
                                     borderRadius: BorderRadius.circular(10),
                                   ),
                                   suffixIcon: IconButton(
                                       onPressed: (){
                                         setState(() {
                                           _obscureConfirmPassword = !_obscureConfirmPassword;
                                         });
                                       },
                                       icon: Icon(
                                           _obscurePassword ? Icons.visibility_off : Icons.visibility,
                                           color: Colors.grey[600],
                                           size: 20
                                       ),
                                     padding: EdgeInsets.all(
                                         8
                                     ),
                                   ),
                                 ),
                                 validator: (value) {
                                   if (value == null || value.isEmpty) {
                                     return 'Please enter your password';
                                   }
                                   if (value.length < 6) {
                                     return 'Password must be at least 6 characters';
                                   }
                                   return null;
                                 },
                               ),
                             ],
                           ),

                           SizedBox(height: 8),

                           // Terms and Conditions
                           Row(
                             crossAxisAlignment: CrossAxisAlignment.center, // Align to top
                             mainAxisAlignment: .start,
                             children: [
                               SizedBox(
                                 width: 24,
                                 height: 24,
                                 child: Checkbox(
                                   value: _acceptItems,
                                   onChanged: (bool? value) {
                                     setState(() {
                                       _acceptItems = value ?? false;
                                     });
                                   },
                                   activeColor: Colors.blue,
                                 ),
                               ),
                               SizedBox(width: 8),

                               // REMOVE Container with double.infinity width
                               // Use Expanded instead to take remaining space
                               Expanded(
                                 child: Wrap(
                                   alignment: WrapAlignment.start,
                                   crossAxisAlignment: WrapCrossAlignment.center,
                                   spacing: 4,
                                   runSpacing: 4,
                                   children: [
                                     Text(
                                       'By continuing, you agree to our',
                                       style: TextStyle(
                                         fontFamily: 'SF Pro',
                                         fontSize: MediaQuery.of(context).size.width * 0.035, // Slightly larger
                                         color: Colors.grey,
                                       ),
                                     ),
                                     GestureDetector(
                                       onTap: () {
                                         // Navigate to Terms & Conditions
                                       },
                                       child: Text(
                                         'Terms & Condition',
                                         style: TextStyle(
                                           fontFamily: 'SF Pro',
                                           fontSize: MediaQuery.of(context).size.width * 0.035,
                                           color: Colors.blue,
                                           decoration: TextDecoration.underline,
                                           fontWeight: FontWeight.w500,
                                         ),
                                       ),
                                     ),
                                     Text(
                                       'and',
                                       style: TextStyle(
                                         fontFamily: 'SF Pro',
                                         fontSize: MediaQuery.of(context).size.width * 0.035,
                                         color: Colors.grey,
                                       ),
                                     ),
                                     GestureDetector(
                                       onTap: () {
                                         // Navigate to Privacy Policy
                                       },
                                       child: Text(
                                         'Privacy Policy',
                                         style: TextStyle(
                                           fontFamily: 'SF Pro',
                                           fontSize: MediaQuery.of(context).size.width * 0.035,
                                           color: Colors.blue,
                                           decoration: TextDecoration.underline,
                                           fontWeight: FontWeight.w500,
                                         ),
                                       ),
                                     ),
                                   ],
                                 ),
                               ),
                             ],
                           ),

                           SizedBox(height: size.height * 0.01),

                         ChangeNotifierProvider(
                           create: (BuildContext context) => SignUpProvider(),
                           child: Consumer<SignUpProvider>(
                             builder: (context, provider, child){
                               return Container(
                                 width: double.infinity,
                                 height: isSmallScreen
                                     ? size.height *
                                     0.2 // 20% of screen height on small screens
                                     : isLargeScreen
                                     ? 60 // Slightly larger for big screens
                                     : 51.67,
                                 decoration: BoxDecoration(
                                   color: Colors.blue,
                                   borderRadius: BorderRadius.circular(10),
                                 ),
                                 child: TextButton(
                                   onPressed: provider.isLoading? null: () {
                                     print('CLICKED ON SIGNED IN BUTTON');

                                     if(_formKey.currentState!.validate()){
                                       // Check required fields
                                       if(!_acceptItems) {
                                         ScaffoldMessenger.of(context).showSnackBar(
                                           SnackBar(content: Text('Please accept terms and conditions')),
                                         );
                                         return;
                                       }

                                       // Create data in FLAT structure (not nested)
                                       final Map<String,dynamic> formData = {
                                         'name' : nameController.text.trim(),
                                         'email' : emailController.text.trim(),
                                         'password' : passwordController.text.trim(),
                                         'confirm_password' : confirmPasswordController.text.trim(),
                                         'term_condition': "Yes",
                                         'fcm_token': "fcm_token",
                                         'device_id': "device_id",
                                         'device_type': "android",
                                       };

                                       // Remove null values
                                       formData.removeWhere((key, value) => value == null || value.toString().isEmpty);

                                       final Map<dynamic, dynamic> completeData = {
                                         'formData': formData,
                                         'documents': '',
                                         'commercialInformation[companyDocuments][folderName]': '',
                                       };


                                       print('Sending data:');
                                       formData.forEach((key, value) {
                                         print('$key: $value');
                                       });

                                       provider.signUpScreenCommercial(completeData, context);
                                     }
                                   },
                                   child: Text(
                                     'Sign Up',
                                     style: TextStyle(
                                       fontFamily: 'SF Pro',
                                       fontSize: isSmallScreen ? 14 : 16,
                                       fontWeight: .bold,
                                       color: Colors.white,
                                     ),
                                   ),
                                 ),
                               );
                             }, ),
                         ),

                         ],
                       ),

                   ),
                 ),
             ),
           ],
         ),
       ),
     ),
    );
  }
}
