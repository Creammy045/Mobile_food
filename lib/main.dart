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
    foodMenu("กะเพราหมูไข่ดาว", "60 บาท"),
    foodMenu("ไข่เจียวมะเขือเทศ", "49 บาท"),
    foodMenu("ต้มยำกุ้ง", "70 บาท"),
    foodMenu("ผัดซีอิ๋ว", "50 บาท"),
    foodMenu("ยำรวมมิตรทะเล", "80 บาท"),
  ];

  // int number = 0;
  // void _incrementCounter() {
  //   setState(() {
  //     number++;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: ListView.builder(
          itemCount: menu.length,
          itemBuilder: (BuildContext context, int index) {
            foodMenu food = menu[index];
            return ListTile(
              leading: Icon(Icons.add_shopping_cart),
              title: Text("เมนูที่ ${index + 1}", style: TextStyle(fontSize: 25)),
              subtitle: Text(food.name + " ราคา " + food.price,
              style: TextStyle(fontSize: 20, color: Colors.red))
            );
          },
        ),
      ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: _incrementCounter,
      //   tooltip: 'Increment',
      //   child: const Icon(Icons.add),
      // ),
    );
  }

  // List<Widget> getData(int countList) {
  //   List<Widget> data = [];

  //   data.add(
  //     const Text(
  //       'กดปุ่ม เพื่อค่า ตัวเลข',
  //       style: TextStyle(fontSize: 30, color: Color.fromARGB(255, 255, 0, 0)),
  //     ),
  //   );

  // data.add(
  //   Text('$number', style: Theme.of(context).textTheme.headlineMedium),
  // );

  // data.add(Text("ทดสอบ List"));
  // data.add(Text("ทดสอบ List"));
  // for (var i = 1; i <= countList; i++) {
  //   var menu = ListTile(
  //     title: Text("เมนูที่ $i"),
  //     subtitle: Text("หัวข้อย่อยที่ $i"),
  //   );
  //   data.add(menu);
  // }
  // return data;
}
