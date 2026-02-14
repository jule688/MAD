import 'package:flutter/material.dart';
import 'my_data.dart';
import 'change.dart';
import 'drawer.dart';
import 'about.dart';
import 'viewscreen.dart';
import 'article.dart';

class HomePage extends StatefulWidget {
  final MyData user;

  const HomePage({super.key, required this.user});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late MyData currentUser;
  int index = 0;
  String title = 'Home';
  late List<Widget> drawerlist;

  @override
  void initState() {
    super.initState();
    currentUser = widget.user;

    drawerlist = [
  ViewAppointPage(user: currentUser),
  ChangeProfilePage(
    user: currentUser,
    onSave: (updatedUser) {
      setState(() {
        currentUser = updatedUser;
        index = 0; 
        title = 'Home';
      });
    },
  ),
  ArticlePage(user: currentUser),
  AboutPage(user: currentUser),
];
  }

  void handleDrawerTap(BuildContext context, int i, String txt) {
    Navigator.pop(context); 

    if (txt == 'Login') {

      Navigator.pop(context, currentUser);
    }


    setState(() {
      index = i;
      title = txt;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 248, 237, 255),
      appBar: AppBar(
        backgroundColor: const  Color.fromARGB(255, 209, 105, 227),
        title: Text(title),
      ),
      body: drawerlist[index],
      drawer: MyDrawer(
        user: currentUser,
        onTap: handleDrawerTap,
      ),
    );
  }
}
