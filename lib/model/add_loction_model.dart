class AddLocationModel {
  final String id;
  final String country;
  final String city;
  final String street;
  final String? image;
  final bool isChosen ;

  AddLocationModel(
   {
    required this.id,
    required this.country,
    required this.city,
    required this.street,
    this.image, 
     this.isChosen =false, 
     
    
  });
  copyWith({
    String? id,
    String? country,
    String? city,
    String? street,
    String? image,
    bool? isChosen,

  })
  {
    return AddLocationModel(
      id: id ?? this.id,
      country: country ?? this.country,
      city: city ?? this.city,
      street: street ?? this.street,
      image: image ?? this.image,
      isChosen: isChosen ?? this.isChosen,
    );
  }
  //toMap
   Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};
    result.addAll({'id': id});
    result.addAll({'country': country});
    result.addAll({'city': city});
    result.addAll({'street': street});
    result.addAll({'image': image});
    result.addAll({'isChosen': isChosen});
    return result;
  }
  //fromMap
  factory AddLocationModel.fromMap(Map<String, dynamic> map) {
    return AddLocationModel(
      id: map['id'] ?? '',
      country: map['country'] ?? '',
      city: map['city'] ?? '',
      street: map['street'] ?? '',
      image: map['image'] ?? '',
      isChosen: map['isChosen'] ?? false,
    );
  }


  static List<AddLocationModel> locationList = [
    AddLocationModel(
      id: "1",
      country: "Egypt",
      city: "Cairo",
      street: "Giza",
      image:
          "https://www.guidingtech.com/wp-content/uploads/Google-Photos-Heat-Map-768x1534.jpg"
    ),
    AddLocationModel(
      id: "2",
      country: "Egypt",
      city: "Mansoura",
      street: "Ahmed Maher",
      image:
          "https://images.unsplash.com/photo-1581090700227-1e37b190418e?auto=format&fit=crop&w=800&q=80",
    ),
  ];

 
}
