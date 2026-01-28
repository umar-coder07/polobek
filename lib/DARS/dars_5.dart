import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Dars5 extends StatefulWidget {
  const Dars5({super.key});

  @override
  State<Dars5> createState() => _FlutterCoursePageState();
}

class _FlutterCoursePageState extends State<Dars5> {
  int selectedTab = 0;
  final List<String> tabs = ["1-module", "2-module", "3-module", "4-module"];
  final List<String> lessons = [
    "Lorem ipsum dolor sit amet",
    "Lorem ipsum dolor sit",
    "Lorem ipsum dolor sit amet",
    "Lorem ipsum dolor",
    "Lorem ipsum dolor sit",
    "Lorem ipsum dolor sit"
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter"),
        leading: const BackButton(color: Colors.black),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: List.generate(tabs.length, (index) {
                return GestureDetector(
                  onTap: () => setState(() => selectedTab = index),
                  child: Container(
                    margin: const EdgeInsets.only(right: 10),
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 15),
                    decoration: BoxDecoration(
                      color: selectedTab == index ? Colors.green : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      tabs[index],
                      style: TextStyle(
                        color: selectedTab == index ? Colors.white : Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: lessons.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(lessons[index]),
                      trailing: const Icon(Icons.add),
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
