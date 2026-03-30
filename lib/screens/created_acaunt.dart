import 'package:clot/const/color/AppColors.dart';
import 'package:clot/screens/Forgot%20Password.dart';
import 'package:clot/screens/SignInPassvord_2.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CreatedAcaunt extends StatefulWidget {
  const CreatedAcaunt({super.key});

  @override
  State<CreatedAcaunt> createState() => _CreatedAcauntState();
}

class _CreatedAcauntState extends State<CreatedAcaunt> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
         body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 27),
        child: Column(
          
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox( height: 50,),
            
            Align(
              alignment: AlignmentGeometry.topLeft,
              child: Text(
                "Create Account",
                style: GoogleFonts.bokor(
                  color: AppColors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 32,
                ),
              ),
            ),
            SizedBox(height:32,),
             TextFormField(
              keyboardType: TextInputType.name,
              
              decoration: InputDecoration(
                
                filled: true,
                fillColor: AppColors.grey,
                hintText: 'Firstnam',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
               
              ),
            ),
            SizedBox( height: 16,),
           
             TextFormField(
              keyboardType: TextInputType.name,
              
              decoration: InputDecoration(
                
                filled: true,
                fillColor: AppColors.grey,
                hintText: 'Lastname',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
               
              ),
            ),
            SizedBox(height: 16,),
             TextFormField(
              keyboardType: TextInputType.name,
              
              decoration: InputDecoration(
                
                filled: true,
                fillColor: AppColors.grey,
                hintText: 'Email Address',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
               
              ),
            ),
            SizedBox(height: 16,),
             TextFormField(
              keyboardType: TextInputType.number,
              
              decoration: InputDecoration(
                
                filled: true,
                fillColor: AppColors.grey,
                hintText: 'Password',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10))
               
              ),
            ),
            SizedBox( height: 40,),
             ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 49),
                backgroundColor: AppColors.primary,
              ),
              onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>Forgotpassword()),
                    );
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
            SizedBox(height: 40,),
            Row(
              children: [
                Align(
                  alignment: AlignmentGeometry.topLeft,
                  child: Text(
                    "Forgot Password ? ",
                    style: GoogleFonts.poppins(
                      color: AppColors.black,

                      fontSize: 12,
                    ),
                  ),
                ),
                SizedBox(width: 1),
                InkWell(
                  onTap: () {
                     Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Signinpassvord2()),
                    );
                    
                  },
                  child: Text(
                    " Reset",
                    style: GoogleFonts.poppins(
                      color: AppColors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}