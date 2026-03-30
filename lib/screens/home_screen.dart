import 'dart:typed_data';

import 'package:clot/const/color/AppColors.dart';
import 'package:clot/const/mock/mock_data.dart';
import 'package:clot/screens/categoriya.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isLoading = false;
  Future<void> saveImageNetwork({required String url, required int index}) async {
    try {
      final pickImages = await Dio().get(
        url,
        options: Options(responseType: ResponseType.bytes),
      );
      await ImageGallerySaverPlus.saveImage(
        Uint8List.fromList(pickImages.data),
        quality: 100,
        name: '${DateTime.now()}',
      );
      isLoading = false;
      setState(() {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Rasim gallereyaga qoshildi'),
            backgroundColor: Colors.green,
          ),
        );
        
      });
      
    } catch (e, stack) {
      isLoading = false;
      setState(() {
        
      });
      print('Error $e $stack');
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:  Text('Error chiqdi hatto'),
      backgroundColor: Colors.red,));

    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            SizedBox(height: 80),
            TextFormField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                suffixIcon: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.search),
                  focusColor: AppColors.grey,
                ),

                filled: true,
                hintText: 'Search',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
            ),
            SizedBox(height: 24),
            Row(
              children: [
                Align(
                  alignment: AlignmentGeometry.topLeft,
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Categoriya()),
                      );
                    },
                    child: Text(
                      'Categories',
                      style: GoogleFonts.poppins(
                        color: AppColors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                Spacer(),
                Text(
                  ' See all',
                  style: GoogleFonts.poppins(
                    color: AppColors.black,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            SizedBox(height: 5),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Categoriya()),
                );
              },
              child: Image.asset('assets/images/odejda.png'),
            ),

            SizedBox(height: 24),
            Row(
              children: [
                Text(
                  'Top Selling',
                  style: GoogleFonts.poppins(
                    color: AppColors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Spacer(),
                Text(
                  ' See all',
                  style: GoogleFonts.poppins(
                    color: AppColors.black,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            Expanded(
              child: GridView.builder(
                itemCount: kiym.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.67,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.grey,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          AspectRatio(
                            aspectRatio: 1,
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(16),
                                bottom: Radius.circular(16),
                              ),
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  Image.network(
                                    kiym[index].images,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) => Text('No image'),
                                  ),
                                  Positioned(
                                    top: 8,
                                    right: 8,
                                    child: CircleAvatar(
                                      radius: 15,
                                      backgroundColor: AppColors.grey,
                                      child: Icon(
                                        Icons.favorite,
                                        size: 15,
                                        color: Colors.red,
                                      ),
                                    ),
                                  ),
                                  Positioned
                                  ( 
                                    top: 3,
                                    left: 2,
                                    child:   IconButton(onPressed: (){
                            saveImageNetwork(url:  kiym[index].images, index:  index);
                          }, icon:  isLoading == true
                          ? CupertinoActivityIndicator()
                          : Icon(Icons.save,  size: 20, color: Colors.grey,),),)
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 3),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 3,
                              vertical: 3,
                            ),
                            child: Text(
                              kiym[index].name,
                              style: GoogleFonts.inter(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          

                          SizedBox(height: 2),

                          Row(
                            children: [
                              Align(
                                alignment: AlignmentGeometry.topLeft,
                                child: Text(
                                  kiym[index].price,
                                  style: GoogleFonts.inter(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,

                                    color: AppColors.black,
                                  ),
                                ),
                              ),
                              SizedBox(width: 30),
                              Align(
                                alignment: AlignmentGeometry.topLeft,
                                child: Text(
                                  kiym[index].oldPrice,
                                  style: GoogleFonts.inter(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,

                                    color: AppColors.black1,
                                    decoration: TextDecoration.lineThrough,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
