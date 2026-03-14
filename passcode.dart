import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Passcode extends StatefulWidget {
  const Passcode({super.key});

  @override
  State<Passcode> createState() => _PasscodeState();
}

class _PasscodeState extends State<Passcode> {
  final TextEditingController _phoneController = TextEditingController();
  final List<TextEditingController> _otpControllers = List.generate(4, (index) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (index) => FocusNode());

  bool _isOtpSent = false;

  @override
  void dispose() {
    _phoneController.dispose();
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            children: [
              const SizedBox(height: 10),
              // 1. Illustration
              Container(
                height: 150,
                decoration: BoxDecoration(color: Colors.green.withOpacity(0.1), shape: BoxShape.circle),
                child: const Center(child: Icon(Icons.mark_email_read_outlined, size: 80, color: Colors.green)),
              ),
              const SizedBox(height: 30),

              // 2. Texts
              Text(
                _isOtpSent ? "Enter OTP" : "Verification",
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(
                _isOtpSent
                    ? "Enter the 4-digit code sent to your number"
                    : "We will send you a one-time password on this mobile number",
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey, fontSize: 16),
              ),
              const SizedBox(height: 40),

              // 3. Phone Input (Disabled once OTP is sent)
              AbsorbPointer(
                absorbing: _isOtpSent,
                child: Opacity(
                  opacity: _isOtpSent ? 0.5 : 1.0,
                  child: _buildPhoneInput(),
                ),
              ),

              const SizedBox(height: 30),

              // 4. THE OTP FIELD (Shows only after clicking button)
              if (_isOtpSent) _buildOtpFields(),

              const SizedBox(height: 40),

              // 5. Dynamic Button
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: () {
                    if (!_isOtpSent) {
                      setState(() => _isOtpSent = true);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("OTP Sent!"), backgroundColor: Colors.green),
                      );
                    } else {
                      // Logic to verify OTP
                      print("Verifying OTP...");
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  child: Text(
                    _isOtpSent ? "VERIFY & PROCEED" : "GET OTP",
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              if (_isOtpSent)
                TextButton(
                  onPressed: () => setState(() => _isOtpSent = false),
                  child: const Text("Edit Number?", style: TextStyle(color: Colors.green)),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // --- UI Components ---

  Widget _buildPhoneInput() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15)],
      ),
      child: TextFormField(
        controller: _phoneController,
        keyboardType: TextInputType.phone,
        decoration: const InputDecoration(
          prefixIcon: Icon(Icons.phone_android, color: Colors.green),
          hintText: "Mobile Number",
          border: InputBorder.none,
          contentPadding: EdgeInsets.all(20),
        ),
      ),
    );
  }

  Widget _buildOtpFields() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(4, (index) {
        return SizedBox(
          height: 68,
          width: 64,
          child: TextFormField(
            controller: _otpControllers[index],
            focusNode: _focusNodes[index],
            onChanged: (value) {
              if (value.length == 1 && index < 3) {
                _focusNodes[index + 1].requestFocus();
              }
              if (value.isEmpty && index > 0) {
                _focusNodes[index - 1].requestFocus();
              }
            },
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            inputFormatters: [
              LengthLimitingTextInputFormatter(1) ,
              FilteringTextInputFormatter.digitsOnly,
            ],
            decoration: InputDecoration(
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: const BorderSide(color: Colors.black12),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: const BorderSide(color: Colors.green, width: 2),
              ),
            ),
          ),
        );
      }),
    );
  }
}