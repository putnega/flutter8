class ProductModel {
  ProductModel({
    required this.id,
    required this.image,
    required this.name,
    required this.price,
    required this.unit,
    this.qty = 0,
  });

  final String id;
  final String image;
  final String name;
  final double price;
  final String unit;
  double qty;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'image': image,
      'name': name,
      'price': price,
      'unit': unit,
      'qty': qty,
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      image: json['image'],
      name: json['name'],
      price: json['price'],
      unit: json['unit'],
      qty: json['qty'] ?? 0,
    );
  }
}