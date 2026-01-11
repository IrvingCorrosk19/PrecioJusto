class ObservedProduct {
  final int? id;
  final String productName;
  final String zone;
  final String createdAt;

  ObservedProduct({
    this.id,
    required this.productName,
    required this.zone,
    required this.createdAt,
  });

  factory ObservedProduct.fromMap(Map<String, dynamic> map) {
    return ObservedProduct(
      id: map['id'] as int?,
      productName: map['product_name'],
      zone: map['zone'],
      createdAt: map['created_at'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'product_name': productName,
      'zone': zone,
      'created_at': createdAt,
    };
  }
}

