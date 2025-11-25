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
                                        begin: Aligment.topCenter,
                                        end: Alingment.center,
                                        color: [
                                          color.blue,
                                          color.blueAccent
                                        ],
                                      ) // LinearGradient
                                    ), // BoxDecoration
                                    child: const Icon(
                                      Icons.camera_alt_outlined,
                                      color: Color.white,
                                      size: 35,
                                    ), // Icon
                                  ), //Container
                                }, // GestureDecoration
                              ),, //Flexible 
                              const Text(
                                'kamera',
                              ), // Text
                            ),
                          ], // Coloumn
                        ),
                      } // Row
                    ) // Container 
                  ); // Padding 
                )
              }
            )
          }
        )
      }
    )
  )
child: Container(
  margin: const EdgeInsets.all(20),
  width: size.width,
  height: 250,
  child: DottedBorder(
    borderType: borderType.RRect,
    radius: const Color(0xFFSASASA)
    strokeWidth: 1,
    dashPattern: const [5, 5],
    child: SizedBox.expand(
      child: FittedBox(
        child: Image.file != null
        ? image.file(fille(image.file!.path),
        fit: boxFit.cover) // Image.File 
        : const Icon(
          Icons.image_outlined,
          color: color(0xFFSASASA),
        ), // Icon
      ), FittedBox
    ), SizedBox.expand
  ), // DottedBorder
), // Container
}, // GestureDetector
Container(
  margin: const EdgeInsets.symmetric(horizontal: 20),
  child: TextField(
    controller: TextEditingController,
    onChanged: (text) {
      setState(() {});
    },
    decoration: InputDecoration(
      suffixIcon: TextEditingController.text.isEmpty
      ? IconButton(icon,
      onPressed: () {
        TextEditingController.clear();
        visibleSP = lse;
        iamgeFile = null;
        setState((){};
        )
      },
      icon: const Icon(icon.cancel, color: color.red)) // 
      : null, 
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: color: Color.amber,
        width: 1
      ), // BorderSide
      borderRadius: BorderRadius.circular(15),
  ), // outlineinputborder
  enabledBorder: OutlineInputBorder(
    borderSide: const BorderSide(color: color (0xFFSASASA), width: 1),
    borderRadius: BorderRadius(15), 
  ), // outlineinputborder
  labelText: 'Enter your request here' ,
  labelStyle:  const TextStyle(color: color.black)
), // inputdecoration
  ), // textfiled
), // container
padding(
  padding: const EdgeInsets.all(20),
  child: elevatedBotton(
    style: elevatedBotton.styleFrom(
      backgroundColor: const color(0xFFSASASA),
      shape: const StadiumBorder()
    ), 
    onPressed: () {
      if (TextEditingController.text.isEmpty || imageFile -- null) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Row(
            children: [
           icon (
            icons.error_outline,
             color: color.white,
           ), // icon
           SizedBox(width: 10),
           Expanded(
            child: Text(
              'ups! keyword dan gambar tidak boleh kosong' ,
              style: textstyle(
                color: color.white,
                fontFamily: 'Chirp' ) // textstyle
              ), // text
            ), // expanded
           ),
          )
        ), // Row 
        backgroundColor: Color.red,
        shape: StadiumBorder(),
        behavior: snackBehaviour.floating,
      }, // SnackBar
    } 
    else {
      visibleSP = true;
      GenerativeModel model = GenerativeModel(
        model: 'gemini-1.5-flash-latest', apiKey: API_KEY); //GenerativeAModel
        model.generateconten([
          content.multi([
            textPart(textEditingController.text),
            if (imageFile != null)
            datapart('image/jpeg',
            file(imagaeFile!.path).readAsBytesSync();
            ) // DataPart
          ]), 
        ]).then ((value)) => setState(( {
          strAnswer = Value.text.toString();
        }); 
      )
    }, 
    child: const Text('Send'),
  ), // ElevatedButton
), // Padding
Visibility(
  visible: visibleSO,
  child: padding(
    padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
    child: Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: const color(0xFFSASASA)),
        borderRadius: const BorderRadius.all(Radius.circular(15))
      ), // BoxDecoration
      child: MarkDownBody(data: strAnswer),
     ), // Container
  ) // Padding
) //Visibility
//get from gallery
getfromgallery() async {
  final pickedFile = await imagePicker.pickerImage(soucer: ImageSource.gallery);
  if (pickedFile != null ) {
    setState(( {
      ImgeFile = File(pickedFile.path);
    }); 
  }
}