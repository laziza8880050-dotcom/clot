import 'dart:typed_data';

import 'package:clot/const/color/AppColors.dart';
import 'package:clot/const/mock/mock_data.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';

class Shorts extends StatefulWidget {
  const Shorts({super.key});

  @override
  State<Shorts> createState() => _ShortsState();
  
}

class _ShortsState extends State<Shorts> {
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
      body: Column(
        children: [
          SizedBox(height: 50,),
        Align(alignment: AlignmentGeometry.topLeft,
          child: InkWell(onTap: () {
            Navigator.pop(context);
          },
            child: Icon(Icons.arrow_back))),
           Expanded(
              child: GridView.builder(
                itemCount: sorti.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.67,
                  mainAxisSpacing: 4,
                ),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.grey,
                        borderRadius: BorderRadius.circular(20)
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
                                    sorti[index].images,
                                     fit: BoxFit.cover,
                                 
                                    
                                  
                                   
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
                            saveImageNetwork(url:  sorti[index].images, index:  index);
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
                            sorti[index].name,
                              style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.bold),
                            ),
                          ),
                       
                          SizedBox(height: 2),
                        
                           Row(
                             children: [
                               Align(
                                alignment: AlignmentGeometry.topLeft,
                                child: Text(
                               sorti[index].price,
                                  style: GoogleFonts.inter(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                   
                                    color: AppColors.black,
                                  ),
                                ),
                                                         ),
                                                         SizedBox( width: 30,),
                          Align(
                            alignment: AlignmentGeometry.topLeft,
                            child: Text(
                          sorti[index].oldPrice,
                              style: GoogleFonts.inter(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                               
                                color: AppColors.black1,
                                decoration: TextDecoration.lineThrough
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
    );
  }
}