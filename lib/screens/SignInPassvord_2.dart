import 'package:clot/const/color/AppColors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Signinpassvord2 extends StatefulWidget {
  const Signinpassvord2({super.key});

  @override
  State<Signinpassvord2> createState() => _Signinpassvord2State();
}

class _Signinpassvord2State extends State<Signinpassvord2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 27),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 122),
            Align(
              alignment: AlignmentGeometry.topLeft,
              child: Text(
                "Forgot Password",
                style: GoogleFonts.poppins(
                  color: AppColors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 32,
                ),
              ),
            ),
            SizedBox(height: 32),
            TextFormField(
              keyboardType: TextInputType.number,
              
              decoration: InputDecoration(
                
                filled: true,
                fillColor: AppColors.grey,
                hintText: 'Enter Email address',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  
                ),
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 49),
                backgroundColor: AppColors.primary,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                'Continue',
                style: GoogleFonts.poppins(
                  color: AppColors.whit,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            SizedBox(height: 27),
          
          ],
        ),
      ),
    );
  }
}