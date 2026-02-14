import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher_string.dart'; 
import 'my_data.dart';
import 'add.dart';
import 'contact.dart';

class ViewAppointPage extends StatefulWidget{
  final MyData user;
  const ViewAppointPage({super.key,required this.user});
  @override
  State<ViewAppointPage> createState() => _ViewAppointPageState();
  }
class _ViewAppointPageState extends State<ViewAppointPage>{
  late MyData currentUser;
  late List<MySchedule> _schedule;
  late List<MyAppointment> _appointment;
  late List<MyContact> _contact;

  @override
  void initState() {
    super.initState();
    currentUser = widget.user;
    _schedule = [
      MySchedule('Sleeping pills', '2 pills','10 pm'),
    ];
    _appointment = [
      MyAppointment( '24 Feb', 'Hougang Polyclinic','1 pm'),
    ];
    _contact = [
      MyContact( 'Qiqi77@coco.goat', 'Baizhu','Guardian', '81234567'),
    ];
  }
  Widget _buildEmergencySection() {
  final userContacts =
      _contact.where((c) => c.user == currentUser.email).toList();

  if (userContacts.isEmpty) {
    return ElevatedButton(
  onPressed: () async {
    final contact = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddContactPage(user: currentUser),
      ),
    );

    if (contact != null) {
      setState(() {
        if (contact is MyContact) {
          _contact.add(contact);
        } 
      });
    }
  },
  style: ElevatedButton.styleFrom(
    padding: const EdgeInsets.only(left: 20, right: 20),
    backgroundColor: const  Color.fromARGB(255, 209, 105, 227),
    foregroundColor: Colors.white,
    elevation: 5,
  ),
  child: const Text('Add Emergency Contact'),
);
  }

  return Column(
  children: userContacts.map((contact) {
    return Card(
  child: ListTile(
    title: Text(contact.name),
    subtitle: Text("Relationship: ${contact.relatsh}\nPhone: ${contact.number}"),
    trailing: SizedBox(
      width: 96,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          IconButton(
            icon: const Icon(Icons.call, color: Colors.green),
            onPressed: () async {
              final uri = 'tel:+65${contact.number}';
              if (!await launchUrlString(uri)) {
                throw Exception('Could not launch phone call');
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.edit, color: Colors.orange),
            onPressed: () async {
              final updatedContact = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EditContactPage(existingContact: contact),
                ),
              );
              if (updatedContact != null && updatedContact is MyContact) {
                setState(() {
                  int index = _contact.indexOf(contact);
                  _contact[index] = updatedContact;
                });
              }
            },
          ),
        ],
      ),
    ),
  ),
);
  }).toList(),
);
}

  @override
  Widget build(BuildContext context){
    return 
    Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 15),
            Text('Hi ${currentUser.name}',
            style: const TextStyle(
              fontSize: 32,
            ),),
            const SizedBox(height: 15),
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.black,
              child: CircleAvatar(
                radius: 45, 
                backgroundImage: AssetImage(currentUser.img),
  ),
),
const SizedBox(height: 10),

const SizedBox(height: 10),
const Text('Emergency Contact',
            style: TextStyle(
              fontSize: 24,
            ),),
const SizedBox(height: 10),
_buildEmergencySection(),
const Divider(
  thickness: 3,
  color: Color.fromARGB(255, 209, 164, 217)),
  const SizedBox(height: 15),

  ElevatedButton(
  onPressed: () async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddPage(),
      ),
    );

    if (result != null) {
      setState(() {
        if (result is MySchedule) {
          _schedule.add(result);
        } else if (result is MyAppointment) {
          _appointment.add(result);
        }
      });
    }
  },
  style: ElevatedButton.styleFrom(
    padding: const EdgeInsets.only(left: 20, right: 20),
    backgroundColor: const  Color.fromARGB(255, 209, 105, 227),
    foregroundColor: Colors.white,
    elevation: 5,
  ),
  child: const Text('Add to Schedule'),
),
const SizedBox(height: 15),
            Expanded(
          child: Row(
            children: [

              Expanded(
                child: Column(
                  children: [
                    const Text(
                      "Reminders",
                      style: TextStyle(fontSize: 20),
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: ListView.builder(
                        itemCount: _schedule.length,
                        itemBuilder: (context, index) {
                          final item = _schedule[index];
                          return Card(
                            child: ListTile(
                              title: Text(item.med),
                              subtitle: Text(
                                  "${item.dose} at ${item.time}"),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: Column(
                  children: [
                    const Text(
                      "Appointments",
                      style: TextStyle(fontSize: 20),
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: ListView.builder(
                        itemCount: _appointment.length,
                        itemBuilder: (context, index) {
                          final item = _appointment[index];
                          return Card(
                            child: ListTile(
                              title: Text(item.location),
                              subtitle:
                                  Text("${item.date} at ${item.time}"),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
}

