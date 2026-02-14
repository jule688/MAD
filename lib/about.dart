import 'package:flutter/material.dart';
import 'my_data.dart';
import 'package:url_launcher/url_launcher_string.dart'; 



class AboutPage extends StatefulWidget{
  final MyData user;
  const AboutPage({super.key,required this.user});
  @override
  State<AboutPage> createState() => _AboutPageState();
  }
class _AboutPageState extends State<AboutPage>{
  late MyData currentUser;
  final TextEditingController _feedbackController = TextEditingController();

  @override
  void initState() {
    super.initState();
    currentUser = widget.user;
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor:const Color.fromARGB(255, 248, 237, 255),
      resizeToAvoidBottomInset: true,
      body:
      Center(child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text("About Us",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              ),),
            const SizedBox(height: 20),

            const Text("Our main objectives are to support active and healthy ageing among seniors. This app enables users to set reminders to take medication and for medical appointments. It also improves access to reliable, government-approved health information. We hope to help reduce the stress and concern for family members and caregivers.",
            ),

            const SizedBox(height: 20),

ElevatedButton(
  onPressed: () async {
    if (!await launchUrlString('tel:+6598765432')) {
      throw Exception('Could not launch phone call');
    }
  },
  style: ElevatedButton.styleFrom(
    padding: const EdgeInsets.only(left: 20, right: 20),
    backgroundColor: const  Color.fromARGB(255, 209, 105, 227),
    foregroundColor: Colors.white,
    elevation: 5,
  ),
  child: 
  const Row(
    children: [
      Icon(Icons.call, color: Colors.green),
      SizedBox(width: 20,),
      Text('Call Our Phone'),
    ],
  ),
  
  
),
const SizedBox(height: 30),
const Text(
              "Feedback Form",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 15),
            TextField(
              controller: _feedbackController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: "Your Feedback",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),
            ElevatedButton(
                onPressed: () {
                  if (_feedbackController.text.isEmpty) {

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please fill in"),
                      ),
                    );
                    return;
                  }


                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Thank you for your feedback!"),
                    ),
                  );

                  _feedbackController.clear();
                },
                style: ElevatedButton.styleFrom(
    padding: const EdgeInsets.only(left: 20, right: 20),
    backgroundColor: const  Color.fromARGB(255, 209, 105, 227),
    foregroundColor: Colors.white,
    elevation: 5,
  ),
                child: const Text("Submit Feedback"),
              ),



          ],
          ),
          ),

        ),
    );
  }
}

