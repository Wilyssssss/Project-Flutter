import "package:app/theme/app_theme.dart";
import "package:app/utils/format.dart";
import "package:app/widgets/qr_code_view.dart";
import "package:material_ui/material_ui.dart";

class QrisPaymentScreen extends StatefulWidget {
  const QrisPaymentScreen({
    super.key,
    required this.amount,
    required this.bookingCode,
    this.merchant = "Cinema Willy",
  });

  final int amount;
  final String bookingCode;
  final String merchant;

  @override
  State<QrisPaymentScreen> createState() => _QrisPaymentScreenState();
}

class _QrisPaymentScreenState extends State<QrisPaymentScreen> {
  int _nonce = 0;

  String get _qrData => "QRIS|${widget.merchant}|${widget.bookingCode}|$_nonce";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pembayaran QRIS"),
        leading: IconButton(
          onPressed: () => Navigator.pop(context, false),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        actions: [
          IconButton(
            tooltip: "Perbarui kode",
            onPressed: () => setState(() => _nonce++),
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: AppColors.accentGradient,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.22),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: const Icon(Icons.qr_code_2_rounded, color: Colors.white, size: 26),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Scan untuk membayar",
                          style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w800),
                        ),
                        SizedBox(height: 3),
                        Text(
                          "Buka e-wallet atau m-banking, pilih QRIS lalu arahkan kamera ke kode.",
                          style: TextStyle(color: Colors.white70, fontSize: 11, height: 1.4),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 18),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  const Text(
                    "QRIS",
                    style: TextStyle(color: AppColors.text, fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: 2),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    widget.merchant,
                    style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
                  ),
                  const SizedBox(height: 16),
                  QrCodeView(data: _qrData, size: 232),
                  const SizedBox(height: 16),
                  Text(
                    formatRupiah(widget.amount),
                    style: const TextStyle(color: AppColors.accent, fontSize: 24, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Kode booking ${widget.bookingCode}",
                    style: const TextStyle(color: AppColors.textMuted, fontSize: 11, letterSpacing: 0.5),
                  ),
                  const SizedBox(height: 16),
                  TextButton.icon(
                    onPressed: () => setState(() => _nonce++),
                    icon: const Icon(Icons.refresh_rounded, size: 16),
                    label: const Text("Perbarui kode QR"),
                    style: TextButton.styleFrom(foregroundColor: AppColors.accent),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Cara pembayaran",
                    style: TextStyle(color: AppColors.text, fontSize: 13, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 10),
                  _Step(number: "1", text: "Buka aplikasi e-wallet atau mobile banking."),
                  _Step(number: "2", text: "Pilih menu Scan QRIS dan arahkan ke kode di atas."),
                  _Step(number: "3", text: "Periksa nominal, lalu konfirmasi pembayaran."),
                  _Step(number: "4", text: "Tekan \"Saya Sudah Bayar\" untuk menyelesaikan pesanan."),
                ],
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              "Kode QR berlaku selama 15 menit. Setelah itu tekan perbarui untuk membuat kode baru.",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textMuted, fontSize: 11, height: 1.5),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FilledButton.icon(
                onPressed: () => Navigator.pop(context, true),
                icon: const Icon(Icons.check_circle_outline_rounded),
                label: const Text("Saya Sudah Bayar"),
              ),
              const SizedBox(height: 6),
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                style: TextButton.styleFrom(foregroundColor: AppColors.textMuted),
                child: const Text("Batalkan pembayaran"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.number, required this.text});

  final String number;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 20,
            height: 20,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.14),
              shape: BoxShape.circle,
            ),
            child: Text(
              number,
              style: const TextStyle(color: AppColors.accent, fontSize: 10, fontWeight: FontWeight.w800),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: AppColors.textMuted, fontSize: 11, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}
