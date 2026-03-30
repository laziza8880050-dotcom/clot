import 'package:clot/const/color/AppColors.dart';
import 'package:clot/screens/registr.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Ontritka extends StatefulWidget {
  const Ontritka({super.key});

  @override
  State<Ontritka> createState() => _OntritkaState();
}

class _OntritkaState extends State<Ontritka> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 292),
          Center(
            child: Image.asset(
              'assets/images/image.png',
              height: 150,
              width: 150,
            ),
          ),
          SizedBox(height: 30,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Text('We Sent you an Email to reset  your password.', style: GoogleFonts.poppins(
                    color: AppColors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                  ),),
          ),
          SizedBox(height: 20,),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(60, 49),
                  backgroundColor: AppColors.primary,
                ),
                onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) =>Registr()),
                      );
                },
                child: Text(
                  'Return to Login',
                  style: GoogleFonts.poppins(
                    color: AppColors.whit,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
