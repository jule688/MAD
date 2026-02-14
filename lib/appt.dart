import 'package:flutter/material.dart';
import 'my_data.dart';


class ApptPage extends StatefulWidget {
  const ApptPage({super.key});
  @override
  State<ApptPage> createState() => _ApptPageState();

}
class _ApptPageState extends State<ApptPage>{
  
    final TextEditingController _dateController = TextEditingController();
    final TextEditingController _locationController = TextEditingController();
    final TextEditingController _timeController = TextEditingController();

      
    @override
Widget build(BuildContext context) {
return
        Padding(
          padding: const EdgeInsets.all(16),
          
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Add Appointment Reminder',
            style: TextStyle(
              fontSize: 24,
            ),),
            const SizedBox(height: 24),
            TextField(
              decoration: const InputDecoration(
                filled: true,
                hintText: 'DATE',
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
              controller: _dateController,
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(
                filled: true,
                hintText: 'LOCATION',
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
              controller: _locationController,
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(
                filled: true,
                hintText: 'TIME',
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
              controller: _timeController,
            ),
            const SizedBox(height: 8),
              ElevatedButton(
  onPressed: () {
    if (_dateController.text.isEmpty ||
        _locationController.text.isEmpty ||
        _timeController.text.isEmpty) {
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

    final newAppt = MyAppointment(
      _dateController.text,
      _locationController.text,
      _timeController.text,
    );

    Navigator.pop(context, newAppt);
       
  },
  style: ElevatedButton.styleFrom(
    padding: const EdgeInsets.only(left: 20, right: 20),
    backgroundColor: const  Color.fromARGB(255, 209, 105, 227),
    foregroundColor: Colors.white,
    elevation: 5,
  ),
  child: const Text('ADD'),
),

              
          ],
          ),
          );
        
    }
   
  }