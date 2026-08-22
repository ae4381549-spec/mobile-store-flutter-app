class ProductModel {
  final int? id;
  final String? name;
  final String? brand;
  final double? price;
  final String? image;
  final String? description;
  final String? ram;
  final String? storage;
  final String? processor;

  ProductModel({
    this.id,
    this.name,
    this.brand,
    this.price,
    this.image,
    this.description,
    this.ram,
    this.storage,
    this.processor,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['title'] ?? json['name'] ?? 'Mobile Phone',
      brand: json['brand'] ?? 'Smartphone',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      image: json['thumbnail'] ?? json['image'] ?? 'https://via.placeholder.com/150',
      description: json['description'] ?? 'No description available',
      ram: json['ram'] ?? '8 GB',
      storage: json['storage'] ?? '128 GB',
      processor: json['processor'] ?? 'Octa-Core Processor',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': name,
      'brand': brand,
      'price': price,
      'thumbnail': image,
      'description': description,
      'ram': ram,
      'storage': storage,
      'processor': processor,
    };
  }
}