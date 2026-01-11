class ProductPrice {
  final int? id;
  final String productName;
  final double price;
  final String supermarket;
  final String location;
  final String date; // YYYY-MM-DD
  final String createdAt;
  final int synced; // 0 = no sincronizado, 1 = sincronizado
  final String? serverId;

  ProductPrice({
    this.id,
    required this.productName,
    required this.price,
    required this.supermarket,
    required this.location,
    required this.date,
    required this.createdAt,
    this.synced = 0,
    this.serverId,
  });

  factory ProductPrice.fromMap(Map<String, dynamic> map) {
    return ProductPrice(
      id: map['id'],
      productName: map['product_name'],
      price: map['price'],
      supermarket: map['supermarket'],
      location: map['location'],
      date: map['date'],
      createdAt: map['created_at'],
      synced: map['synced'] ?? 0,
      serverId: map['server_id'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'product_name': productName,
      'price': price,
      'supermarket': supermarket,
      'location': location,
      'date': date,
      'created_at': createdAt,
      'synced': synced,
      'server_id': serverId,
    };
  }
}

