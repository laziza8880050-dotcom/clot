import 'package:clot/const/color/AppColors.dart';
import 'package:clot/screens/home_screen.dart';
import 'package:clot/service/get_storage_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Registr extends StatefulWidget {
  const Registr({super.key});

  @override
  State<Registr> createState() => _RegistrState();
}

class _RegistrState extends State<Registr> {
  String genter = "";
  List<String> age = ['0-18', '19-30', '30-50'];
  String tanlangan ='0-18';
  @override
  void initState() {
    super.initState();
    print('FROM cache ${GetStorageService.readData(' genter') ?? ''}');
    print('FROM cache ${GetStorageService.readData(' age') ?? ''}');
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 161),
            Text(
              'Tell us About yourself',
              style: GoogleFonts.poppins(
                color: AppColors.black,
                fontWeight: FontWeight.bold,
                fontSize: 32,
              ),
            ),
            SizedBox(height: 49),
            Text(
              'Who do you shop for ?',
              style: GoogleFonts.poppins(
                color: AppColors.black,
                fontWeight: FontWeight.w500,
                fontSize: 17,
              ),
            ),

            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      genter = 'Man';
                      setState(() {});
                    },
                    child: OziWidjet(text: 'Man', isActive: genter == 'Man'),
                  ),
                ),
                SizedBox(height: 24),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      genter = 'Women';
                      setState(() {});
                    },
                    child: OziWidjet(
                      text: 'Women',
                      isActive: genter == 'Women',
                    ),
                  ),
                ),
              ],
            ),
             SizedBox(height: 89,),
            Text(
              'How old are you',
              style: GoogleFonts.poppins(
                color: AppColors.black,
                fontWeight: FontWeight.w500,
                fontSize: 17,
              ),
            ),
           
            Container(
              width: double.infinity,
              decoration: BoxDecoration(color: AppColors.grey, borderRadius: BorderRadius.circular(100)),
              child: Center(
                child: DropdownButton(
                  items: List.generate(
                    age.length,
                    (i) => DropdownMenuItem(child: Text(age[i]), value: tanlangan,),
                  ),
                  onChanged: (v){
                    tanlangan =v!;
                    setState(() {
                      
                    });
                  },
                ),
              ),
            ),
            Spacer(),
              ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 49),
                backgroundColor: AppColors.primary,
              ),
              onPressed: ()async {
                await GetStorageService.writeToCahe(key: 'genter', data: genter);
                await GetStorageService.writeToCahe(key: 'age', data: age);
                
                Navigator.push(context, MaterialPageRoute(builder:  (context) =>HomeScreen()));
              },
              child: Text(
                'finish',
                style: GoogleFonts.poppins(
                  color: AppColors.whit,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            SizedBox(height: 20,)
          ],
        ),
      ),
    );
  }
}

class OziWidjet extends StatelessWidget {
  const OziWidjet({super.key, required this.text, required this.isActive});
  final String text;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      height: 52,
      decoration: BoxDecoration(
        color: isActive == true ? AppColors.primary : AppColors.grey,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isActive == true ? AppColors.whit : AppColors.black,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
