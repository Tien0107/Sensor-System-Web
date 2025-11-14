import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isRegister = false;
  bool showPassword = false;
  bool loading = false;
  String error = '';

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();

  Future<void> handleSubmit() async {
    setState(() {
      loading = true;
      error = '';
    });

    await Future.delayed(const Duration(seconds: 1)); // giả lập API

    if (!isRegister) {
      if (_emailController.text == "admin@gmail.com" &&
          _passwordController.text == "123456") {
        if (mounted) {
          Navigator.pushReplacementNamed(context, "/dashboard");
        }
      } else {
        setState(() {
          error = "Sai email hoặc mật khẩu";
        });
      }
    } else {
      if (_nameController.text.isEmpty ||
          _emailController.text.isEmpty ||
          _passwordController.text.isEmpty) {
        setState(() {
          error = "Vui lòng nhập đầy đủ thông tin";
        });
      } else {
        if (mounted) {
          Navigator.pushReplacementNamed(context, "/dashboard");
        }
      }
    }

    setState(() {
      loading = false;
    });
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    bool isPassword = false,
    bool isNumber = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword && !showPassword,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.grey.shade50,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        suffixIcon:
            isPassword
                ? IconButton(
                  icon: Icon(
                    showPassword ? Icons.visibility_off : Icons.visibility,
                    color: Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      showPassword = !showPassword;
                    });
                  },
                )
                : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4facfe), Color(0xFF00f2fe)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Card(
              elevation: 12,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      radius: 36,
                      backgroundColor: Colors.blue.shade100,
                      child: const Icon(
                        Icons.sensors,
                        size: 40,
                        color: Colors.blue,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      isRegister ? "Đăng ký tài khoản" : "Đăng nhập",
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isRegister
                          ? "Tạo tài khoản mới để truy cập hệ thống"
                          : "Quản lý trạm và cảm biến của bạn",
                      style: TextStyle(color: Colors.grey.shade600),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),

                    // Form
                    if (isRegister)
                      _buildTextField(
                        label: "Họ và tên",
                        controller: _nameController,
                      ),
                    if (isRegister) const SizedBox(height: 12),

                    _buildTextField(
                      label: "Email",
                      controller: _emailController,
                    ),
                    const SizedBox(height: 12),

                    if (isRegister)
                      _buildTextField(
                        label: "Tuổi",
                        controller: _ageController,
                        isNumber: true,
                      ),
                    if (isRegister) const SizedBox(height: 12),

                    _buildTextField(
                      label: "Mật khẩu",
                      controller: _passwordController,
                      isPassword: true,
                    ),
                    const SizedBox(height: 16),

                    if (error.isNotEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.red.shade50,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.red.shade200),
                        ),
                        child: Text(
                          error,
                          style: const TextStyle(color: Colors.red),
                        ),
                      ),
                    if (error.isNotEmpty) const SizedBox(height: 16),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: loading ? null : handleSubmit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child:
                            loading
                                ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                                : Text(isRegister ? "Đăng ký" : "Đăng nhập"),
                      ),
                    ),
                    const SizedBox(height: 12),

                    TextButton(
                      onPressed: () {
                        setState(() {
                          isRegister = !isRegister;
                          error = '';
                          _emailController.clear();
                          _passwordController.clear();
                          _nameController.clear();
                          _ageController.clear();
                        });
                      },
                      child: Text(
                        isRegister
                            ? "Đã có tài khoản? Đăng nhập"
                            : "Chưa có tài khoản? Đăng ký",
                        style: const TextStyle(color: Colors.blue),
                      ),
                    ),

                    if (!isRegister) ...[
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
