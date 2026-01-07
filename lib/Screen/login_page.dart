import 'package:cloudwapp_login_registration/Screen/sign_up_page.dart';
import 'package:cloudwapp_login_registration/provider/login_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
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
              // Logo Container - Responsive
              Container(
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
                          ? size.width *
                                0.5 // 50% of screen width
                          : 187.63, // Original size for normal screens
                      height: isSmallScreen
                          ? size.width *
                                0.5 *
                                0.344 // Maintain aspect ratio
                          : 64.62,
                      child: Image.asset(
                        'assets/Images/Group 2.png',
                        fit: BoxFit.contain,
                      ),
                    ),

                    SizedBox(height: size.height * 0.01), // 2% of screen height

                    Container(
                      width: isSmallScreen ? size.width * 0.5 : 355,
                      height: isSmallScreen ? size.width * 0.5 : 61,
                      child: Column(
                        mainAxisAlignment: .center,
                        crossAxisAlignment: .center,
                        children: [
                          Text(
                            'Welcome Back',
                            style: TextStyle(
                              fontSize: isSmallScreen ? 16 : 26, // Fixed sizes
                              fontWeight: .bold,
                              fontFamily: 'SF Pro',
                              color: Colors.blue,
                            ),
                          ),

                          Text(
                            'Enter your credential to continue',
                            style: TextStyle(
                              fontSize: isSmallScreen ? 8 : 16,
                              fontWeight: .bold,
                              fontFamily: 'SF Pro',
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Add responsive form fields here
              SizedBox(height: size.height * 0.01),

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
                      ? 335.92 // Slightly larger for big screens
                      : 293.92,
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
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

                        SizedBox(height: size.height * 0.01),

                        Container(
                          alignment: .centerRight,
                          height: isSmallScreen ? size.height * 0.2 : 24,
                          child: InkWell(
                            onTap: () {
                              print('CLICKED ON I FORGOT MY PASSWORD');
                            },
                            child: Text(
                              "Forgot password?",
                              style: TextStyle(
                                fontFamily: 'SF Pro',
                                fontSize: isSmallScreen ? 12 : 14,
                                color: Colors.blue,
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: size.height * 0.01),

                    ChangeNotifierProvider(
                      create: (BuildContext context) => LoginProvider(),
                      child: Consumer<LoginProvider>(
                          builder: (context, provider, child) {
                            return
                            Container(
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
                                onPressed: provider.isLoading? null:() {
                                  print('CLICKED ON SIGNED IN BUTTON');

                                  if(emailController.text== "" || passwordController.text==""){
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text('Please ENTER ALL THE DETAILS')),
                                    );
                                    return;
                                  }

                                  final Map<String, dynamic> formData = {
                                    'email' : emailController.text.trim(),
                                    'password': passwordController.text.trim(),
                                    'fcm_token': "fcm_token",
                                    "device_id": "device_id",
                                    "device_type": "android",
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

                                  provider.login(completeData, context);
                                },
                                child: Text(
                                  'Sign in',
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

                        SizedBox(height: size.height * 0.01),

                        Row(
                          mainAxisAlignment: .center,
                          children: [
                            Text(
                              'Don’t have account?',
                              style: TextStyle(
                                fontFamily: 'SF Pro',
                                fontSize: isSmallScreen ? 10 : 12,
                                color: Colors.grey,
                              ),
                            ),

                            SizedBox(width: size.width * 0.01),

                            InkWell(
                              onTap: () {
                                print('CLICKED ON SIGN IN.');
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => SignUpPage(),
                                  ),
                                );
                              },
                              child: Text(
                                'Create Account',
                                style: TextStyle(
                                  fontFamily: 'SF Pro',
                                  fontSize: isSmallScreen ? 14 : 16,
                                  color: Colors.blue,
                                ),
                              ),
                            ),
                          ],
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
