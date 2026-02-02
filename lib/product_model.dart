class Product {
  final String id;
  final String name;
  final String photo;
  final String price;
  final int weight;
  final String discription; // หมายเหตุ: ใน API สะกดว่า discription (ตาม JSON)

  Product({
    required this.id,
    required this.name,
    required this.photo,
    required this.price,
    required this.weight,
    required this.discription,
  });

  // Factory constructor สำหรับแปลง Map จาก JSON เป็น Object ของ Product
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id']?.toString() ?? "",
      name: json['name']?.toString() ?? "",
      photo: json['photo']?.toString() ?? "",
      price: json['price']?.toString() ?? "0",
      weight: json['weight'] is int ? json['weight'] : 0,
      // แก้จาก discription เป็น description ให้ตรงกับ data ที่ส่งมา
      discription: json['description']?.toString() ?? "",
    );
  }
}