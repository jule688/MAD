import 'package:flutter/material.dart';
import 'my_data.dart';

class ChangeProfilePage extends StatefulWidget {
  final MyData user;
  final Function(MyData) onSave;

  const ChangeProfilePage({super.key, required this.user, required this.onSave});

  @override
  State<ChangeProfilePage> createState() => _ChangeProfilePageState();
}

class _ChangeProfilePageState extends State<ChangeProfilePage> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _pwdController;
  late String _currentImage;

  final List<String> _presetImages = [
    'images/guest.jpg',
    'images/superhero.jpg',
    'images/flower.jpg',
    'images/moon.jpg',
    'images/cat.jpg',
  ];


  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.user.name);
    _emailController = TextEditingController(text: widget.user.email);
    _pwdController = TextEditingController(text: widget.user.pwd);
    _currentImage = widget.user.img;
  }
  void _switchImage() {
    setState(() {
      int currentIndex = _presetImages.indexOf(_currentImage);
      int nextIndex = (currentIndex + 1) % _presetImages.length;
      _currentImage = _presetImages[nextIndex];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:const Color.fromARGB(255, 248, 237, 255),
      
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage(_currentImage),
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: _switchImage,
                icon: const Icon(Icons.image),
                label: const Text("Switch Image"),
                style: ElevatedButton.styleFrom(
    padding: const EdgeInsets.only(left: 20, right: 20),
    backgroundColor: const  Color.fromARGB(255, 209, 105, 227),
    foregroundColor: Colors.white,
    elevation: 5,
  ),
              ),
              const SizedBox(height: 12),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Name',
                labelStyle: TextStyle(
                    color: Color.fromARGB(255, 255, 167, 246),
                  ),
                  floatingLabelStyle: TextStyle(
                    color: Color.fromARGB(255, 209, 105, 227),
                  ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 255, 167, 246),
                  )
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 209, 105, 227),
                  )
                )
            ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                labelStyle: TextStyle(
                    color: Color.fromARGB(255, 255, 167, 246),
                  ),
                  floatingLabelStyle: TextStyle(
                    color: Color.fromARGB(255, 209, 105, 227),
                  ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 255, 167, 246),
                  )
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 209, 105, 227),
                  )
                )
            ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _pwdController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                labelStyle: TextStyle(
                    color: Color.fromARGB(255, 255, 167, 246),
                  ),
                  floatingLabelStyle: TextStyle(
                    color: Color.fromARGB(255, 209, 105, 227),
                  ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 255, 167, 246),
                  )
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color.fromARGB(255, 209, 105, 227),
                  )
                )
            ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
    final updatedUser = MyData(
      _nameController.text,
      _emailController.text,
      _pwdController.text,
      _currentImage,

    );

    widget.onSave(updatedUser);
       
  },
  style: ElevatedButton.styleFrom(
    padding: const EdgeInsets.only(left: 20, right: 20),
    backgroundColor: const  Color.fromARGB(255, 209, 105, 227),
    foregroundColor: Colors.white,
    elevation: 5,
  ),
              child: const Text('SAVE CHANGES'),
            ),
          ],
        ),
      ),
      ),
    );
  }
}