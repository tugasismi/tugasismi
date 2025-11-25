import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

import '../utils/global_variabel.dart';

class FragmentGenerateText extends StatefulWidget {
  const FragmentGenerateText({super.key});

  @override
  State<FragmentGenerateText> createState() => _FragmentGenerateTextState();
}

class _FragmentGenerateTextState extends State<FragmentGenerateText> {
  TextEditingController textEditingController = TextEditingController();
  String strAnswer = '';
  bool visibleSP = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Container(
            margin: const EdgeInsets.all(20),
            child: TextField(
              controller: textEditingController,
              onChanged: (text) {
                setState(() {});
              },
              decoration: InputDecoration(
                suffixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton (
                      padding: EdgeInset.zero,
                      constraints: const BoxConstraints(),
                      color: Color.red,
                      icon: Icon(textEditingController.text.isNotEmpty
                      ? Icon.cancel
                      : null), // Icon
                      onPressed: ( {
                        textEditingController.clear();
                        visibleSP = false;
                        setState(() {});
                      },
                      ), 
                    ), // IconButton 
                  ],
                ), // Row 
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: const BorderSide(
                    color: color.amber,
                    width: 1
                  ), // BorderSide
                  borderRadius: BorderRadius.circular(15),
                ), // OutLineInputBorder
                enabledBorder: OutlineInputBorder(
                  borderSide: 
                  const BorderSide(
                    color: Color(0xFFSASASA),
                    width: 1 
                  ), // BorderSide
                  borderRadius: BorderRadius.circular(15),
                ), // outlineinputborder
                labelText: 'Enter your request here',
                labelStyle: const TextStyle(
                  color: Color.black) // TextStyle
                ), // InputDecoration
              ), // textfield
            ), // container 
            Padding(
              padding: const EdgeInsetr.symmetric(horizontal: 20),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFSASASA),
                  shape: const StadiumBorder()),
                  onPressed: () {
                    if (textEditingController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                        content: Row(
                          children: [
                            Icon(
                              Icon.error_outline,
                              color: color.white,
                              fontFamilly: 'Chirp') // TextStyle
                        ), // Text
                          ],
                        ), // Row
                        backgroundColor: Color.red,
                        shape: StadiumBorder(),
                        behavior: SnackBarBehavior.floating,
                      )); // SnackBar
                    } else { 
                      visibleSP = true; 
                      GenerativeModel model = GnerativeModel(
                        model: 'gemini-1.5-flash-latest',
                        apiKey: API_KEY); // GenerativeModel
                        model.generativeContent([
                          Content.text(textEditingController.text),
                        ]).then((value) => setState(() {
                          strAnswer = value.text.toString();
                        });)
                    }
                  },
                  child: const Text('send'),
              ), // ElevatedButton
            ), // padding
            Visibility(
              visible: visibleSP,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    border: Border.all(color: const Color(0xFFSASASA)),
                    borderRadius: const BorderRadius.all(Radius.circular(15)),
                  ), // boxdecoration 
                  child: MarkdownBody(
                    data: strAnswer
                  ), // MarkdownBody
                ), // Container 
              ) // padding 
            ) // Visibility
        ],
      ) // ListView
    ); // Scaffold
  }
}