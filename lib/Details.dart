import 'package:rofouf/BorrowItem.dart';
import 'package:rofouf/Book.dart';
import 'package:flutter/material.dart';

class Details extends StatefulWidget {
  final Book book;

  const Details({super.key, required this.book});

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  @override
  Widget build(BuildContext context) {
    final bool canBorrow = widget.book.quantity > 0;
    return Scaffold(
      backgroundColor: const Color(0xFFF6F3EE),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF6F3EE),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Color(0xFF1E2B37)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'تفاصيل الكتاب',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E2B37),
            fontSize: 18,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: IconButton(
              icon: Icon(
                widget.book.isFavorite
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
                color: widget.book.isFavorite
                    ? const Color(0xFFC25934)
                    : const Color(0xFF1E2B37),
              ),
              onPressed: () {
                setState(() {
                  widget.book.isFavorite = !widget.book.isFavorite;
                });
              },
            ),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          vertical: 36,
                          horizontal: 20,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEDE6DA),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Center(
                          child: Container(
                            width: 140,
                            height: 200,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: widget.book.coverColor,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  widget.book.title,
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFEDE6DA),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            widget.book.category,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF5A534A),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          widget.book.title,
                          style: const TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E2B37),
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          widget.book.author,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Color(0xFF8A8175),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: _information(
                              'السعر',
                              '${widget.book.price.toInt()} ل.س',
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _information(
                              'الكمية المتاحة',
                              '${widget.book.quantity} نسخ',
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _information(
                              'الحالة',
                              widget.book.status,
                              textColor: widget.book.status == 'متاح'
                                  ? const Color(0xFF1F7A4C)
                                  : const Color(0xFFC53030),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: const Color(0xFFEDE6DA)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'نبذة عن الكتاب',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Color(0xFF1E2B37),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              widget.book.description,
                              style: const TextStyle(
                                color: Color(0xFF5A534A),
                                height: 1.6,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton.icon(
                  onPressed: canBorrow
                      ? () {
                          addBookToBorrowCart(widget.book);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('تمت إضافة الكتاب إلى سلة الاستعارة'),
                              backgroundColor: Color(0xFF1E2B37),
                            ),
                          );
                        }
                      : null,
                  icon: const Icon(Icons.add_shopping_cart_rounded, size: 22),
                  label: Text(
                    canBorrow ? 'أضف إلى السلة' : 'غير متوفر حاليا',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E2B37),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _information(String title, String value, {Color? textColor}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEDE6DA)),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 12, color: Color(0xFF8A8175)),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: textColor ?? const Color(0xFF1E2B37),
            ),
          ),
        ],
      ),
    );
  }
}