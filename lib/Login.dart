import 'package:rofouf/appuser.dart';
import 'package:rofouf/mainnavigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _isNewAccount = false;

  String? _nameError;
  String? _phoneError;
  String? _passwordError;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F3EE),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Column(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E2B37),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Image.asset(
                      'images/logo.jpg',
                      width: 72,
                      height: 72,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'رفوف',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E2B37),
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'أهلاً بك، سجّل دخولك للمتابعة',
                  style: TextStyle(fontSize: 15, color: Color(0xFF8A8175)),
                ),
                const SizedBox(height: 22),
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: const Color(0xFFEDE6DA)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: ChoiceChip(
                              label: const SizedBox(
                                width: double.infinity,
                                child: Text(
                                  'تسجيل الدخول',
                                  textAlign: TextAlign.center,
                                  softWrap: false,
                                  overflow: TextOverflow.visible,
                                ),
                              ),
                              labelPadding: const EdgeInsets.symmetric(
                                horizontal: 4,
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              selected: !_isNewAccount,
                              onSelected: (value) => setState(() {
                                _isNewAccount = false;
                                _nameController.clear();
                                _phoneController.clear();
                                _passwordController.clear();
                                _nameError = null;
                                _phoneError = null;
                                _passwordError = null;
                              }),
                              selectedColor: const Color(0xFF1E2B37),
                              backgroundColor: const Color(0xFFF9F6F0),
                              labelStyle: TextStyle(
                                color: !_isNewAccount
                                    ? Colors.white
                                    : const Color(0xFF1E2B37),
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                              showCheckmark: false,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: ChoiceChip(
                              label: const SizedBox(
                                width: double.infinity,
                                child: Text(
                                  'حساب جديد',
                                  textAlign: TextAlign.center,
                                  softWrap: false,
                                  overflow: TextOverflow.visible,
                                ),
                              ),
                              labelPadding: const EdgeInsets.symmetric(
                                horizontal: 4,
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              selected: _isNewAccount,
                              onSelected: (value) => setState(() {
                                _isNewAccount = true;
                                _nameController.clear();
                                _phoneController.clear();
                                _passwordController.clear();
                                _nameError = null;
                                _phoneError = null;
                                _passwordError = null;
                              }),
                              selectedColor: const Color(0xFF1E2B37),
                              backgroundColor: const Color(0xFFF9F6F0),
                              labelStyle: TextStyle(
                                color: _isNewAccount
                                    ? Colors.white
                                    : const Color(0xFF1E2B37),
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                              showCheckmark: false,
                            ),
                          ),
                        ],
                      ),

                      if (_isNewAccount) ...[
                        const SizedBox(height: 20),
                        const Text(
                          'الاسم',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF1E2B37),
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _nameController,
                          decoration: InputDecoration(
                            hintText: 'أدخل اسمك',
                            filled: true,
                            fillColor: const Color(0xFFF9F6F0),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide(
                                color: _nameError != null
                                    ? Colors.red
                                    : const Color(0xFFEDE6DA),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                              borderSide: BorderSide(
                                color: _nameError != null
                                    ? Colors.red
                                    : const Color(0xFF1E2B37),
                              ),
                            ),
                          ),
                        ),
                        if (_nameError != null) ...[
                          const SizedBox(height: 6),
                          Text(
                            _nameError!,
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ],

                      const SizedBox(height: 20),
                      const Text(
                        'رقم الجوال',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1E2B37),
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _phoneController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        decoration: InputDecoration(
                          hintText: '09xxxxxxxx',
                          prefixIcon: const Icon(
                            Icons.phone_rounded,
                            color: Color(0xFF8A8175),
                          ),
                          filled: true,
                          fillColor: const Color(0xFFF9F6F0),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide(
                              color: _phoneError != null
                                  ? Colors.red
                                  : const Color(0xFFEDE6DA),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide(
                              color: _phoneError != null
                                  ? Colors.red
                                  : const Color(0xFF1E2B37),
                            ),
                          ),
                        ),
                      ),
                      if (_phoneError != null) ...[
                        const SizedBox(height: 6),
                        Text(
                          _phoneError!,
                          style: const TextStyle(
                            color: Colors.red,
                            fontSize: 12,
                          ),
                        ),
                      ],

                      const SizedBox(height: 20),
                      const Text(
                        'كلمة المرور',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1E2B37),
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        decoration: InputDecoration(
                          hintText: 'password',
                          prefixIcon: const Icon(
                            Icons.lock_outline_rounded,
                            color: Color(0xFF8A8175),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_off_rounded
                                  : Icons.visibility_rounded,
                              color: const Color(0xFF8A8175),
                            ),
                            onPressed: () => setState(
                              () => _obscurePassword = !_obscurePassword,
                            ),
                          ),
                          filled: true,
                          fillColor: const Color(0xFFF9F6F0),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide(
                              color: _passwordError != null
                                  ? Colors.red
                                  : const Color(0xFFEDE6DA),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide(
                              color: _passwordError != null
                                  ? Colors.red
                                  : const Color(0xFF1E2B37),
                            ),
                          ),
                        ),
                      ),
                      if (_passwordError != null) ...[
                        const SizedBox(height: 6),
                        Text(
                          _passwordError!,
                          style: const TextStyle(
                            color: Colors.red,
                            fontSize: 12,
                          ),
                        ),
                      ],
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: () {
                            final name = _nameController.text.trim();
                            final phone = _phoneController.text.trim();
                            final password = _passwordController.text.trim();

                            setState(() {
                              _nameError = null;
                              _phoneError = null;
                              _passwordError = null;

                              if (_isNewAccount && name.isEmpty) {
                                _nameError = 'الحقل فارغ، يرجى كتابة الاسم';
                              }

                              if (phone.isEmpty) {
                                _phoneError =
                                    'الحقل فارغ، يرجى كتابة رقم الجوال';
                              } else if (phone.length != 10) {
                                _phoneError = 'رقم الجوال يجب أن يكون 10 أرقام';
                              }

                              if (password.isEmpty) {
                                _passwordError =
                                    'الحقل فارغ، يرجى كتابة كلمة المرور';
                              }
                            });

                            if (_nameError != null ||
                                _phoneError != null ||
                                _passwordError != null) {
                              return;
                            }

                            if (_isNewAccount) {
                              final existingIndex = appUsers.indexWhere(
                                (val) => val.phone == phone,
                              );
                              if (existingIndex != -1) {
                                setState(() {
                                  _phoneError = 'رقم الجوال مسجل مسبقاً';
                                });
                                return;
                              }
                              final newUser = AppUser(
                                name: name,
                                phone: phone,
                                password: password,
                              );
                              appUsers.add(newUser);
                              currentUser = newUser;
                            } else {
                              final matchedUser = appUsers
                                  .where((val) =>
                                        val.phone == phone &&
                                        val.password == password )
                                  
                                  .firstOrNull;
                              if (matchedUser == null) {
                                setState(() {
                                  _passwordError = 'بيانات الدخول غير صحيحة';
                                });
                                return;
                              }
                              currentUser = matchedUser;
                            }

                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const MainNavigation(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1E2B37),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: Text(
                            _isNewAccount ? 'انشاء حساب' : 'تسجيل الدخول',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}