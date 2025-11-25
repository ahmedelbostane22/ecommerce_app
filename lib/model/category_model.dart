import 'package:ecommerce_app/constant/AppColors.dart';
import 'package:flutter/cupertino.dart';

class CategoryModel {
  final String id;
  final String name;
  final int itemCount;
  final Color bgColor;
  final Color textColor;

  CategoryModel({
    required this.bgColor,
    required this.id,
    required this.itemCount,
    required this.name,
    required this.textColor,
  });





// to mop
  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};

    result.addAll({'id': id});
    result.addAll({'name': name});
    result.addAll({'itemCount': itemCount});
    result.addAll({'bgColor': bgColor.value});
    result.addAll({'textColor': textColor.value});
    
    return result;
  }
// from map
 factory CategoryModel.fromMap(Map<String, dynamic> map) {
  // تأكد إن القيم النصية تتحول إلى int علشان Color يقبلها
  String bgColorString = map['bgColor'] ?? 'FFFFFF';
  String textColorString = map['textColor'] ?? '000000';

  // لو مفيش علامة # أو 0xFF نضيفها يدوي
  int bgColorValue = int.parse(bgColorString.contains('0x') 
      ? bgColorString 
      : '0xFF$bgColorString');

  int textColorValue = int.parse(textColorString.contains('0x')
      ? textColorString 
      : '0xFF$textColorString');

  return CategoryModel(
    id: map['id'] ?? '',
    name: map['name'] ?? '',
    itemCount: map['itemCount']?.toInt() ?? 0,
    bgColor: Color(bgColorValue),
    textColor: Color(textColorValue),
  );
}




}

List<CategoryModel> categoryModel = [
  CategoryModel(
    id: "1",
    name: "Clothes",
    itemCount: 200,
    bgColor: const Color(0xFF1976D2), // أزرق أنيق
    textColor: CupertinoColors.white,
  ),
  CategoryModel(
    id: "2",
    name: "Electronics",
    itemCount: 250,
    bgColor: const Color(0xFF388E3C), // أخضر غامق احترافي
    textColor: CupertinoColors.white,
  ),
  CategoryModel(
    id: "3",
    name: "Grocery",
    itemCount: 300,
    bgColor: const Color(0xFFF57C00), // برتقالي قوي
    textColor: CupertinoColors.white,
  ),
  CategoryModel(
    id: "4",
    name: "Home & Kitchen",
    itemCount: 150,
    bgColor: const Color(0xFF6A1B9A), // بنفسجي غامق فخم
    textColor: CupertinoColors.white,
  ),
  CategoryModel(
    id: "5",
    name: "Books",
    itemCount: 120,
    bgColor: const Color(0xFFD32F2F), // أحمر غامق جذاب
    textColor: CupertinoColors.white,
  ),

  CategoryModel(
    id: "6",
    name: "Toys",
    itemCount: 180,
    bgColor: AppColors.primaryColor, // لون مميز من الثيم
    textColor: CupertinoColors.white,
  ),
  CategoryModel(
    id: "7",
    name: "Sports",
    itemCount: 220,
    bgColor: const Color(0xFF00796B), // فيروزي أنيق
    textColor: CupertinoColors.white,
  ),
];

