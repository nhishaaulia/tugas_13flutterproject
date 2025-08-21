import 'package:flutter/material.dart';
import 'package:tugas_13flutter/model/pertanyaan.dart';
import 'package:tugas_13flutter/sqflite/db_helper.dart';

class Tambah1 extends StatefulWidget {
  const Tambah1({super.key});

  @override
  State<Tambah1> createState() => _Tambah1State();
}

class _Tambah1State extends State<Tambah1> {
  final TextEditingController pertanyaanController = TextEditingController();
  final TextEditingController jawabanController = TextEditingController();
  bool isLoading = false;
  // List<Question1> pertanyaan = [];
  @override
  // void initState() {
  //   super.initState();
  //   getQuestion();
  // }
  // Future<void> getQuestion() async {
  //   final datapertanyaan = await DbHelper.getAllQuestion();
  //   print(datapertanyaan);
  //   setState(() {
  //     pertanyaan = datapertanyaan;
  //   });
  // }
  // final TextEditingController _jawabanController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    void registerQuestion() async {
      isLoading = true;
      setState(() {});
      final pertanyaan = pertanyaanController.text.trim();
      final jawaban = jawabanController.text.trim();

      if (pertanyaan.isEmpty || jawaban.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Question and answer cannot be empty"),
          ),
        );
        isLoading = false;
        return;
      }
      final question = Question1(pertanyaan: pertanyaan, jawaban: jawaban);
      await DbHelper.registerQuestion(question);
      Future.delayed(const Duration(seconds: 1)).then((value) {
        isLoading = false;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Sucessfully registered the question")));
      });
      setState(() {});
      isLoading = false;
    }

    return Scaffold(
      appBar: AppBar(
      backgroundColor: const Color(0xFFFF7EB6),
        title: Text("Flashcard App", style: TextStyle(color: const Color.fromARGB(255, 213, 213, 213), fontWeight: FontWeight.bold)),
        centerTitle: false,
      ),
      
      body: SingleChildScrollView(
            child: Column(
              children: [
         SizedBox(height: 150),   
                Center(
                  child: Text(
                    "Write your questions here ^^",
                    style: TextStyle(
                      fontSize: 23,
                      color: const Color(0xFFFF7EB6),
                      fontWeight: FontWeight.bold,
                      // fontFamily: "Gilroy",
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 252, 150, 194),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Text(
                        //   "わたし",
                        //   style: TextStyle(
                        //     fontSize: 40,
                        //     fontWeight: FontWeight.bold,
                        //     color: Colors.white,
                        //   ),
                        // ),
                        const SizedBox(height: 20),
                        TextFormField(
                          controller: pertanyaanController,
                          decoration: InputDecoration(
                            hintText: "Insert questions...",
                            filled: true,
                            fillColor: Colors.white.withOpacity(0.9),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: const Color.fromARGB(255, 255, 134, 206),
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                        SizedBox(height: 20),
                        TextFormField(
                          controller: jawabanController,
                          decoration: InputDecoration(
                            hintText: "Answer...",
                            filled: true,
                            fillColor: Colors.white.withOpacity(0.9),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: const Color.fromARGB(255, 255, 134, 206),
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            registerQuestion();
                          },
                          child: Text("Save", style: TextStyle(color: const Color(0xFFFF7EB6),),),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        
      
    );
  }
}
