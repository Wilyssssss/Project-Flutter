import 'package:app/models/cinema_models.dart';
import 'package:app/theme/app_theme.dart';
import 'package:app/utils/format.dart';
import 'package:material_ui/material_ui.dart';

class TicketSuccessScreen extends StatelessWidget {
  const TicketSuccessScreen({
    super.key,
    required this.ticket,
    this.isNew = true,
    this.onViewTickets,
    this.onHome,
  });

  final Ticket ticket;
  final bool isNew;
  final VoidCallback? onViewTickets;
  final VoidCallback? onHome;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 26, 20, 28),
          child: Column(
            children: [
              Container(
                width: 76,
                height: 76,
                decoration: BoxDecoration(
                  color: isNew
                      ? AppColors.success.withValues(alpha: 0.16)
                      : AppColors.accent.withValues(alpha: 0.16),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isNew ? Icons.check_rounded : Icons.confirmation_num_rounded,
                  size: 42,
                  color: isNew ? AppColors.success : AppColors.accent,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                isNew ? 'Pemesanan Berhasil!' : 'E-Ticket Kamu',
                style: const TextStyle(
                  color: AppColors.text,
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                isNew
                    ? 'Tiketmu sudah siap. Tunjukkan kode ini di pintu masuk bioskop.'
                    : 'Simpan kode ini sampai film selesai.',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 12,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),
              _ETicketCard(ticket: ticket),
              const SizedBox(height: 26),
              if (isNew) ...[
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: onViewTickets ?? () => Navigator.of(context).pop(),
                    child: const Text('Lihat Tiket Saya'),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    onPressed: onHome ?? () => Navigator.of(context).pop(),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.textMuted,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('Kembali ke Beranda'),
                  ),
                ),
              ] else
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.text,
                      side: const BorderSide(color: AppColors.border),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text('Kembali'),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ETicketCard extends StatelessWidget {
  const _ETicketCard({required this.ticket});

  final Ticket ticket;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: ticket.colors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(ticket.posterIcon, color: Colors.white),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            ticket.movieTitle,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${ticket.genre} • ${ticket.ageRating}',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.8),
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
                color: AppColors.surface,
                child: Column(
                  children: [
                    _DetailRow(label: 'Kode Booking', value: ticket.code, highlight: true),
                    const SizedBox(height: 14),
                    _DetailRow(label: 'Tanggal', value: ticket.date),
                    const SizedBox(height: 14),
                    _DetailRow(label: 'Jam', value: '${ticket.time} WIB'),
                    const SizedBox(height: 14),
                    _DetailRow(label: 'Bioskop', value: ticket.cinema),
                    const SizedBox(height: 14),
                    _DetailRow(label: 'Kursi', value: ticket.seats.join(', ')),
                    const SizedBox(height: 14),
                    _DetailRow(label: 'Pembayaran', value: ticket.paymentMethod),
                    const SizedBox(height: 14),
                    _DetailRow(
                      label: 'Total',
                      value: formatRupiah(ticket.total),
                      highlight: true,
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(30, (index) {
                        return Container(
                          width: index % 4 == 0 ? 3 : 1.5,
                          height: 34,
                          color: index % 7 == 0
                              ? Colors.white.withValues(alpha: 0.35)
                              : Colors.white.withValues(alpha: 0.85),
                        );
                      }),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      ticket.code,
                      style: const TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 10,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Positioned(
          left: -8,
          top: 88,
          child: Container(
            width: 16,
            height: 16,
            decoration: const BoxDecoration(
              color: AppColors.background,
              shape: BoxShape.circle,
            ),
          ),
        ),
        Positioned(
          right: -8,
          top: 88,
          child: Container(
            width: 16,
            height: 16,
            decoration: const BoxDecoration(
              color: AppColors.background,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  final String label;
  final String value;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 96,
          child: Text(
            label,
            style: const TextStyle(color: AppColors.textMuted, fontSize: 11),
          ),
        ),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: TextStyle(
              color: highlight ? AppColors.accent : AppColors.text,
              fontSize: 11,
              fontWeight: highlight ? FontWeight.w800 : FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
