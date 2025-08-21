import 'package:flutter/material.dart';
import 'package:tugas_13flutter/model/pertanyaan.dart';
import 'package:tugas_13flutter/sqflite/db_helper.dart';
import 'package:tugas_13flutter/widget/input.dart';

class Review1 extends StatefulWidget {
  const Review1({super.key});
  @override
  State<Review1> createState() => _Review1State();
}

class _Review1State extends State<Review1> {
  List<Question1> question = [];
  @override
  void initState() {
    super.initState();
    getQuestion();
  }

  final TextEditingController pertanyaanController = TextEditingController();
  final TextEditingController jawabanController = TextEditingController();

  Future<void> getQuestion() async {
    final dataQuestion = await DbHelper.getAllQuestion();
    print(dataQuestion);
    setState(() {
      question = dataQuestion;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      backgroundColor: const Color(0xFFFF7EB6),
        title: Text("Flashcard App", style: TextStyle(color: const Color.fromARGB(255, 213, 213, 213), fontWeight: FontWeight.bold)),
        centerTitle: false,
        // leading: Icon(Icons.arrow_back_ios),
      ), 
      body: SafeArea(
        child: SingleChildScrollView(
          // child: Container(
          //   width: double.infinity,
          //   height: double.infinity,
          //   decoration: BoxDecoration(
          //     image: DecorationImage(
          //       image: AssetImage("assets/images/background toy.jfif"),
          //       fit: BoxFit.contain,
          //     ),
          //   ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: question.length,
                    itemBuilder: (BuildContext context, int index) {
                      final dataquestion = question[index];
                      return Card1(
                        data: dataquestion,
                        onEdit: () {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: Text("Edit Data"),
                              content: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  TextFormField(
                                    controller: pertanyaanController
                                      ..text = dataquestion.pertanyaan,
                                    decoration: InputDecoration(
                                      hintText: "Pertanyaan",
                                    ),
                                  ),
                                  SizedBox(height: 12),
                                  TextFormField(
                                    controller: jawabanController
                                      ..text = dataquestion.jawaban,
                                    decoration: InputDecoration(
                                      hintText: "Jawaban",
                                    ),
                                  ),
                                ],
                              ),
                              actions: [
                                ElevatedButton(
                                  onPressed: () {
                                    final updatequestion = Question1(
                                      id: dataquestion.id!,
                                      pertanyaan: pertanyaanController.text,
                                      jawaban: jawabanController.text,
                                    );
                                    DbHelper.updateQuestion(updatequestion);
                                    getQuestion();
                                    Navigator.pop(context);
                                  },
                                  child: Text("OK", style: TextStyle(color: const Color(0xFFFF7EB6),),),
                                ),
                                ElevatedButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: Text("Back"),
                                ),
                              ],
                            ),
                          );
                        },
                        onDelete: () {
                          DbHelper.deleteQuestion(dataquestion.id!);
                          getQuestion();
                        },
                      );
                      
                    },
                    
                  ),
                ),
              ],
            ),
          ),
        ),
      
    );
  }
}
