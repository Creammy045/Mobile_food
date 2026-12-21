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
    foodMenu("ไข่เจียวมะเขือเทศ", "49 บาท", "assets/images/ไข่เทศ.jpg"),
    foodMenu("ต้มยำกุ้ง", "70 บาท", "assets/images/ต้มยำกุ้ง.jpg"),
    foodMenu("ผัดซีอิ๋ว", "50 บาท", "assets/images/ผัดซีอิ๋ว.jpg"),
    foodMenu("ยำรวมมิตรทะเล", "80 บาท", "assets/images/ยำรวม.jpg"),
    foodMenu("โจ๊กหมูไข่ลวก", "50 บาท", "assets/images/โจ๊ก.jpg"),
    foodMenu("ข้าวซอยไก่", "60 บาท", "assets/images/ข้าวซอย.jpg"),
    foodMenu("กิมจิ", "49 บาท", "assets/images/กิมจิ.jpg"),
    foodMenu("ข้าวผัดไข่", "50 บาท", "assets/images/ข้าวผัดไข่.jpg"),
    foodMenu("คะน้าหมูกรอบ", "60 บาท", "assets/images/คะน้าหมูกรอบ.jpg"),
    foodMenu("แกงส้มกุ้งชะอม", "70 บาท", "assets/images/แกงส้ม.jpg"),
    foodMenu("ไก่ย่าง", "49 บาท", "assets/images/ไก่ย่าง.jpg"),
    foodMenu("ข้าวคลุกกะปิ", "50 บาท", "assets/images/ข้าวคลุกกะปิ.jpg"),
    foodMenu("ผัดไทยกุ้งสด", "60 บาท", "assets/images/ผัดไทย.jpg"),
    foodMenu("ส้มตำปลาร้า", "45 บาท", "assets/images/ส้มตำไทย.jpg"),
    // foodMenu("ข้าวต้ม", "30 บาท"),
    // foodMenu("ข้าวหน้าลาบ", "50 บาท"),
    // foodMenu("ข้าวทะเลผัดผงกะหรี่", "60 บาท"),
    // foodMenu("ข้าวมันไก่", "50 บาท"),
    // foodMenu("ไก่ทอดหาดใหญ่", "59 บาท"),
    // foodMenu("ก๋วยเตี๋ยวไก่มะระ", "50 บาท"),
    // foodMenu("ยำมาม่า", "60 บาท")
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
                  // leading: Icon(Icons.add_shopping_cart),
                  leading: Image.asset(food.img),

                  // ชื่ออาหาร
                  title: Text(
                    "${index + 1}.${food.name}",
                      style: TextStyle(fontSize: 25)),

                  // ราคาอาหาร
                  subtitle: Text(
                    " ราคา ${food.price}",
                    style: TextStyle(fontSize: 20, color: Colors.red),
                  ),
                  
                  // เมื่อคลิกเลือกเมนูอาหาร
                  onTap: () {
                    print("คุณเลือกเมนู คือ ${food.name}");
                    AlertDialog alert = AlertDialog(
                      title: Text("คุณเลือกเมนู คือ ${food.name}")
                    );
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return alert;
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
