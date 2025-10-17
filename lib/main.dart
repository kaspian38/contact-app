
import 'package:flutter/material.dart';

void main() => runApp(ContactApp());

class ContactApp extends StatelessWidget {
  const ContactApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contact App',
      home: ContactPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ContactPage extends StatelessWidget {
  final List<Map<String, String>> contacts = [
    {'name': 'Kaspian', 'phone': '+8801745262631'},
    {'name': 'Raihan', 'phone': '+8801716728503'},
    {'name': 'Amira', 'phone': '+8801717135655'},
    {'name': 'Amira2', 'phone': '+8801703870990'},
    {'name': 'Amira3', 'phone': '+8801703870990'},
    {'name': 'Emran', 'phone': '+8801784032483'},
    {'name': 'Mohaimanur', 'phone': '+8801742950771'},

  ];

  ContactPage({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Contacts'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          return ContactCard(name: contact['name']!, phone: contact['phone']!);
        },
      ),
    );
  }
}

class ContactCard extends StatelessWidget {
  final String name;
  final String phone;

  const ContactCard({super.key, required this.name, required this.phone});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: CircleAvatar(
          child: Text(name[0]),
        ),
        title: Text(name),
        subtitle: Text(phone),
        trailing: Icon(Icons.phone),
      ),
    );
  }
}
