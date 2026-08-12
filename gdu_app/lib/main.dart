import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GDU App',
      theme: ThemeData(
        fontFamily: 'Roboto',
      ),
      // TẠO KHUNG ĐIỆN THOẠI ẢO BAO BỌC TOÀN BỘ APP TRÊN WEB
      builder: (context, child) {
        return Scaffold(
          // Màu nền ngoài cùng của màn hình máy tính (trình duyệt)
          backgroundColor: Colors.grey.shade900, 
          body: Center(
            child: Container(
              // Kích thước chuẩn của iPhone 13/14
              width: 390,
              height: 844,
              decoration: BoxDecoration(
                color: Colors.white,
                // Bo tròn góc khung điện thoại
                borderRadius: BorderRadius.circular(40),
                // Tạo viền đen giống vỏ điện thoại
                border: Border.all(color: Colors.black, width: 8),
                // Tạo bóng đổ cho khung điện thoại nổi bật lên
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.5),
                    blurRadius: 20,
                    spreadRadius: 5,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              // ClipRRect cắt đi các phần màn hình bị dư ra ngoài góc bo tròn
              child: ClipRRect(
                borderRadius: BorderRadius.circular(32), 
                child: child!,
              ),
            ),
          ),
        );
      },
      // Màn hình khởi chạy đầu tiên là LoginScreen
      home: const LoginScreen(),
    );
  }
}

// ==========================================
// MÀN HÌNH ĐĂNG NHẬP GDU
// ==========================================
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obscurePassword = true;

  final Color _primaryYellow = const Color(0xFFEBB740);
  final Color _inputFillColor = const Color(0xFF222222).withOpacity(0.85);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.network(
              'https://images.unsplash.com/photo-1541339907198-e08756dedf3f?ixlib=rb-1.2.1&auto=format&fit=crop&w=1000&q=80',
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.65),
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        color: Colors.white,
                        child: Image.network(
                          'https://giadinh.edu.vn/upload/photo/logo-3-3171.png',
                          height: 80,
                          errorBuilder: (context, error, stackTrace) => 
                              const Icon(Icons.school, size: 80, color: Colors.blue),
                        ),
                      ),
                    ),
                    const SizedBox(height: 50),
                    const Text(
                      'EMAIL',
                      style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.0),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: _inputFillColor,
                        hintText: 'Nhập email của bạn',
                        hintStyle: const TextStyle(color: Colors.grey),
                        prefixIcon: const Icon(Icons.mail_outline, color: Colors.grey),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'MẬT KHẨU',
                          style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.0),
                        ),
                        Text(
                          'Quên mật khẩu?',
                          style: TextStyle(color: _primaryYellow, fontSize: 12, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      obscureText: _obscurePassword,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: _inputFillColor,
                        hintText: '••••••••',
                        hintStyle: const TextStyle(color: Colors.grey),
                        prefixIcon: const Icon(Icons.lock_outline, color: Colors.grey),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                            color: Colors.grey,
                          ),
                          onPressed: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                        ),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                      ),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () {
                        // CHUYỂN HƯỚNG SANG MÀN HÌNH CHÍNH SAU KHI NHẤN LOG IN
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => const GridViewExample()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primaryYellow,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Text(
                        'LOG IN',
                        style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1.0),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(child: Divider(color: Colors.grey.shade600)),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.0),
                          child: Text('HOẶC', style: TextStyle(color: Colors.white70, fontSize: 12)),
                        ),
                        Expanded(child: Divider(color: Colors.grey.shade600)),
                      ],
                    ),
                    const SizedBox(height: 24),
                    OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.g_mobiledata, color: Colors.white, size: 28),
                      label: const Text('Tiếp tục với Google', style: TextStyle(color: Colors.white, fontSize: 14)),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: BorderSide(color: Colors.grey.shade700),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.apple, color: Colors.white, size: 24),
                      label: const Text('Tiếp tục với Apple', style: TextStyle(color: Colors.white, fontSize: 14)),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: BorderSide(color: Colors.grey.shade700),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                    ),
                    const SizedBox(height: 32),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('Chưa có tài khoản? ', style: TextStyle(color: Colors.white70, fontSize: 14)),
                        Text('Đăng ký ngay', style: TextStyle(color: _primaryYellow, fontWeight: FontWeight.bold, fontSize: 14)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// MÀN HÌNH CHÍNH (CÓ BOTTOM NAVIGATION BAR)
// ==========================================
class GridViewExample extends StatefulWidget {
  const GridViewExample({super.key});

  @override
  State<GridViewExample> createState() => _GridViewExampleState();
}

class _GridViewExampleState extends State<GridViewExample> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget _buildGridView() {
    return GridView.count(
      crossAxisCount: 4,
      crossAxisSpacing: 8.0,
      mainAxisSpacing: 8.0,
      padding: const EdgeInsets.all(8.0),
      children: List.generate(
        16,
        (index) => ClipRRect(
          borderRadius: BorderRadius.circular(8.0),
          child: Image.asset(
            index % 2 == 0 ? 'assets/images.jpeg' : 'assets/images_2.jpeg',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(color: Colors.grey),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      _buildGridView(),
      const MyScreen(),
      const HomeScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: SizedBox(
          height: 40,
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search...',
              prefixIcon: const Icon(Icons.search, size: 20),
              contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 10),
              filled: true,
              fillColor: Colors.grey.shade200,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              debugPrint('Cart icon tapped');
            },
          ),
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              debugPrint('Profile icon tapped');
            },
          ),
        ],
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_on),
            label: 'Grid',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.touch_app),
            label: 'Counter',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
        ],
      ),
    );
  }
}

class MyScreen extends StatefulWidget {
  const MyScreen({super.key});

  @override
  State<MyScreen> createState() => _MyScreenState();
}

class _MyScreenState extends State<MyScreen> {
  String _text = 'Hello, Flutter!';
  int counter = 0;

  void updateText() {
    setState(() {
      _text = 'Button Pressed Again!';
      counter++;
      _text = 'Button Pressed $counter times!';
      if (counter >= 10) {
        counter = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            Text(
              _text,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            CupertinoButton(
              onPressed: updateText,
              child: const Text('Update Text'),
            ),
            const SizedBox(height: 20),
            Image.asset(
              'assets/images.jpeg',
              width: 200,
              height: 200,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(width: 200, height: 200, color: Colors.grey),
            ),
            const SizedBox(height: 40),
            ClipRRect(
              borderRadius: BorderRadius.circular(10.0),
              child: Image.asset(
                'assets/images.jpeg',
                width: 200,
                height: 200,
                errorBuilder: (context, error, stackTrace) => Container(width: 200, height: 200, color: Colors.grey),
              ),
            ),
            const Text('Hello, Flutter!'),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Hello, Flutter!',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => debugPrint("đây là nút cho Android"),
            child: const Text('Click Me'),
          ),
          const SizedBox(height: 20),
          CupertinoButton(
            onPressed: () => debugPrint("đây là nút cho iOS"),
            child: const Text('Click Me'),
          ),
        ],
      ),
    );
  }
}