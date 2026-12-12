import 'package:rofouf/BorrowItem.dart';
import 'package:flutter/material.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  static const Color navy = Color(0xFF1E2B37);
  static const Color cream = Color(0xFFF6F3EE);
  static const Color border = Color(0xFFEDE6DA);

  int get totalCount => borrowingCart.fold(0, (sum, item) => sum + item.count);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: cream,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: navy),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'سلة الاستعارة',
          style: TextStyle(color: navy, fontWeight: FontWeight.bold),
        ),
        actions: [
          if (borrowingCart.isNotEmpty)
            IconButton(
              tooltip: 'إفراغ السلة',
              onPressed: () => setState(borrowingCart.clear),
              icon: const Icon(Icons.delete_sweep_outlined, color: navy),
            ),
        ],
      ),
      body: borrowingCart.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.shopping_basket_outlined, size: 72, color: Color(0xFFB5ADA2)),
                  SizedBox(height: 12),
                  Text('السلة فارغة حالياً', style: TextStyle(color: navy, fontSize: 17, fontWeight: FontWeight.bold)),
                  SizedBox(height: 6),
                  Text('أضف الكتب التي تريد استعارتها من صفحة التفاصيل', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFF8A8175))),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: borrowingCart.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final item = borrowingCart[index];
                      return Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: border),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 58,
                              height: 82,
                              alignment: Alignment.center,
                              padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(color: item.book.coverColor, borderRadius: BorderRadius.circular(10)),
                              child: Text(item.book.title, textAlign: TextAlign.center, maxLines: 3, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item.book.title, style: const TextStyle(color: navy, fontWeight: FontWeight.bold, fontSize: 15)),
                                  const SizedBox(height: 4),
                                  Text(item.book.author, style: const TextStyle(color: Color(0xFF8A8175), fontSize: 12)),
                                  const SizedBox(height: 8),
                                  Text('المتاح: ${item.book.quantity} نسخة', style: const TextStyle(color: Color(0xFF5A534A), fontSize: 12)),
                                  const SizedBox(height: 7),
                                  Row(
                                    children: [
                                      _roundButton(Icons.remove, () {
                                        setState(() {
                                          if (item.count > 1) {
                                            item.count--;
                                          } else {
                                            borrowingCart.removeAt(index);
                                          }
                                        });
                                      }),
                                      Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: Text('${item.count}', style: const TextStyle(color: navy, fontWeight: FontWeight.bold))),
                                      _roundButton(Icons.add, () {
                                        if (item.count < item.book.quantity) {
                                          setState(() => item.count++);
                                        } else {
                                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('وصلت للكمية المتاحة من هذا الكتاب')));
                                        }
                                      }),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip: 'حذف الكتاب',
                              onPressed: () => setState(() => borrowingCart.removeAt(index)),
                              icon: const Icon(Icons.delete_outline_rounded, color: Color(0xFFC25934)),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
                  decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: border))),
                  child: Column(
                    children: [
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('عدد النسخ المختارة', style: TextStyle(color: Color(0xFF5A534A))), Text('$totalCount', style: const TextStyle(color: navy, fontWeight: FontWeight.bold))]),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: borrowingCart.isEmpty ? null : () {
                            Navigator.push(context, MaterialPageRoute(builder: (_) => const BorrowItems(fromCart: true))).then((_) => setState(() {}));
                          },
                          style: ElevatedButton.styleFrom(backgroundColor: navy, foregroundColor: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13))),
                          child: const Text('متابعة طلب الاستعارة', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _roundButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(width: 28, height: 28, decoration: BoxDecoration(color: const Color(0xFFF6F3EE), borderRadius: BorderRadius.circular(20)), child: Icon(icon, size: 16, color: navy)),
    );
  }
}