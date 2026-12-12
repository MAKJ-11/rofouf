
import 'package:rofouf/Book.dart';
import 'package:flutter/material.dart';

class BorrowItem {
  final Book book;
  int count;
  DateTime returnDate;

  BorrowItem({required this.book, this.count = 1, required this.returnDate});
}

// سلة الاستعارة المشتركة بين صفحات التطبيق.
final List<BorrowItem> borrowingCart = [];

void addBookToBorrowCart(Book book) {
  final index = borrowingCart.indexWhere((item) => identical(item.book, book));
  if (index >= 0) {
    if (borrowingCart[index].count < book.quantity) {
      borrowingCart[index].count++;
    }
  } else if (book.quantity > 0) {
    final now = DateTime.now();
    borrowingCart.add(
      BorrowItem(
        book: book,
        count: 1,
        returnDate: DateTime(now.year, now.month, now.day),
      ),
    );
  }
}

class BorrowItems extends StatefulWidget {
  final Book? selectedBook;
  final bool fromCart;

  const BorrowItems({super.key, this.selectedBook, this.fromCart = false});

  @override
  State<BorrowItems> createState() => _BorrowItemsState();
}

class _BorrowItemsState extends State<BorrowItems> {
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _streetController = TextEditingController();

  String _paymentMethod = 'cash';
  late List<BorrowItem> _items;

  DateTime get _startday {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  @override
  void initState() {
    super.initState();
    final today = _startday;
    _items = widget.fromCart ? List<BorrowItem>.from(borrowingCart) : [];

    if (!widget.fromCart && widget.selectedBook != null && widget.selectedBook!.quantity > 0) {
      _items.add(
        BorrowItem(book: widget.selectedBook!, count: 1, returnDate: today),
      );
    }
  }

  @override
  void dispose() {
    _cityController.dispose();
    _streetController.dispose();
    super.dispose();
  }

  String _displayDate(DateTime date) {
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '${date.year}/$m/$d';
  }

  Future<void> _pickReturnDate(BorrowItem borrowBook) async {
    final firstDate = _startday;
    final safeDate = borrowBook.returnDate.isBefore(firstDate)
        ? firstDate
        : borrowBook.returnDate;
    final picked = await showDatePicker(
      context: context,
      initialDate: safeDate,
      firstDate: firstDate,
      lastDate: firstDate.add(const Duration(days: 14)),
    );
    if (picked != null) {
      setState(() {
        borrowBook.returnDate = picked;
      });
    }
  }

  int get _totalBooksCount => _items.fold(0, (sum, item) => sum + item.count);

  double get _totalPrice =>
      _items.fold(0.0, (sum, item) => sum + (item.book.price * item.count));

  void _borrowRequest() {
    final city = _cityController.text.trim();
    final street = _streetController.text.trim();
    if (city.isEmpty || street.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'يرجى ادخال المدينة والشارع',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Color(0xFFc53030),
        ),
      );
      return;
    }
    for (final item in _items) {
      if (item.book.quantity < item.count) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('الكمية المتاحة من ${item.book.title} لا تكفي'),
            backgroundColor: const Color(0xFFC53030),
          ),
        );
        return;
      }
    }
    for (final item in _items) {
      item.book.quantity -= item.count;
    }
    borrowingCart.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'تم إرسال طلب الاستعارة بنجاح',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Color(0xFF1F2A37),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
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
          'طلب الاستعارة',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E2B37),
            fontSize: 20,
          ),
        ),
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'الكتب المختارة',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E2B37),
                ),
              ),
              const SizedBox(height: 10),
              if (_items.isEmpty)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: const Color(0xFFEDE6DA)),
                  ),
                  child: const Text(
                    'لا توجد كتب مختارة حالياً',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Color(0xFF8A8175)),
                  ),
                )
              else
                ...List.generate(_items.length, (i) {
                  final item = _items[i];
                  final maxquantity = item.book.quantity > 0
                      ? item.book.quantity
                      : 1;
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: const Color(0xFFEDE6DA)),
                    ),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 64,
                              height: 92,
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: item.book.coverColor,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: Text(
                                  item.book.title,
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.book.title,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF1E2B37),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    item.book.author,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Color(0xFF8A8175),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    children: [
                                      _QuantityButton(
                                        icon: Icons.remove,
                                        onTap: () {
                                          if (item.count > 1) {
                                            setState(() => item.count--);
                                          }
                                        },
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 14,
                                        ),
                                        child: Text(
                                          '${item.count}',
                                          style: const TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF1E2B37),
                                          ),
                                        ),
                                      ),
                                      _QuantityButton(
                                        icon: Icons.add,
                                        onTap: () {
                                          if (item.count < maxquantity) {
                                            setState(() => item.count++);
                                          }
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  _items.removeAt(i);
                                });
                              },
                              icon: const Icon(
                                Icons.delete_outline_rounded,
                                color: Color(0xFFC53030),
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => _pickReturnDate(item),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF9F6F0),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xFFEDE6DA),
                              ),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.calendar_today_outlined,
                                  size: 16,
                                  color: Color(0xFF8A8175),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'تاريخ الإرجاع: ${_displayDate(item.returnDate)}',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Color(0xFF1E2B37),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const Spacer(),
                                const Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  color: Color(0xFF8A8175),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFFEDE6DA)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'معلومات الموقع',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E2B37),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _cityController,
                      decoration: _inputDecoration(
                        'المدينة',
                        Icons.location_city_rounded,
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _streetController,
                      decoration: _inputDecoration(
                        'الحي والشارع',
                        Icons.place_outlined,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFFEDE6DA)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'معلومات الدفع',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E2B37),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _PaymentOptionTile(
                      title: 'الدفع عند الاستلام',
                      icon: Icons.payments_outlined,
                      selected: _paymentMethod == 'cash',
                      onTap: () => setState(() => _paymentMethod = 'cash'),
                    ),
                    const SizedBox(height: 10),
                    _PaymentOptionTile(
                      title: 'تحويل بنكي',
                      icon: Icons.account_balance_outlined,
                      selected: _paymentMethod == 'transfer',
                      onTap: () => setState(() => _paymentMethod = 'transfer'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFEDE6DA).withValues(alpha: 0.75),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFFE3DACB)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'ملخص الطلب',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E2B37),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'عدد الكتب',
                          style: TextStyle(
                            fontSize: 13,
                            color: Color(0xFF5A534A),
                          ),
                        ),
                        Text(
                          '$_totalBooksCount',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E2B37),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ..._items.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              item.book.title,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFF5A534A),
                              ),
                            ),
                            Text(
                              '${(item.book.price * item.count).toInt()} ل.س',
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1E2B37),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Divider(color: Color(0xFFD8CEBE), height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'الإجمالي',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E2B37),
                          ),
                        ),
                        Text(
                          '${_totalPrice.toInt()} ل.س',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E2B37),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: _items.isEmpty ? null : _borrowRequest,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E2B37),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'إرسال الطلب',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFFB5ADA2), fontSize: 13),
      prefixIcon: Icon(icon, color: const Color(0xFF8A8175), size: 20),
      filled: true,
      fillColor: const Color(0xFFFDFCFA),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFEDE6DA)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF1E2B37)),
      ),
    );
  }
}

class _QuantityButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _QuantityButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: const Color(0xFFF6F3EE),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFE5DDD0)),
        ),
        child: Icon(icon, size: 16, color: const Color(0xFF1E2B37)),
      ),
    );
  }
}

class _PaymentOptionTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _PaymentOptionTile({
    required this.title,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFFFDFCFA),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? const Color(0xFF1E2B37) : const Color(0xFFEDE6DA),
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              selected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              size: 20,
              color: selected
                  ? const Color(0xFF1E2B37)
                  : const Color(0xFF8A8175),
            ),
            const SizedBox(width: 10),
            Icon(icon, size: 20, color: const Color(0xFFC25934)),
            const SizedBox(width: 10),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1E2B37),
              ),
            ),
          ],
        ),
      ),
    );
  }
}