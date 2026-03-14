import 'package:flutter/material.dart';

class Bai2 extends StatefulWidget {
  const Bai2({super.key});
  @override
  State<Bai2> createState() => _Bai02();
}

class _Bai02 extends State<Bai2> {
  int index = 0;
  List<Widget> page = [
    Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [

          Text(
            "Các cơ sở của trường:",
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 15),
          Text("• Cơ sở 1: 140 Lê Trọng Tấn, Quận Tân Phú"),
          SizedBox(height: 10),
          Text("• Cơ sở 2: 586 Kha Vạn Cân, TP Thủ Đức"),
          SizedBox(height: 10),
          Text("• Cơ sở 3: Khu thực hành và thí nghiệm"),
          SizedBox(height: 10),
          Text("• Khu thể thao và sinh hoạt sinh viên"),
        ],
      ),
    ),
    const Center(child: Text("Thư viện")),
    const Center(child: Text("Phòng học")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.lightBlue,
        leading: Icon(Icons.menu),
        title: const Text("Cơ sở vật chất"),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            color: Colors.white,
            child: Row(
              children: [
                Image.asset(
                  "anh/images.jpg",
                  width: 350,
                ),
              ],
            ),
          ),
          Expanded(
            child: page[index],
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.lightBlue,
        currentIndex: index,
        onTap: (i){
          setState(() {
            index = i;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Cơ sở",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.library_books),
            label: "Thư viện",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: "Phòng học",
          ),
        ],
      ),
    );
  }
}