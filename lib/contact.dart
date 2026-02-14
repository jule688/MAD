import 'package:flutter/material.dart';
import 'my_data.dart';


class AddContactPage extends StatefulWidget {
  final MyData user;
  const AddContactPage({super.key, required this.user});
  @override
  State<AddContactPage> createState() => _AddContactPageState();

}
class _AddContactPageState extends State<AddContactPage>{
  late MyData currentUser;
  
    final TextEditingController _cnameController = TextEditingController();
    final TextEditingController _relateController = TextEditingController();
    final TextEditingController _numberController = TextEditingController();
    @override
  void initState() {
    super.initState();
    currentUser = widget.user;
  }

    @override
Widget build(BuildContext context) {
  return Scaffold(
      backgroundColor: const Color.fromARGB(255, 248, 237, 255),
      appBar: AppBar(
        title: const Text("Add Emergency Contact"),
        backgroundColor: const  Color.fromARGB(255, 209, 105, 227),
      ),
      body: Padding(
          padding: const EdgeInsets.all(16),
          
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Add Emergency Contact',
            style: TextStyle(
              fontSize: 24,
            ),),
            const SizedBox(height: 24),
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
              controller: _cnameController,
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(
                filled: true,
                hintText: 'RELATIONSHIP',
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
              controller: _relateController,
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(
                filled: true,
                hintText: 'NUMBER',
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
              controller: _numberController,
            ),
            const SizedBox(height: 8),
              ElevatedButton(
  onPressed: () {
    if (_cnameController.text.isEmpty ||
        _relateController.text.isEmpty ||
        _numberController.text.isEmpty) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Error'),
          content: const Text('All fields are required'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      return;
    }

    final newContact = MyContact(
      currentUser.email,
      _cnameController.text,
      _relateController.text,
      _numberController.text,
    );

    Navigator.pop(context, newContact);
       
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
      ),
          );
        
    }
   
  }






class EditContactPage extends StatefulWidget {
  final MyContact existingContact;

  const EditContactPage({
    super.key,
    required this.existingContact,
  });

  @override
  State<EditContactPage> createState() => _EditContactPageState();
}

class _EditContactPageState extends State<EditContactPage> {

  late TextEditingController _nameController;
  late TextEditingController _relationController;
  late TextEditingController _numberController;

  @override
  void initState() {
    super.initState();

    _nameController =
        TextEditingController(text: widget.existingContact.name);

    _relationController =
        TextEditingController(text: widget.existingContact.relatsh);

    _numberController =
        TextEditingController(text: widget.existingContact.number);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _relationController.dispose();
    _numberController.dispose();
    super.dispose();
  }

  void _saveChanges() {
    final updatedContact = MyContact(
      widget.existingContact.user, 
      _nameController.text.trim(),
      _relationController.text.trim(),
      _numberController.text.trim(),
    );

    Navigator.pop(context, updatedContact);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 248, 237, 255),
      appBar: AppBar(
        title: const Text("Edit Emergency Contact"),
        backgroundColor: const  Color.fromARGB(255, 209, 105, 227),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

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

            const SizedBox(height: 15),

            TextField(
              controller: _relationController,
              decoration: const InputDecoration(
                labelText: 'Relationship',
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

            const SizedBox(height: 15),

            TextField(
              controller: _numberController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Phone Number',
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

            const SizedBox(height: 25),

      ElevatedButton(
                onPressed: _saveChanges,
                style: ElevatedButton.styleFrom(
    padding: const EdgeInsets.only(left: 20, right: 20),
    backgroundColor: const  Color.fromARGB(255, 209, 105, 227),
    foregroundColor: Colors.white,
    elevation: 5,
  ),
                child: const Text("Save Changes"),
              ),

          ],
        ),
      ),
    );
  }
}