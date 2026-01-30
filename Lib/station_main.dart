import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // ستحتاج لإضافة هذه المكتبة لاحقاً

class StationMainScreen extends StatefulWidget {
  @override
  _StationMainScreenState createState() => _StationMainScreenState();
}

class _StationMainScreenState extends State<StationMainScreen> {
  // رقم حسابك الجديد
  final String myAccount = "41381316";
  // رقم الواتساب الخاص بك
  final String myWhatsApp = "221781053599";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F7FA),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200.0,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text("محطتي الذكية", style: TextStyle(fontWeight: FontWeight.bold)),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [Colors.blue[900]!, Colors.blue[600]!]),
                ),
                child: Icon(Icons.gas_pump, size: 80, color: Colors.white24),
              ),
            ),
          ),
          
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildStatusCard(),
                  SizedBox(height: 20),
                  Text("الخدمات الرئيسية", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
                  SizedBox(height: 10),
                  
                  GridView.count(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    crossAxisCount: 3,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    children: [
                      _buildMenuIcon(Icons.point_of_sale, "بيع", Colors.blue),
                      _buildMenuIcon(Icons.people, "الزبائن", Colors.orange),
                      _buildMenuIcon(Icons.inventory, "المخزون", Colors.green),
                      _buildMenuIcon(Icons.badge, "العمال", Colors.purple),
                      _buildMenuIcon(Icons.assessment, "تقارير", Colors.red),
                      _buildMenuIcon(Icons.account_balance, "حساباتي", Colors.teal),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black10, blurRadius: 10)],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.between,
            children: [
              Text("حالة الحساب:", style: TextStyle(color: Colors.grey)),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(color: Colors.orange[100], borderRadius: BorderRadius.circular(10)),
                child: Text("نسخة تجريبية", style: TextStyle(color: Colors.orange[800], fontSize: 12, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          SizedBox(height: 15),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue[800],
              minimumSize: Size(double.infinity, 55),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              elevation: 5,
            ),
            onPressed: () => _showPaymentModal(context),
            child: Text("تفعيل الاشتراك الشهري", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  // نافذة السداد المحدثة برقم حسابك
  void _showPaymentModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 5, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10))),
            SizedBox(height: 20),
            Text("تفاصيل السداد", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 15),
            Text("يرجى تحويل 2000 أوقية جديدة للحساب:", textAlign: TextAlign.center),
            SizedBox(height: 10),
            SelectableText(
              myAccount,
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.blue[900], letterSpacing: 1),
            ),
            Text("بنكيلي - مصرفي - السداد (باسم الشيخ)", style: TextStyle(color: Colors.blueGrey, fontSize: 13)),
            SizedBox(height: 25),
            ElevatedButton.icon(
              onPressed: () async {
                final msg = "أهلاً شيخ، قمت بتحويل مبلغ الاشتراك لمحطتي، وهذا هو الوصل.";
                final url = "https://wa.me/$myWhatsApp?text=${Uri.parse(msg)}";
                // ملاحظة: ستحتاج لإضافة url_launcher في ملف pubspec.yaml لاحقاً ليعمل الرابط
                print("سيتم فتح الواتساب: $url"); 
              },
              icon: Icon(Icons.send_rounded, color: Colors.white),
              label: Text("إرسال الوصل عبر واتساب", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green[600],
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuIcon(IconData icon, String label, Color color) {
    return InkWell(
      onTap: () => print("تم الضغط على $label"),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(icon, color: color, size: 30),
          ),
          SizedBox(height: 5),
          Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black87)),
        ],
      ),
    );
  }
}
