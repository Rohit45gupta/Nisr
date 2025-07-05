import 'package:email_otp/email_otp.dart';
import 'package:flutter/material.dart';

void main() {
  // Configure the EmailOTP with app-specific details
  EmailOTP.config(
    appName: 'MyApp', // Your app name
    otpType: OTPType.numeric, // OTP type (numeric)
    emailTheme: EmailTheme.v1, // Email template theme
  );

  // Set the SMTP settings for Gmail
  EmailOTP.setSMTP(
    host: 'smtp.gmail.com', // Gmail SMTP host
    emailPort: EmailPort.port587, // Port for TLS
    secureType: SecureType.tls, // Secure type
    username: 'himanshukumar68327@gmail.com', // Your Gmail address
    password: '<Your-App-Password>', // 16-digit App Password from Gmail
  );

  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    ),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Controllers for email and OTP input fields
    TextEditingController emailController = TextEditingController();
    TextEditingController otpController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Email OTP Verification')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            const Text(
              'Enter your email to receive an OTP:',
              style: TextStyle(fontSize: 16),
            ),
            TextFormField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'Email Address',
                hintText: 'Enter your email',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                if (emailController.text.isNotEmpty) {
                  bool isOTPSent =
                  await EmailOTP.sendOTP(email: emailController.text);
                  if (isOTPSent) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("OTP has been sent!")),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Failed to send OTP")),
                    );
                  }
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Please enter an email")),
                  );
                }
              },
              child: const Text('Send OTP'),
            ),
            const SizedBox(height: 20),
            const Text(
              'Enter the OTP you received:',
              style: TextStyle(fontSize: 16),
            ),
            TextFormField(
              controller: otpController,
              decoration: const InputDecoration(
                labelText: 'OTP',
                hintText: 'Enter OTP',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (otpController.text.isNotEmpty) {
                  bool isVerified =
                  EmailOTP.verifyOTP(otp: otpController.text);
                  if (isVerified) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("OTP Verified Successfully!")),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Invalid OTP! Try again.")),
                    );
                  }
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Please enter the OTP")),
                  );
                }
              },
              child: const Text('Verify OTP'),
            ),
          ],
        ),
      ),
    );
  }
}
