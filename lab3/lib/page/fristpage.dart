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

  // สร้างฟังก์ชัน reusable สำหรับการตกแต่ง Input เพื่อให้โค้ดสะอาดขึ้น
  InputDecoration _buildInputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(
        color: Colors.purple[400],
        fontWeight: FontWeight.w500,
      ),
      prefixIcon: Icon(icon, color: Colors.purple[300]),
      filled: true,
      fillColor: const Color(0xFFF3E5F5), // พื้นหลังม่วงพาสเทลอ่อน
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      // ขอบตอนปกติ (สีเหลืองพาสเทล)
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(color: Color(0xFFFFF176), width: 2),
      ),
      // ขอบตอนกดเลือก (สีม่วงพาสเทล)
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide(color: Colors.purple[200]!, width: 2.5),
      ),
      // ขอบตอน Error
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide(color: Colors.red[200]!, width: 1.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide(color: Colors.red[300]!, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // พื้นหลังแอปขาวสะอาด
      appBar: AppBar(
        title: const Text(
          "Form SARAWUT888",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.purple[100], // หัวข้อสีม่วงอ่อน
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        // ป้องกันหน้าจอทับซ้อนตอนเปิดคีย์บอร์ด
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "กรุณากรอกข้อมูล",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 20),

              // ช่องกรอกชื่อ
              TextFormField(
                controller: _namecontroller,
                validator: (value) =>
                    (value!.trim().isEmpty) ? 'Please enter your name' : null,
                decoration: _buildInputDecoration("Name", Icons.person_outline),
              ),
              const SizedBox(height: 20),

              // ช่องกรอกนามสกุล
              TextFormField(
                controller: _lastnamecontroller,
                validator: (value) => (value!.trim().isEmpty)
                    ? 'Please enter your last name'
                    : null,
                decoration: _buildInputDecoration(
                  "Last Name",
                  Icons.badge_outlined,
                ),
              ),
              const SizedBox(height: 20),

              // ช่องกรอกเบอร์โทรศัพท์
              TextFormField(
                controller: _phonecontroller,
                keyboardType: TextInputType.phone,
                validator: (value) => (value!.trim().isEmpty)
                    ? 'Please enter your phone number'
                    : null,
                decoration: _buildInputDecoration(
                  "Phone Number",
                  Icons.phone_android_outlined,
                ),
              ),
              const SizedBox(height: 40),

              // ปุ่ม Submit
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFF59D), // สีเหลืองพาสเทล
                    foregroundColor: Colors.purple[700], // ตัวหนังสือสีม่วงเข้ม
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Processing Data...'),
                          backgroundColor: Colors.purple,
                        ),
                      );
                      print(
                        "Name: ${_namecontroller.text}, Last Name: ${_lastnamecontroller.text}, Phone: ${_phonecontroller.text}",
                      );
                    }
                  },
                  child: const Text(
                    "SUBMIT",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
