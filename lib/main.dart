import 'package:flutter/material.dart';
import 'package:w3_14_thanawat/api_service.dart';
import 'package:w3_14_thanawat/product_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // ปิดแถบ Debug
      title: 'Product List',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'รายการสินค้า'),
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        centerTitle: true,
      ),
      // ใช้ FutureBuilder ในการดึงข้อมูลและจัดการสถานะการโหลด
      body: FutureBuilder<List<Product>>(
        future: ApiService.fetchProduct(),
        builder: (context, snapshot) {
          // 1. ระหว่างรอข้อมูล (Loading)
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 2. หากเกิดข้อผิดพลาด (Error)
          if (snapshot.hasError) {
            return Center(child: Text('เกิดข้อผิดพลาด: ${snapshot.error}'));
          }

          // 3. หากไม่มีข้อมูลหรือข้อมูลเป็นค่าว่าง
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('ไม่พบข้อมูลสินค้า'));
          }

          // 4. เมื่อได้ข้อมูลมาแล้ว (Success)
          final products = snapshot.data!;
          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              final po = products[index];

              return Card(
                elevation: 2, // เพิ่มเงาให้ Card ดูมีมิติ
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(10),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8), // ทำมุมมนให้รูปภาพ
                    child: Image.network(
                      po.photo,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                      // กรณีรูปโหลดไม่ได้ ให้แสดง Icon Error แทน
                      errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.broken_image, size: 40),
                    ),
                  ),
                  title: Text(
                    po.name,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 5),
                      Text(
                        po.discription,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        "น้ำหนัก: ${po.weight} กรัม",
                        style: TextStyle(color: Colors.pink[600], fontSize: 12),
                      ),
                    ],
                  ),
                  trailing: Text(
                    "${po.price} บาท",
                    style: const TextStyle(
                      color: Colors.green,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}