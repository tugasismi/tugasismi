import 'dart: io';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/markdowm/flutter_markdown.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:image_picker/image_picker.dart';
import '../utils/global_variabel.dart';

class FragmentGenerateImage extends StatefulWidget {
  const FragmentGenerateImage({super.key});
  
  @override
  State<FragmentGenerateImage> createState() => FragmentGenerateImage();
}

class _FragmentGenerateTextState extends State<FragmentGenerateImage> {
  TextEditingController textEditingController = TextEditingController();
  string strAnswer = '';
  bool visibleSP = false;
  File? imageFile;
  final imagePicker = ImagePicker();

  @override
  Widget Build (BuildContext context);
  size size = MediaQuery.sizeOf(context);

  return Scaffold(
    resizeToAvoidBottomInset: false,
    body: listview(
      children: {
        GestureDetector(
          oTap: () {
            showModalBottomSheet(
              backgroundColor: color.transparent,
              context: context,
              builder: (BuildContext) {
                return padding(
                  padding: const EdgeInsets.only(bottom: 40, left: 20, right: 20),
                  child: container(
                    decoration: const boxdecoration(
                      color: color.white,
                      BorderRadius: BorderRadius.all(Radius.circular(30))
                    ), // boxdecoration
                    height: 150,
                    child: row(
                      MainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children:{
                        column(
                          MainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: {
                            Flexible(
                              child: GestureDetector(
                                onTap: (){
                                  getfromgallery();
                                  navigator.pop(context);
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(20),
                                  decoration: const BoxDecoration(
                                    borderRadius: 
                                    BorderRadius.all(
                                      Radius.circular(200)
                                    ), // borderradius.all
                                    gradient: LinearGradient(
                                      begin: AlignmentGeometry.topCenter,
                                      colors: [
                                        Color.red,
                                        color.redAccent
                                      ],
                                    ) // lineargradient
                                  ), // boxdecoration 
                                  child: const icon(
                                    Icons.image_search_outlined,
                                    color: color.white,
                                    size: 35,
                                  ), // ico
                                ), // container 
                              ), // gesturedetector
                            ), // Flexible
                            const text(
                              'galeri',
                            ), // text 
                          }
                        ), // column
                        column (
                          MainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Flexible(
                              child: GestureDetector(
                                onTap: () {
                                  getfromcamera(;
                                  navigator.pop(context);
                                  ),
                                  child: container(
                                    padding: const edgeinsert.all(20),
                                    decoration: const BoxDecoration(
                                      borderRadius:
                                      borderraddius.all(
                                        radius.circular(200)
                                      ), // borderradius.all
                                      gradient: LinearGradient(
                                      )
                                    )
                                  )
                                }
                              ),
                            )
                          ]
                        )
                      }
                    )
                  )
                )
              }
            )
          }
        )
      }
    )
  )
}