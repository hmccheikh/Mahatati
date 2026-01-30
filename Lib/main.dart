import 'package:flutter/material.dart';
import 'models.dart';
import 'admin_screen.dart';
import 'station_main.dart';

void main() {
  runApp(MahatatiApp());
}

class MahatatiApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'محطتي الذكية',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Cairo', // تأكد من إضافة الخط لاحقاً
      ),
      // سيبدأ التطبيق بشاشة تسجيل الدخول
      home: LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passController = TextEditingController();

  void _login() {
    String username = _userController.text;
    String password = _passController.text;

    // الدخول الخاص بك (المدير الشيخ)
    if (username == "cheikh" && password == "1234") {
      Navigator.push(context, MaterialPageRoute(builder: (context) => AdminScreen()));
    } 
    // الدخول للمحطات (هنا سنضع لاحقاً التحقق من قاعدة البيانات)
    else if (username != "" && password != "") {
      Navigator.push(context, MaterialPageRoute(builder: (context) => StationMainScreen()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("خطأ في البيانات")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(30),
        decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.blue[900]!, Colors.blue[700]!])),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.gas_pump, size: 100, color: Colors.white),
            SizedBox(height: 20),
            Text("مرحباً بك في محطتي", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 40),
            TextField(controller: _userController, decoration: InputDecoration(hintText: "اسم المستخدم", fillColor: Colors.white, filled: true, border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)))),
            SizedBox(height: 10),
            TextField(controller: _passController, obscureText: true, decoration: InputDecoration(hintText: "كلمة المرور", fillColor: Colors.white, filled: true, border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)))),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: _login,
              style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 55), backgroundColor: Colors.orange[700], shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
              child: Text("دخول للنظام", style: TextStyle(fontSize: 18, color: Colors.white)),
            ),
            TextButton(
              onPressed: () {
                // صفحة إنشاء حساب جديد للمحطة
              },
              child: Text("إنشاء حساب محطة جديد", style: TextStyle(color: Colors.white70)),
            )
          ],
        ),
      ),
    );
  }
}
