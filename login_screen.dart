import 'package:flutter/material.dart';
import 'package:markfive/screens/home_page.dart';
import 'package:markfive/screens/sign_in.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, required this.namedController, required this.passwordController});
  final String namedController; // Added String type
  final String passwordController;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with WidgetsBindingObserver {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _isObscured = true;
  bool _agreedToTerms = false;

  // Validation remains same but looks cleaner
  String? _validateUser(String? value) {
    if (value!.isEmpty) return 'Please enter your username';
    if (value != widget.namedController) return "Username does not match";
    return null;
  }

  String? _validatePassword(String? value) {
    if (value!.isEmpty) return 'Please enter your password';
    if (value != widget.passwordController) return "Password does not match";
    return null;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _nameController.dispose();
    _passController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. Using a gradient that feels professional
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [Colors.deepPurple.shade900, Colors.indigo.shade700],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    // 2. Welcome Message
                    const Icon(Icons.lock_person_rounded, size: 80, color: Colors.white70),
                    const SizedBox(height: 20),
                    Text(
                      "Welcome back, ${widget.namedController}",
                      style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w300),
                    ),
                    const SizedBox(height: 40),

                    // 3. Form Card (Glassmorphism look)
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: Colors.white24),
                      ),
                      child: Column(
                        children: [
                          _buildTextField(
                            controller: _nameController,
                            hint: "Username",
                            icon: Icons.person_outline,
                            validator: _validateUser,
                          ),
                          const SizedBox(height: 20),
                          _buildTextField(
                            controller: _passController,
                            hint: "Password",
                            icon: Icons.lock_outline,
                            isPassword: true,
                            validator: _validatePassword,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // 4. Links Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                          onPressed: () {},
                          child: const Text("Forgot Password?", style: TextStyle(color: Colors.white70)),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => SignIn()));
                          },
                          child: const Text("Create Account", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    // 5. Terms Checkbox
                    CheckboxListTile(
                      value: _agreedToTerms,
                      onChanged: (v) => setState(() => _agreedToTerms = v!),
                      title: const Text("I agree to terms & conditions", style: TextStyle(color: Colors.white70, fontSize: 14)),
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                      activeColor: Colors.greenAccent,
                    ),

                    const SizedBox(height: 30),

                    // 6. Login Button
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: ElevatedButton(
                        onPressed: _agreedToTerms ? () {
                          if (_formKey.currentState!.validate()) {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage()));
                          }
                        } : null, // Disable if not agreed
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.greenAccent.shade700,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          elevation: 8,
                        ),
                        child: const Text("LOGIN", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Refined TextField Helper
  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool isPassword = false,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword ? _isObscured : false,
      validator: validator,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.white70),
        suffixIcon: isPassword
            ? IconButton(
          icon: Icon(_isObscured ? Icons.visibility_off : Icons.visibility, color: Colors.white70),
          onPressed: () => setState(() => _isObscured = !_isObscured),
        )
            : null,
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white38),
        filled: true,
        fillColor: Colors.white.withOpacity(0.05),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: const BorderSide(color: Colors.greenAccent)),
      ),
    );
  }
}