enum 
 ItemSize { s, m, l, xl }

ItemSize fromString(String size) {
  switch (size.toLowerCase()) {
    case 's':
      return ItemSize.s;
    case 'm':
      return ItemSize.m;
    case 'l':
      return ItemSize.l;
    case 'xl':
      return ItemSize.xl;
    default:
      throw ArgumentError('Invalid size string: $size');
  }
}

class ItemModel {
  String id;
  String title;
  String description;
  int price;
  String image;
  String category;
  bool isFavorite;
  double rating;

  ItemModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.image,
    this.isFavorite = false,
    required this.category,

    double? rating,
  }) : rating = rating ?? 4.5;

  ItemModel copyWith({
    String? id,
    String? title,
    String? description,
    int? price,
    String? image,
    String? category,
    bool? isFavorite,
    double? rating,
    int? quantity,
    ItemSize? size,
  }) {
    return ItemModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      image: image ?? this.image,
      category: category ?? this.category,
      isFavorite: isFavorite ?? this.isFavorite,
      rating: rating ?? this.rating,
    );
  }

  //toJson
  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};


result.addAll({'id': id});  
    result.addAll({'title': title});
    result.addAll({'description': description});
    result.addAll({'price': price});
    result.addAll({'image': image});
    result.addAll({'category': category});
    // result.addAll({'isFavorite': isFavorite});
    result.addAll({'rating': rating});
    return result;



  }

  //fromMap
  factory ItemModel.fromMap(Map<String, dynamic> map, String documentId) {
    return ItemModel(
      id:  map['id'] ?? documentId,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      price: map['price']?.toInt() ?? 0,
      image: map['image'] ?? '',
      category: map['category'] ?? '',
      // isFavorite: map['isFavorite'] ?? false,
      rating: map['rating']?.toDouble() ?? 4.5,
    );
  
  }
}

//

List<ItemModel> itemsmodel = [
  ItemModel(
    id: "1",
    title: "Classic Cotton T-Shirt",
    description:
        "Comfortable 100% cotton T-shirt perfect for daily wear. Soft, breathable, and stylish.",
    category: "Clothing",
    price: 350,
    image:
        "https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?auto=format&fit=crop&w=800&q=80",
  ),
  ItemModel(
    id: "2",
    title: "Wireless Bluetooth Headphones",
    description:
        "High-quality sound with noise cancellation and 20 hours of battery life. Perfect for travel or gym.",
    category: "Electronics",
    price: 1200,
    image:
        "https://images.unsplash.com/photo-1580894908361-967195033215?auto=format&fit=crop&w=800&q=80",
  ),
  ItemModel(
    id: "3",
    title: "Smartwatch Series 5",
    description:
        "Track your fitness, receive notifications, and stay connected with this sleek smartwatch.",
    category: "Accessories",
    price: 2200,
    image:
        "https://images.unsplash.com/photo-1519741497674-611481863552?auto=format&fit=crop&w=800&q=80",
  ),
  ItemModel(
    id: "4",
    title: "Running Sneakers",
    description:
        "Lightweight and durable running shoes with breathable fabric and superior comfort.",
    category: "Shoes",
    price: 950,
    image:
        "https://images.unsplash.com/photo-1600180758890-6b94519a8ba6?auto=format&fit=crop&w=800&q=80",
  ),
  ItemModel(
    id: "5",
    title: "Leather Backpack",
    description:
        "Premium leather backpack with laptop compartment and sleek modern design. Perfect for work or travel.",
    category: "Bags",
    price: 1600,
    image:
        "https://images.unsplash.com/photo-1598030150587-9dc1f5f8a7f1?auto=format&fit=crop&w=800&q=80",
  ),
  ItemModel(
    id: "6",
    title: "Casual Denim Jacket",
    description:
        "Stylish and comfortable denim jacket for all seasons. Made with premium blue denim fabric.",
    category: "Clothing",
    price: 1100,
    image:
        "https://images.unsplash.com/photo-1541099649105-f69ad21f3246?auto=format&fit=crop&w=800&q=80",
  ),
  ItemModel(
    id: "7",
    title: "Gaming Laptop",
    description:
        "Powerful gaming laptop with RTX graphics, 16GB RAM, and 1TB SSD for smooth gaming performance.",
    category: "Electronics",
    price: 19500,
    image:
        "https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=800&q=80",
  ),
  ItemModel(
    id: "8",
    title: "Men’s Luxury Watch",
    description:
        "Elegant stainless steel wristwatch with automatic movement and water resistance up to 50m.",
    category: "Accessories",
    price: 3200,
    image:
        "https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=800&q=80",
  ),
  ItemModel(
    id: "9",
    title: "Perfume Noir Intense",
    description:
        "Long-lasting perfume with warm notes of amber and vanilla for an unforgettable scent.",
    category: "Fragrance",
    price: 750,
    image:
        "https://images.unsplash.com/photo-1610173826043-7b4c59e2a3e6?auto=format&fit=crop&w=800&q=80",
  ),

  ItemModel(
    id: "10",
    title: "Stylish Sunglasses",
    description:
        "UV400-protected polarized sunglasses with a modern and comfortable frame design.",
    category: "Accessories",
    price: 500,
    image:
        "https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?auto=format&fit=crop&w=800&q=80",
  ),
];
