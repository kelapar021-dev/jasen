import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'providers/krs_provider.dart';
import 'providers/jadwal_provider.dart';
import 'providers/absensi_provider.dart';
import 'providers/rekap_provider.dart';
import 'providers/notifikasi_provider.dart';
import 'providers/transaksi_provider.dart';
import 'providers/fuzzy_provider.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/krs_screen.dart';
import 'screens/krs_form_screen.dart';
import 'screens/krs_detail_screen.dart';
import 'screens/jadwal_screen.dart';
import 'screens/jadwal_detail_screen.dart';
import 'screens/absensi_screen.dart';
import 'screens/absensi_detail_screen.dart';
import 'screens/rekap_screen.dart';
import 'screens/rekap_detail_screen.dart';
import 'screens/notifikasi_screen.dart';
import 'screens/notifikasi_detail_screen.dart';
import 'screens/pembayaran_screen.dart';
import 'screens/pembayaran_form_screen.dart';
import 'screens/pembayaran_detail_screen.dart';
import 'models/pembayaran_model.dart';
import 'screens/nilai_screen.dart';
import 'screens/nilai_detail_screen.dart';
import 'screens/fuzzy_screen.dart';
import 'screens/fuzzy_detail_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => KrsProvider()),
        ChangeNotifierProvider(create: (_) => JadwalProvider()),
        ChangeNotifierProvider(create: (_) => AbsensiProvider()),
        ChangeNotifierProvider(create: (_) => RekapProvider()),
        ChangeNotifierProvider(create: (_) => NotifikasiProvider()),
        ChangeNotifierProvider(create: (_) => TransaksiProvider()),
        ChangeNotifierProvider(create: (_) => FuzzyProvider()),
      ],
      child: MaterialApp(
        title: 'SIAKAD Mobile',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.indigo,
            secondary: const Color(0xFF7B1FA2),
            brightness: Brightness.light,
          ),
          useMaterial3: true,
          scaffoldBackgroundColor: const Color(0xFFF5F5F5),
          appBarTheme: const AppBarTheme(
            centerTitle: true,
            elevation: 0,
            scrolledUnderElevation: 1,
          ),
          cardTheme: CardThemeData(
            elevation: 1,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          navigationBarTheme: NavigationBarThemeData(
            indicatorColor: Colors.indigo.withAlpha(30),
            labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
        ),
        home: const SplashScreen(),
        routes: {
          '/login': (_) => const LoginScreen(),
          '/home': (_) => const MainScreen(),
          '/krs': (_) => const KrsScreen(),
          '/krs-form': (_) => const KrsFormScreen(),
          '/jadwal': (_) => const JadwalScreen(),
          '/absensi': (_) => const AbsensiScreen(),
          '/rekap': (_) => const RekapScreen(),
          '/pembayaran': (_) => const PembayaranScreen(),
          '/pembayaran-form': (ctx) {
            final args = ModalRoute.of(ctx)?.settings.arguments;
            return PembayaranFormScreen(editData: args as PembayaranModel?);
          },
          '/nilai': (_) => const NilaiScreen(),
          '/fuzzy': (_) => const FuzzyScreen(),
          '/krs-detail': (ctx) => KrsDetailScreen(item: ModalRoute.of(ctx)!.settings.arguments as dynamic),
          '/jadwal-detail': (ctx) => JadwalDetailScreen(item: ModalRoute.of(ctx)!.settings.arguments as dynamic),
          '/absensi-detail': (ctx) => AbsensiDetailScreen(item: ModalRoute.of(ctx)!.settings.arguments as dynamic),
          '/rekap-detail': (ctx) => RekapDetailScreen(item: ModalRoute.of(ctx)!.settings.arguments as dynamic),
          '/notifikasi-detail': (ctx) => NotifikasiDetailScreen(item: ModalRoute.of(ctx)!.settings.arguments as dynamic),
          '/pembayaran-detail': (ctx) => PembayaranDetailScreen(item: ModalRoute.of(ctx)!.settings.arguments as dynamic),
          '/nilai-detail': (ctx) => NilaiDetailScreen(item: ModalRoute.of(ctx)!.settings.arguments as dynamic),
          '/fuzzy-detail': (ctx) => FuzzyDetailScreen(item: ModalRoute.of(ctx)!.settings.arguments as dynamic),
        },
      ),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    final auth = context.read<AuthProvider>();
    await auth.checkLogin();

    if (!mounted) return;

    if (auth.isLoggedIn) {
      Navigator.of(context).pushReplacementNamed('/home');
    } else {
      Navigator.of(context).pushReplacementNamed('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF303F9F), Color(0xFF7B1FA2)],
          ),
        ),
        child: const Center(child: CircularProgressIndicator(color: Colors.white)),
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _tabs = [
    const DashboardScreen(),
    const NotifikasiScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _tabs[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (i) => setState(() => _currentIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          NavigationDestination(icon: Icon(Icons.notifications), label: 'Notifikasi'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
