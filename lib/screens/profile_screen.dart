import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/siakad_logo.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;

    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(10),
          child: const SiakadLogo(size: 24),
        ),
        title: const Text('Profil'),
      ),
      body: user == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildHeader(context, user.nama, user.nim, user.prodi),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                  child: Column(
                    children: [
                      _fieldCard(context, Icons.school, 'NIM', user.nim),
                      _fieldCard(context, Icons.person, 'Nama', user.nama),
                      _fieldCard(context, Icons.book, 'Prodi', user.prodi),
                      _fieldCard(context, Icons.business, 'Fakultas', user.fakultas),
                      _fieldCard(context, Icons.grade, 'Semester', user.semester?.toString() ?? '-'),
                      _fieldCard(context, Icons.email, 'Email', user.email ?? '-'),
                      _fieldCard(context, Icons.phone, 'No. HP', user.noHp ?? '-'),
                      _fieldCard(context, Icons.star, 'IPK', user.ipk ?? '-'),
                      const SizedBox(height: 8),
                      Center(
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.logout),
                          label: const Text('Logout'),
                          style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
                          onPressed: () async {
                            final ok = await showDialog<bool>(
                              context: context,
                              builder: (_) => AlertDialog(
                                title: const Text('Logout'),
                                content: const Text('Yakin ingin logout?'),
                                actions: [
                                  TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
                                  TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Logout')),
                                ],
                              ),
                            );
                            if (ok == true && context.mounted) {
                              await context.read<AuthProvider>().logout();
                              if (context.mounted) {
                                Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
                              }
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildHeader(BuildContext context, String nama, String nim, String prodi) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0D2E6E), Color(0xFF1D4ED8)],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
      child: Column(
        children: [
          CircleAvatar(
            radius: 36,
            backgroundColor: Colors.white,
            child: Text(
              nama.isNotEmpty ? nama[0].toUpperCase() : '?',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).primaryColor,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(nama, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(nim, style: TextStyle(color: Colors.white.withAlpha(200), fontSize: 14)),
          Text(prodi, style: TextStyle(color: Colors.white.withAlpha(180), fontSize: 13)),
        ],
      ),
    );
  }

  Widget _fieldCard(BuildContext context, IconData icon, String label, String value) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).primaryColor),
        title: Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        subtitle: Text(value, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
      ),
    );
  }
}
