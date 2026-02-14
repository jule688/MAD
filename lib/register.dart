import 'package:flutter/material.dart';
import 'my_data.dart';


class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});
  @override
  State<RegisterPage> createState() => _RegisterPageState();

}
class _RegisterPageState extends State<RegisterPage>{
  
    final TextEditingController _emailController = TextEditingController();
    final TextEditingController _nameController = TextEditingController();
    final TextEditingController _pwdController = TextEditingController();
      
    @override
    Widget build(BuildContext context){
      return Scaffold(
        backgroundColor:const Color.fromARGB(255, 248, 237, 255),
        appBar: AppBar(
          backgroundColor: const  Color.fromARGB(255, 209, 105, 227),
          title: const Text('Register'),  
      ),
        body: 
        Padding(
          padding: const EdgeInsets.all(16),
          
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              decoration: const InputDecoration(
                filled: true,
                hintText: 'NAME',
                hintStyle: TextStyle(
                  fontWeight: FontWeight.w300,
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
              controller: _nameController,
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(
                filled: true,
                hintText: 'EMAIL',
                hintStyle: TextStyle(
                  fontWeight: FontWeight.w300,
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
              controller: _emailController,
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(
                filled: true,
                hintText: 'PASSWORD',
                hintStyle: TextStyle(
                  fontWeight: FontWeight.w300,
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
              controller: _pwdController,
            ),
            const SizedBox(height: 8),
              ElevatedButton(
  onPressed: () {
    if (_nameController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _pwdController.text.isEmpty) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Error'),
          content: const Text('All fields are required'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              style: TextButton.styleFrom(
    foregroundColor: const  Color.fromARGB(255, 209, 105, 227),
  ),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      return;
    }

    final newAccount = MyData(
      _nameController.text,
      _emailController.text,
      _pwdController.text,
      'images/guest.jpg',
    );

    Navigator.pop(context, newAccount);
       
  },
  style: ElevatedButton.styleFrom(
    padding: const EdgeInsets.only(left: 20, right: 20),
    backgroundColor: const  Color.fromARGB(255, 209, 105, 227),
    foregroundColor: Colors.white,
    elevation: 5,
  ),
  child: const Text('REGISTER'),
),

              
          ],),
          ),
        
      );
    }
   
  }