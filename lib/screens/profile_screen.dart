import "package:app/screens/payment_methods_screen.dart";
import "package:app/theme/app_theme.dart";
import "package:material_ui/material_ui.dart";

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, this.onOpenTickets});

  final VoidCallback? onOpenTickets;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Profil",
              style: TextStyle(color: AppColors.text, fontSize: 24, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(gradient: AppColors.purpleGradient, borderRadius: BorderRadius.circular(22)),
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
                      child: Text("WO", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("William Okta Jaya", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w800)),
                        SizedBox(height: 3),
                        Text("william.okta@email.com", style: TextStyle(color: Colors.white70, fontSize: 11)),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const _EditProfileScreen()));
                    },
                    icon: const Icon(Icons.edit_outlined, color: Colors.white),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _StatCard(value: "12", label: "Tiket", onTap: onOpenTickets),
                const SizedBox(width: 10),
                _StatCard(
                  value: "3",
                  label: "Promo",
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('3 promo aktif untukmu'), behavior: SnackBarBehavior.floating));
                  },
                ),
                const SizedBox(width: 10),
                _StatCard(
                  value: "4.9",
                  label: "Rating",
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Rating kamu 4.9 dari 5'), behavior: SnackBarBehavior.floating));
                  },
                ),
              ],
            ),
            const SizedBox(height: 22),
            const Text("Menu Akun", style: TextStyle(color: AppColors.text, fontSize: 17, fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(18), border: Border.all(color: AppColors.border)),
              child: Column(
                children: [
                  _MenuTile(icon: Icons.person_outline_rounded, title: "Akun Saya", subtitle: "Kelola data profil dan keamanan", onTap: () => Navigator.push(context, MaterialPageRoute<void>(builder: (_) => const _EditProfileScreen()))),
                  _divider(),
                  _MenuTile(icon: Icons.credit_card_rounded, title: "Metode Pembayaran", subtitle: "Kartu dan dompet digital", onTap: () => Navigator.push(context, MaterialPageRoute<void>(builder: (_) => const PaymentMethodsScreen()))),
                  _divider(),
                  _MenuTile(icon: Icons.notifications_none_rounded, title: "Notifikasi", subtitle: "Promo dan jadwal tayang", onTap: () => Navigator.push(context, MaterialPageRoute<void>(builder: (_) => const _NotificationSettingsScreen()))),
                  _divider(),
                  _MenuTile(icon: Icons.receipt_long_rounded, title: "Riwayat Transaksi", subtitle: "Lihat semua pembayaran", onTap: () => Navigator.push(context, MaterialPageRoute<void>(builder: (_) => const _TransactionHistoryScreen()))),
                  _divider(),
                  _MenuTile(icon: Icons.help_outline_rounded, title: "Bantuan", subtitle: "Pusat bantuan dan hubungi kami", onTap: () => Navigator.push(context, MaterialPageRoute<void>(builder: (_) => const _HelpScreen()))),
                  _divider(),
                  _MenuTile(icon: Icons.settings_outlined, title: "Pengaturan", subtitle: "Tema, bahasa, dan privasi", onTap: () => Navigator.push(context, MaterialPageRoute<void>(builder: (_) => const _SettingsScreen())), isLast: true),
                ],
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Kamu masih dalam mode demo'), behavior: SnackBarBehavior.floating));
                },
                icon: const Icon(Icons.logout_rounded),
                label: const Text('Keluar'),
                style: OutlinedButton.styleFrom(foregroundColor: AppColors.accent, side: const BorderSide(color: AppColors.accent), padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _divider() => Padding(padding: const EdgeInsets.only(left: 64, right: 16), child: Container(height: 1, color: AppColors.border));
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.value, required this.label, this.onTap});
  final String value;
  final String label;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.border)),
          child: Column(children: [
            Text(value, style: const TextStyle(color: AppColors.text, fontSize: 17, fontWeight: FontWeight.w800)),
            const SizedBox(height: 3),
            Text(label, style: const TextStyle(color: AppColors.textMuted, fontSize: 11)),
          ]),
        ),
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({required this.icon, required this.title, required this.subtitle, required this.onTap, this.isLast = false});
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool isLast;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(children: [
          Container(width: 36, height: 36, decoration: BoxDecoration(color: AppColors.accent.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(11)), child: Icon(icon, size: 19, color: AppColors.accent)),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(color: AppColors.text, fontSize: 13, fontWeight: FontWeight.w700)),
            const SizedBox(height: 2),
            Text(subtitle, style: const TextStyle(color: AppColors.textMuted, fontSize: 10)),
          ])),
          const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
        ]),
      ),
    );
  }
}

class _EditProfileScreen extends StatefulWidget {
  const _EditProfileScreen();
  @override
  State<_EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<_EditProfileScreen> {
  final _name = TextEditingController(text: 'William Okta Jaya');
  final _email = TextEditingController(text: 'william.okta@email.com');
  final _phone = TextEditingController(text: '+62 812-3456-7890');
  @override
  void dispose() { _name.dispose(); _email.dispose(); _phone.dispose(); super.dispose(); }
  InputDecoration _dec(String label) => InputDecoration(labelText: label, labelStyle: const TextStyle(color: AppColors.textMuted), filled: true, fillColor: AppColors.surfaceLight, border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.border)), enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.border)), focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.accent)));
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Akun Saya')),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        TextField(controller: _name, style: const TextStyle(color: AppColors.text), decoration: _dec('Nama lengkap')),
        const SizedBox(height: 12),
        TextField(controller: _email, style: const TextStyle(color: AppColors.text), decoration: _dec('Email')),
        const SizedBox(height: 12),
        TextField(controller: _phone, style: const TextStyle(color: AppColors.text), decoration: _dec('Nomor telepon')),
        const SizedBox(height: 20),
        FilledButton(onPressed: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profil disimpan (demo)'), behavior: SnackBarBehavior.floating)); Navigator.pop(context); }, child: const Text('Simpan')),
      ]),
    );
  }
}

class _NotificationSettingsScreen extends StatefulWidget {
  const _NotificationSettingsScreen();
  @override
  State<_NotificationSettingsScreen> createState() => _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState extends State<_NotificationSettingsScreen> {
  bool promo = true;
  bool reminder = true;
  bool news = false;
  Widget _tile(String title, String sub, bool value, ValueChanged<bool> onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)),
      child: SwitchListTile.adaptive(contentPadding: EdgeInsets.zero, value: value, onChanged: onChanged, title: Text(title, style: const TextStyle(color: AppColors.text, fontSize: 13, fontWeight: FontWeight.w700)), subtitle: Text(sub, style: const TextStyle(color: AppColors.textMuted, fontSize: 11))),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Notifikasi')), body: ListView(padding: const EdgeInsets.all(20), children: [
      _tile('Promo & diskon', 'Info promo terbaru untukmu', promo, (v) => setState(() => promo = v)),
      _tile('Pengingat jadwal', 'Ingatkan sebelum film dimulai', reminder, (v) => setState(() => reminder = v)),
      _tile('Film baru', 'Kabar film yang akan tayang', news, (v) => setState(() => news = v)),
    ]));
  }
}

class _TransactionHistoryScreen extends StatelessWidget {
  const _TransactionHistoryScreen();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Transaksi')),
      body: ListView(padding: const EdgeInsets.all(20), children: const [
        _HistoryItem(title: 'Petualangan Nusantara', date: '12 Mei 2026', total: 'Rp90.000', method: 'E-Wallet'),
        _HistoryItem(title: 'Malam Terakhir', date: '4 Mei 2026', total: 'Rp100.000', method: 'QRIS'),
        _HistoryItem(title: 'Cinta di Kepingan Hujan', date: '28 Apr 2026', total: 'Rp84.000', method: 'Virtual Account'),
      ]),
    );
  }
}

class _HistoryItem extends StatelessWidget {
  const _HistoryItem({required this.title, required this.date, required this.total, required this.method});
  final String title; final String date; final String total; final String method;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)),
      child: Row(children: [
        Container(width: 40, height: 40, decoration: BoxDecoration(color: AppColors.accent.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.local_movies_rounded, color: AppColors.accent)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(color: AppColors.text, fontSize: 13, fontWeight: FontWeight.w700)),
          const SizedBox(height: 3),
          Text('$date � $method', style: const TextStyle(color: AppColors.textMuted, fontSize: 11)),
        ])),
        Text(total, style: const TextStyle(color: AppColors.accent, fontSize: 12, fontWeight: FontWeight.w800)),
      ]),
    );
  }
}

class _HelpScreen extends StatelessWidget {
  const _HelpScreen();
  @override
  Widget build(BuildContext context) {
    final faqs = const [
      ['Bagaimana cara memesan tiket?', 'Pilih film, tentukan jadwal dan kursi, lalu pilih metode pembayaran.'],
      ['Bisakah refund tiket?', 'Untuk demo ini, refund belum tersedia.'],
      ['Metode pembayaran apa saja?', 'E-Wallet, Virtual Account, QRIS, kartu, dan bayar di kasir.'],
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Bantuan')),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        ...faqs.map((f) => Container(margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(f[0], style: const TextStyle(color: AppColors.text, fontSize: 13, fontWeight: FontWeight.w700)), const SizedBox(height: 6), Text(f[1], style: const TextStyle(color: AppColors.textMuted, fontSize: 12, height: 1.5))]))),
        const SizedBox(height: 8),
        FilledButton.icon(onPressed: () { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Hubungi: support@cinemawilly.id (demo)'), behavior: SnackBarBehavior.floating)); }, icon: const Icon(Icons.mail_outline_rounded), label: const Text('Hubungi Kami')),
      ]),
    );
  }
}

class _SettingsScreen extends StatefulWidget {
  const _SettingsScreen();
  @override
  State<_SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<_SettingsScreen> {
  bool dark = true;
  bool location = true;
  String language = 'Indonesia';
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Pengaturan')), body: ListView(padding: const EdgeInsets.all(20), children: [
      Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6), decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)), child: SwitchListTile.adaptive(contentPadding: EdgeInsets.zero, value: dark, onChanged: (v) => setState(() => dark = v), title: const Text('Mode gelap', style: TextStyle(color: AppColors.text, fontSize: 13, fontWeight: FontWeight.w700)), subtitle: const Text('Tampilan aurora gelap (demo)', style: TextStyle(color: AppColors.textMuted, fontSize: 11)))),
      const SizedBox(height: 10),
      Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6), decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)), child: SwitchListTile.adaptive(contentPadding: EdgeInsets.zero, value: location, onChanged: (v) => setState(() => location = v), title: const Text('Akses lokasi', style: TextStyle(color: AppColors.text, fontSize: 13, fontWeight: FontWeight.w700)), subtitle: const Text('Untuk rekomendasi bioskop terdekat', style: TextStyle(color: AppColors.textMuted, fontSize: 11)))),
      const SizedBox(height: 10),
      Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)), child: Row(children: [
        const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Bahasa', style: TextStyle(color: AppColors.text, fontSize: 13, fontWeight: FontWeight.w700)), SizedBox(height: 3), Text('Pilih bahasa aplikasi', style: TextStyle(color: AppColors.textMuted, fontSize: 11))])),
        DropdownButton<String>(value: language, dropdownColor: AppColors.surfaceLight, underline: const SizedBox.shrink(), style: const TextStyle(color: AppColors.text, fontSize: 12), items: const [DropdownMenuItem(value: 'Indonesia', child: Text('Indonesia')), DropdownMenuItem(value: 'English', child: Text('English'))], onChanged: (v) => setState(() => language = v ?? 'Indonesia')),
      ])),
    ]));
  }
}
