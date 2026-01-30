// هذا كود واجهة المدير (الشيخ)
import 'package:flutter/material.dart';

class AdminScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('لوحة تحكم المدير - الشيخ'),
        backgroundColor: Colors.blue[900],
        actions: [IconButton(icon: Icon(Icons.settings), onPressed: () {})],
      ),
      body: Column(
        children: [
          // إحصائيات سريعة
          Container(
            padding: EdgeInsets.all(20),
            color: Colors.blue[800],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.around,
              children: [
                statCard("المحطات", "12", Colors.white),
                statCard("الأرباح", "24,000", Colors.greenAccent),
              ],
            ),
          ),
          
          Expanded(
            child: ListView(
              children: [
                Padding(
                  padding: EdgeInsets.all(10),
                  child: Text("طلبات التفعيل الجديدة", style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                // مثال لطلب محطة محتاجة تفعيل
                stationRequestCard("محطة الأمل", "781053599"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget statCard(String title, String value, Color color) {
    return Column(
      children: [
        Text(title, style: TextStyle(color: Colors.white70)),
        Text(value, style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget stationRequestCard(String name, String phone) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: ListTile(
        leading: CircleAvatar(child: Icon(Icons.gas_pump)),
        title: Text(name),
        subtitle: Text(phone),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(icon: Icon(Icons.check_circle, color: Colors.green), onPressed: () {}),
            IconButton(icon: Icon(Icons.cancel, color: Colors.red), onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
