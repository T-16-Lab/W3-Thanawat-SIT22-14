import 'dart:convert';
import 'product_model.dart';
import "package:http/http.dart" as http;

class ApiService {
  // ฟังก์ชันสำหรับดึงข้อมูลสินค้าจาก API
  static Future<List<Product>> fetchProduct() async {
    // ส่งคำขอ Get ไปยัง URL ของ Mock API
    final response = await http.get(
      Uri.parse("https://6964b18de8ce952ce1f289ea.mockapi.io/products"),
    );

    // ตรวจสอบว่า HTTP Status Code คือ 200 (สำเร็จ) หรือไม่
    if (response.statusCode == 200) {
      // แปลง JSON String ที่ได้จาก response.body ให้เป็น List
      final List data = jsonDecode(response.body);
      // วนลูปข้อมูลใน List เพื่อสร้าง Object Product และคืนค่ากลับไป
      return data.map((e) => Product.fromJson(e)).toList();
    } else {
      // หากดึงข้อมูลไม่สำเร็จ ให้โยน Error ออกไป
      throw Exception('โหลดข้อมูลไม่สำเร็จ');
    }
  }
}