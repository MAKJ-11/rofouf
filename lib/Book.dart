import 'package:flutter/material.dart';

class Book {
  final String title;
  final String author;
  final String category;
  final double price;
  int quantity;
  final String description;
  final Color coverColor;
  bool isFavorite;

  Book({
    required this.title,
    required this.author,
    required this.category,
    required this.price,
    required this.quantity,
    required this.description,
    this.coverColor = const Color(0xFF1E2B37),
    this.isFavorite = false,
  });
  String get status => quantity > 0 ? 'متاح' : 'غير متاح';

  void decreaseQuantity(int amount) {
    if (amount <= 0) return;
    quantity -= amount;
    if (quantity < 0) quantity = 0;
  }
}

final List<Book> books = [
  Book(
    title: 'ظلال الورق',
    author: 'سلمى الحربي',
    category: 'روايات',
    price: 25,
    quantity: 4,
    description: 'رواية هادئة تتبع قصة فتاة ورثت مكتبة قديمة في حي عتيق، وتكتشف بين صفحاتها رسائل منسية تكشف أسرار عائلتها.',
    coverColor: const Color(0xFF1E2B37),
    isFavorite: false,
  ),
  Book(
    title: 'ديوان دمشقي',
    author: 'نزار قباني',
    category: 'شعر',
    price: 25,
    quantity: 4,
    description: 'مجموعة مختارة من القصائد الشعرية التي تمزج الحنين و الذاكرة بروح المكان',
    coverColor: const Color(0xFF6D4C41),
    isFavorite: false,
  ),
  Book(
    title: 'مدينة الحروف',
    author: 'أحمد المنصور',
    category: 'روايات',
    price: 30,
    quantity: 1,
    description: 'عمل سردي يستكشف تحولات مدينة قديمة عبر حكايات سكانها ودفاترهم اليومية.',
    coverColor: const Color(0xFFC5704A),
    isFavorite: false,
  ),
  Book(
    title: 'رحلة إلى الشمال',
    author: 'ليلى الخطيب',
    category: 'روايات',
    price: 28,
    quantity: 4,
    description: 'رحلة إنسانية بين المدن والطرقات تبحث فيها الشخصية عن ذاتها وما تركته خلفها.',
    coverColor: const Color(0xFF4F7CA4),
    isFavorite: false,
  ),
  Book(
    title: 'أساسيات البرمجة',
    author: 'خالد العمر',
    category: 'علوم',
    price: 40,
    quantity: 5,
    description:
        'مدخل عملي ومنظم لفهم المفاهيم الأساسية للبرمجة وهيكلة الخوارزميات.',
    coverColor: const Color(0xFF32527B),
    isFavorite: false,
  ),
  Book(
    title: 'تاريخ الأندلس',
    author: 'يوسف النجار',
    category: 'تاريخ',
    price: 35,
    quantity: 0,
    description: 'قراءة تاريخية في الحضارة والعمارة والآداب في الأندلس عبر عصورها المختلفة.',
    coverColor: const Color(0xFF3E7C59),
    isFavorite: false,
  ),
];

List<Book> getFavoriteBooks() {
  return books.where((book) => book.isFavorite).toList();
}