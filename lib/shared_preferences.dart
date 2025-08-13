import 'package:shared_preferences/shared_preferences.dart'; // 🔧 BARU / DIUBAH

// ...

class _LoginPageState extends State<LoginPage> {
  // ...

  // 🔧 BARU: Fungsi untuk menyimpan email ke local storage
  Future<void> _saveEmailLocally(String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_email', email);
  }
  // 🔧 BARU: Dipanggil saat login berhasil
  void _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      await _saveEmailLocally(_emailController.text.trim()); // 🔧 SIMPAN email
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    }
  }
  // ... (di bawah tombol LOGIN)
  ElevatedButton(
    onPressed: _handleLogin, // 🔧 UBAH dari anon-function jadi _handleLogin()
    child: const Text('LOGIN'),
  ),



profile page :
///import 'package:shared_preferences/shared_preferences.dart'; // 🔧 BARU

// 🔧 DIUBAH dari StatelessWidget menjadi StatefulWidget
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState(); // 🔧 BARU
}

class _ProfilePageState extends State<ProfilePage> {
  String? savedEmail; // 🔧 BARU

  @override
  void initState() {
    super.initState();
    _loadSavedEmail(); // 🔧 AMBIL email saat halaman dibuka
  }

  // 🔧 BARU: Load email dari shared preferences
  Future<void> _loadSavedEmail() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      savedEmail = prefs.getString('user_email') ?? 'No email saved';
    });
  }

  // 🔧 BARU: Hapus email saat logout
  Future<void> _clearSavedEmail() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_email');
    setState(() {
      savedEmail = null;
    });
  }

  // ...

  // 🔧 DIUBAH: Ganti teks email tetap dengan data dari storage
  Text(
    savedEmail ?? 'Loading...',
    style: const TextStyle(fontSize: 16, color: Colors.grey),
  ),

  // ...

  // 🔧 DIUBAH: Tambahkan _clearSavedEmail ke tombol logout
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await _clearSavedEmail(); // 🔧 HAPUS email dari local
              Navigator.pushReplacementNamed(context, '/');
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}