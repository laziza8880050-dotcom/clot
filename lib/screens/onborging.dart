import 'package:clot/const/color/AppColors.dart';
import 'package:clot/screens/onbording1.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Onborging extends StatefulWidget {
  const Onborging({super.key});

  @override
  State<Onborging> createState() => _OnborgingState();
}

class _OnborgingState extends State<Onborging> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: InkWell(
              onTap: () {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Onbording1()));
              },
              child: Text(
                'Clot',
                style: GoogleFonts.poppins(
                  color: AppColors.whit,
                  fontWeight: FontWeight.bold,
                  fontSize: 80,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
