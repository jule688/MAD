import 'package:flutter/material.dart';
import 'my_data.dart';
import 'register.dart';
import 'home.dart';



class LoginPage extends StatefulWidget {

  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
  

}
class _LoginPageState extends State<LoginPage> {

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _pwdController = TextEditingController();

  late List<MyData> _accounts;

  @override
  void initState() {
    super.initState();

    _accounts = [
      MyData('Qiqi', 'Qiqi77@coco.goat', 'faster', 'images/guest.jpg'),
      MyData('Sabine', 'ViperSC@val.king', 'Bean0320','images/moon.jpg'),
    ];
  }

  @override
  void dispose() {
    _emailController.dispose();
    _pwdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor:const Color.fromARGB(255, 248, 237, 255),
        appBar: AppBar(
          backgroundColor: const  Color.fromARGB(255, 209, 105, 227),
          title: const Text('Login'),  
          automaticallyImplyLeading: false, 
      ),
        body: 
        Padding(
          padding: const EdgeInsets.all(16),
          
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Health Assist',
            style: TextStyle(fontSize: 32),),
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
              obscureText: true,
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
                onPressed: () async {

  bool loginSuccess = false;

  for (int i = 0; i < _accounts.length; i++) {
    if (_accounts[i].email == _emailController.text &&
        _accounts[i].pwd == _pwdController.text) {

      loginSuccess = true;

      final updatedUser = await Navigator.push<MyData>(
        context,
        MaterialPageRoute(
          builder: (context) => HomePage(user: _accounts[i]),
        ),
      );

      if (!mounted) return;  

      if (updatedUser != null) {
        setState(() {
          _accounts[i] = updatedUser;
        });
      }

      break;
    }
  }

  if (!loginSuccess) {
    if (!mounted) return; 

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Login Failed'),
        content: const Text('Incorrect email or password'),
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
  }
},

  style: ElevatedButton.styleFrom(
    padding: const EdgeInsets.only(left: 20, right: 20),
    backgroundColor: const  Color.fromARGB(255, 209, 105, 227),
    foregroundColor: Colors.white,
    elevation: 5,
  ),
  child: const Text('LOGIN'),
),

ElevatedButton(
  onPressed: () async {

        final newAccount = await Navigator.push<MyData>(
      context,
      MaterialPageRoute(
        builder: (context) => const RegisterPage(),
      ),
    );

    if (newAccount != null) {
      setState(() {
        _accounts.add(newAccount);
      });
    }
  },
  style: ElevatedButton.styleFrom(
    padding: const EdgeInsets.only(left: 20, right: 20),
    backgroundColor: const  Color.fromARGB(255, 209, 105, 227),
    foregroundColor: Colors.white,
    elevation: 5,
  ),
  child: const Text('REGISTER NEW ACCOUNT'),
),


              
          ],),
          ),
        
      );
    }
   
  }