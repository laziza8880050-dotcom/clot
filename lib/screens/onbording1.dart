import 'package:clot/const/color/AppColors.dart';
import 'package:clot/screens/Sign_in_passvord.dart';
import 'package:clot/screens/created_acaunt.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';


class Onbording1 extends StatefulWidget {
  const Onbording1({super.key});

  @override
  State<Onbording1> createState() => _Onbording1State();
}

class _Onbording1State extends State<Onbording1> {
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
                "Sign in",
                style: GoogleFonts.poppins(
                  color: AppColors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 32,
                ),
              ),
            ),
            SizedBox(height: 32),
            TextFormField(
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.grey,
                hintText: 'Email Address',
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
                 Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>CreatedAcaunt()),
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
            SizedBox(height: 27),
            Row(
              children: [
                Align(
                  alignment: AlignmentGeometry.topLeft,
                  child: Text(
                    "Dont have an Account ? ",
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
                      MaterialPageRoute(builder: (context) => SignInPassvord()),
                    );
                    
                  },
                  child: Text(
                    " Create One",
                    style: GoogleFonts.poppins(
                      color: AppColors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 72,),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 49),
                backgroundColor: AppColors.grey,
              ),
              onPressed: () {},
              child: Row(
                children: [
                  
          SvgPicture.asset('assets/icons/Apple.svg',color: AppColors.black, height: 20, width: 24,),
          SizedBox(width:59,),
                  
                  Text(
                    'Continue With Apple',
                    style: GoogleFonts.poppins(
                      color: AppColors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12,),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 49),
                backgroundColor: AppColors.grey,
              ),
              onPressed: () {},
              child: Row(
                children: [
                  
         Icon(Icons.facebook_outlined,color: Colors.blue , ),
          SizedBox(width:59,),
                  
                  Text(
                    'Continue With Google',
                    style: GoogleFonts.poppins(
                      color: AppColors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12,),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 49),
                backgroundColor: AppColors.grey,
              ),
              onPressed: () {},
              child: Row(
                children: [
                  
        Icon(Icons.facebook_outlined,color: Colors.blue,),
          SizedBox(width:59,),
                  
                  Text(
                    'Continue With Facebook',
                    style: GoogleFonts.poppins(
                      color: AppColors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}
