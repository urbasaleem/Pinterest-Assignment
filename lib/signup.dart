import 'package:material_ui/material_ui.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _Signup();
}

class _Signup extends State<Signup> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  String nameError = "";
  String emailError = "";
  String passwordError = "";
  String confirmPasswordError = "";
  bool isLoading = false;

  bool isEmailAlreadyRegistered(String email) {
    const existingEmails = ['urba@gmail.com', 'urbasaleem@gmail.com'];
    return existingEmails.contains(email.toLowerCase().trim());
  }

  Future<void> registerUser() async {
    setState(() {
      nameError = "";
      emailError = "";
      passwordError = "";
      confirmPasswordError = "";
      isLoading = false;
    });

    if (_formKey.currentState!.validate() == false) {
      return;
    }

    isLoading = true;

    if (isEmailAlreadyRegistered(emailController.text)) {
      setState(() {
        emailError = "User already exists";
        isLoading = false;
      });
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("User already exists")));
      return;
    }

    // All validations passed
    setState(() {
      isLoading = false;
    });

    // Show success dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Success"),
        content: const Text("Account created successfully!"),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // 1. Top Spacer
              Spacer(),

              // 2. Center Widgets with their own padding
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 42.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Pinterest Logo
                    Image.asset('assets/pinlogo.png', height: 45),

                    SizedBox(height: 15),

                    // Title
                    Text(
                      'Welcome to Pinterest',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.none,
                      ),
                    ),

                    SizedBox(height: 5),

                    // Subtitle
                    Text(
                      'Find new ideas to try',
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 15,
                        decoration: TextDecoration.none,
                      ),
                    ),

                    SizedBox(height: 25),

                    // Full Name Input
                    Container(
                      height: 50,
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      alignment: Alignment.centerLeft,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.grey.shade300,
                          width: 2,
                        ),
                      ),
                      child: TextFormField(
                        controller: nameController,
                        decoration: InputDecoration(
                          hintText: 'Full Name',
                          border: InputBorder.none,
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your full name';
                          } else if (value.trim().length < 3) {
                            return 'Name must be at least 3 characters';
                          }
                          return null;
                        },
                      ),
                    ),
                    if (nameError.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4, left: 5),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            nameError,
                            style: TextStyle(color: Colors.red, fontSize: 12),
                          ),
                        ),
                      ),

                    SizedBox(height: 10),

                    // Email Input
                    Container(
                      height: 50,
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      alignment: Alignment.centerLeft,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.blueAccent, width: 3),
                      ),
                      child: TextFormField(
                        controller: emailController,
                        decoration: InputDecoration(
                          hintText: 'Email',
                          border: InputBorder.none,
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
                          } else if (!value.contains('@') ||
                              !value.contains('.')) {
                            return 'Please enter a valid email';
                          }
                          return null;
                        },
                      ),
                    ),
                    if (emailError.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4, left: 5),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            emailError,
                            style: TextStyle(color: Colors.red, fontSize: 12),
                          ),
                        ),
                      ),

                    SizedBox(height: 10),

                    // Password Input
                    Container(
                      height: 50,
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      alignment: Alignment.centerLeft,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.grey.shade300,
                          width: 2,
                        ),
                      ),
                      child: TextFormField(
                        controller: passwordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: 'Create a password',
                          border: InputBorder.none,
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          } else if (value.length < 6) {
                            return 'Password must be at least 6 characters long';
                          }
                          return null;
                        },
                      ),
                    ),
                    if (passwordError.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4, left: 5),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            passwordError,
                            style: TextStyle(color: Colors.red, fontSize: 12),
                          ),
                        ),
                      ),

                    SizedBox(height: 10),

                    // Confirm Password Input
                    Container(
                      height: 50,
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      alignment: Alignment.centerLeft,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.grey.shade300,
                          width: 2,
                        ),
                      ),
                      child: TextFormField(
                        controller: confirmPasswordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: 'Confirm password',
                          border: InputBorder.none,
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please confirm your password';
                          } else if (value != passwordController.text) {
                            return 'Passwords do not match';
                          }
                          return null;
                        },
                      ),
                    ),
                    if (confirmPasswordError.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4, left: 5),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            confirmPasswordError,
                            style: TextStyle(color: Colors.red, fontSize: 12),
                          ),
                        ),
                      ),

                    SizedBox(height: 15),

                    // Continue Button
                    GestureDetector(
                      onTap: () {
                        if (isLoading == false) {
                          registerUser();
                        }
                      },
                      child: Container(
                        height: 45,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color(0xFFE60023), // Pinterest Red
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Center(
                          child: isLoading == true
                              ? CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 1.5,
                                )
                              : Text(
                                  "Continue",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      ),
                    ),

                    SizedBox(height: 15),

                    // OR Text
                    Text(
                      'OR',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.none,
                      ),
                    ),

                    SizedBox(height: 15),

                    // Facebook Button
                    Container(
                      height: 45,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Color(0xFF1877F2), // Facebook Blue
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset('assets/fb.png', height: 20),
                          SizedBox(width: 8),
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              'Continue with Facebook',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 10),

                    // Google Button
                    Container(
                      height: 45,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          color: Colors.grey.shade300,
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset('assets/google.png', height: 20),
                          SizedBox(width: 8),
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              'Continue with Google',
                              style: TextStyle(
                                color: Colors.black87,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 15),

                    // Terms & Privacy
                    Text(
                      'By continuing, you agree to Pinterest\'s Terms of Service, Privacy policy.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 10,
                        decoration: TextDecoration.none,
                      ),
                    ),

                    SizedBox(height: 15),

                    // Already a member
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'Already a member? Log in',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // 3. Bottom Spacer
              Spacer(),

              // 4. Bottom Container with its own separate padding
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 20.0),
                decoration: BoxDecoration(color: Colors.grey[100]),
                child: Center(
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      'Create a business account',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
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
