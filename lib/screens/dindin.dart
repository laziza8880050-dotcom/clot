import 'package:clot/const/color/AppColors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class Dindin extends StatefulWidget {
  const Dindin({super.key});

  @override
  State<Dindin> createState() => _DindinState();
}

class _DindinState extends State<Dindin> {
  List<String> texst = [
    'Gilbert, you placed and order check your \n order history for full details',
    'Gilbert, Thank you for shopping with us we  \nhave canceled order #24568.',
    'Gilbert, your Order #24568 has been \n confirmed check  your order history for \n full details',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: texst.isEmpty
          ? Column(
              children: [
                SizedBox(height: 50),
                Center(
                  child: Text(
                    'Notifications',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(height: 204),
                Image.asset(
                  'assets/images/dindin.png',
                  height: 230,
                  width: 342,
                ),
              ],
            )
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  SizedBox(height: 50),
                  Center(
                    child: Text(
                      'Notifications',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),  
                  ),
                  Column(
                    children: List.generate(
                      texst.length,
                      (i) => Dismissible(
                        key: UniqueKey(),
                        onDismissed: (direction) {
                          texst.removeAt(i);
                          setState(() {});
                        },
                        child: Container(
                          margin: EdgeInsets.only(top: 10),
                          height: 72,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: AppColors.grey,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Row(
                              children: [
                                SvgPicture.asset(
                                  'assets/icons/col.svg',
                                  color: AppColors.black,
                                ),
                                SizedBox(width: 21),
                                Text(
                                  texst[i],
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
