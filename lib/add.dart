import 'package:flutter/material.dart';
import 'med.dart';
import 'appt.dart';

class AddPage extends StatefulWidget {
  const AddPage({super.key});

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2, 
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 248, 237, 255),
        appBar: AppBar(
          backgroundColor: const  Color.fromARGB(255, 209, 105, 227),
          title: const Text('Add to schedule'),
          bottom: const TabBar(
            tabs: [
              Tab(
                icon: Icon(Icons.medication, color: Colors.white),
              ),
              Tab(
                icon: Icon(Icons.calendar_month, color: Colors.white),
              ),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            MedPage(),
            ApptPage(),
          ],
        ),
      ),
    );
  }
}