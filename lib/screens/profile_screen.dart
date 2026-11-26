import 'package:app/screens/info_screen.dart';
import 'package:app/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const List<_Menu> _menus = [
    _Menu(
      title: 'Akun Saya',
      subtitle: 'Kelola data profil dan keamanan',
      icon: Icons.person_outline_rounded,
      description:
          'Atur nama, email, nomor telepon, dan kata sandi agar akunmu tetap aman.',
    ),
    _Menu(
      title: 'Metode Pembayaran',
      subtitle: 'Kartu dan dompet digital',
      icon: Icons.credit_card_rounded,
      description:
          'Tambahkan kartu debit, kartu kredit, atau dompet digital untuk pembayaran lebih cepat.',
    ),
    _Menu(
      title: 'Notifikasi',
      subtitle: 'Promo dan jadwal tayang',
      icon: Icons.notifications_none_rounded,
      description:
          'Atur notifikasi promo, film baru, dan pengingat jadwal tayang favoritmu.',
    ),
    _Menu(
      title: 'Riwayat Transaksi',
      subtitle: 'Lihat semua pembayaran',
      icon: Icons.receipt_long_rounded,
      description:
          'Semua bukti transaksi pembelian tiket tersimpan dan bisa dilihat kapan saja.',
    ),
    _Menu(
      title: 'Bantuan',
      subtitle: 'Pusat bantuan dan hubungi kami',
      icon: Icons.help_outline_rounded,
      description:
          'Butuh bantuan? Temukan jawaban atas pertanyaan umum atau hubungi tim dukungan kami.',
    ),
    _Menu(
      title: 'Pengaturan',
      subtitle: 'Tema, bahasa, dan privasi',
      icon: Icons.settings_outlined,
      description:
          'Sesuaikan tampilan aplikasi, bahasa, dan preferensi privasi sesuai kebutuhanmu.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Profil',
              style: TextStyle(
                color: AppColors.text,
                fontSize: 24,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: AppColors.purpleGradient,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.35)),
                    ),
                    child: const Center(
                      child: Text(
                        'WO',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'William Okta Jaya',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'william.okta@email.com',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const InfoScreen(
                            title: 'Edit Profil',
                            icon: Icons.edit_outlined,
                            description:
                                'Perbarui foto profil dan informasi pribadimu di halaman ini.',
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.edit_outlined, color: Colors.white),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _StatCard(value: '12', label: 'Tiket'),
                const SizedBox(width: 10),
                _StatCard(value: '3', label: 'Promo'),
                const SizedBox(width: 10),
                _StatCard(value: '4.9', label: 'Rating'),
              ],
            ),
            const SizedBox(height: 22),
            const Text(
              'Menu Akun',
              style: TextStyle(
                color: AppColors.text,
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: List.generate(_menus.length, (index) {
                  final menu = _menus[index];
                  return _MenuTile(
                    menu: menu,
                    isLast: index == _menus.length - 1,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => InfoScreen(
                            title: menu.title,
                            icon: menu.icon,
                            description: menu.description,
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Kamu masih dalam mode demo'),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                icon: const Icon(Icons.logout_rounded),
                label: const Text('Keluar'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.accent,
                  side: const BorderSide(color: AppColors.accent),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                color: AppColors.text,
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: const TextStyle(color: AppColors.textMuted, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({
    required this.menu,
    required this.isLast,
    required this.onTap,
  });

  final _Menu menu;
  final bool isLast;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppColors.accent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Icon(menu.icon, size: 19, color: AppColors.accent),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        menu.title,
                        style: const TextStyle(
                          color: AppColors.text,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        menu.subtitle,
                        style: const TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
              ],
            ),
          ),
        ),
        if (!isLast)
          Padding(
            padding: const EdgeInsets.only(left: 64, right: 16),
            child: Container(height: 1, color: AppColors.border),
          ),
      ],
    );
  }
}

class _Menu {
  const _Menu({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.description,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String description;
}
