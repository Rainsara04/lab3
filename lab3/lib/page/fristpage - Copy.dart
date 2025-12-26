import 'package:flutter/material.dart';

class Fristpage extends StatefulWidget {
  const Fristpage({super.key});

  @override
  State<Fristpage> createState() => _FirstpageState();
}

class _FirstpageState extends State<Fristpage> {
  final _namecontroller = TextEditingController();
  final _lastnamecontroller = TextEditingController();
  final _phonecontroller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Form SARAWUT888")),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Text("Enter your name:"),
            TextFormField(
              controller: _namecontroller,
              validator: (value) {
                if (value!.trim().isEmpty) {
                  return 'Please enter your name';
                }
                return null;
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.blue),
                ), // outlineInputBorder
                labelText: "Name",
              ), //inputDecoration
            ), //textFormField
            SizedBox(height: 20),
            Text("Enter your last name:"),
            TextFormField(
              controller: _lastnamecontroller,
              validator: (value) {
                if (value!.trim().isEmpty) {
                  return 'Please enter your last name';
                }
                return null;
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.blue),
                ),
                labelText: "Last Name",
              ), //inputDecoration
            ), //textFormField
            SizedBox(height: 20),
            Text("Enter your phone number:"),
            TextFormField(
              controller: _phonecontroller,
              validator: (value) {
                if (value!.trim().isEmpty) {
                  return 'Please enter your phone number';
                }
                return null;
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.blue),
                ), // outlineInputBorder
                labelText: "Phone Number",
              ), // InputDecoration
              keyboardType: TextInputType.phone,
            ), // TextFormField
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  print(
                    "Name: ${_namecontroller.text}, Last Name: ${_lastnamecontroller.text}, Phone: ${_phonecontroller.text}",
                  );
                  String name = _namecontroller.text;
                  String lastname = _lastnamecontroller.text;
                  String phone = _phonecontroller.text;
                  // Process the data as needed
                  print("Name: $name, Last Name: $lastname, Phone: $phone");
                }
              },
              child: Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}
