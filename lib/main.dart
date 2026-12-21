import 'package:material_ui/material_ui.dart';
import 'foodMenu.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'MENU-6806022510653'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<foodMenu> menu = [
    foodMenu("กะเพราหมูไข่ดาว", "60 บาท", "assets/images/กระเพรา.jpg"),
    foodMenu("ไข่เจียวมะเขือเทศ", "49 บาท"),
    foodMenu("ต้มยำกุ้ง", "70 บาท"),
    foodMenu("ผัดซีอิ๋ว", "50 บาท"),
    foodMenu("ยำรวมมิตรทะเล", "80 บาท"),
    foodMenu("โจ๊กหมูไข่ลวก", "50 บาท"),
    foodMenu("ข้าวซอยไก่", "60 บาท"),
    foodMenu("กิมจิ", "49 บาท"),
    foodMenu("ข้าวผัดไข่", "50 บาท"),
    foodMenu("คะน้าหมูกรอบ", "60 บาท"),
    foodMenu("แกงส้มกุ้งชะอม", "70 บาท"),
    foodMenu("ไก่ย่าง", "49 บาท"),
    foodMenu("ข้าวคลุกกะปิ", "50 บาท"),
    foodMenu("ผัดไทยกุ้งสด", "60 บาท"),
    foodMenu("ส้มตำปลาร้า", "45 บาท"),
    foodMenu("ข้าวต้ม", "30 บาท"),
    foodMenu("ข้าวหน้าลาบ", "50 บาท"),
    foodMenu("ข้าวทะเลผัดผงกะหรี่", "60 บาท"),
    foodMenu("ข้าวมันไก่", "50 บาท"),
    foodMenu("ไก่ทอดหาดใหญ่", "59 บาท"),
    foodMenu("ก๋วยเตี๋ยวไก่มะระ", "50 บาท"),
    foodMenu("ยำมาม่า", "60 บาท")
  ];

  // ตัวแปรเก็บราคารวม
  int totalPrice = 0;

  @override
  void initState() {
    super.initState();
    for (var food in menu) {
      totalPrice += int.parse(food.price.replaceAll(" บาท", ""));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16.0),
            child: RichText(
              text: TextSpan(
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
                children: [
                  TextSpan(text: "ร้านนี้มี "),
                  TextSpan(
                    text: "${menu.length}",
                    style: TextStyle(color: Colors.deepOrange),
                  ),
                  TextSpan(text: " เมนู\nรวมราคาทุกเมนู เท่ากับ "),
                  TextSpan(
                    text: "$totalPrice",
                    style: TextStyle(color: Colors.green),
                  ),
                  TextSpan(text: " บาท "),
                ],
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: menu.length,
              itemBuilder: (BuildContext context, int index) {
                foodMenu food = menu[index];
                return ListTile(
                  leading: Icon(Icons.add_shopping_cart),
                  title: Text("เมนูที่ ${index + 1}",
                      style: TextStyle(fontSize: 25)),
                  subtitle: Text(
                    food.name + " ราคา " + food.price,
                    style: TextStyle(fontSize: 20, color: Colors.red),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
