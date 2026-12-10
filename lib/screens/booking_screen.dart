import 'package:app/data/catalog.dart';
import 'package:app/models/cinema_models.dart';
import 'package:app/screens/qris_payment_screen.dart';
import 'package:app/screens/root_screen.dart';
import 'package:app/screens/ticket_success_screen.dart';
import 'package:app/state/ticket_store.dart';
import 'package:app/theme/app_theme.dart';
import 'package:app/utils/format.dart';
import 'package:app/widgets/poster_art.dart';
import 'package:material_ui/material_ui.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key, required this.movie, this.initialTime});

  final Movie movie;
  final String? initialTime;

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  late final List<DateTime> _dates;
  int _selectedDate = 0;
  late String _selectedTime;
  int _selectedCinema = 0;
  int _selectedPayment = 0;
  final Set<String> _selectedSeats = <String>{};

  static const List<String> _seatRows = ['A', 'B', 'C', 'D', 'E'];

  @override
  void initState() {
    super.initState();
    final today = DateTime.now();
    _dates = List.generate(
      5,
      (index) => DateTime(today.year, today.month, today.day + index),
    );
    _selectedTime = widget.initialTime ?? showtimes[2];
    _selectedPayment = defaultPaymentMethodIndex.value;
  }

  int get _pricePerSeat => (widget.movie.price + _selectedCinema * 5000).round();

  int get _total => _pricePerSeat * _selectedSeats.length;
  bool get _canPay => _selectedSeats.isNotEmpty;

  void _toggleSeat(String seat) {
    if (occupiedSeats.contains(seat)) return;
    if (!_selectedSeats.contains(seat) && _selectedSeats.length >= 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Maksimal 4 kursi per pemesanan'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    setState(() {
      if (_selectedSeats.contains(seat)) {
        _selectedSeats.remove(seat);
      } else {
        _selectedSeats.add(seat);
      }
    });
  }

  Future<void> _confirm() async {
    if (_selectedSeats.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pilih minimal satu kursi'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final methods = paymentMethodStore.value;
    final idx = _selectedPayment < methods.length ? _selectedPayment : 0;
    final method = methods[idx];
    final bookingCode =
        'CT-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';

    if (method.id == 'qris') {
      final router = Navigator.of(context);
      final paid = await router.push<bool>(
        MaterialPageRoute<bool>(
          builder: (_) => QrisPaymentScreen(
            amount: _total,
            bookingCode: bookingCode,
          ),
        ),
      );
      if (paid != true || !mounted) return;
    }

    final ticket = Ticket(
      code: bookingCode,
      movieTitle: widget.movie.title,
      genre: widget.movie.genre,
      cinema: cinemas[_selectedCinema],
      date: formatDateLong(_dates[_selectedDate]),
      time: _selectedTime,
      seats: _selectedSeats.toList()..sort(),
      total: _total,
      colors: widget.movie.colors,
      posterIcon: widget.movie.posterIcon,
      ageRating: widget.movie.ageRating,
      paymentMethod: method.name,
    );
    addTicket(ticket);

    if (!mounted) return;
    final navigator = Navigator.of(context);
    navigator.pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => TicketSuccessScreen(
          ticket: ticket,
          onViewTickets: () => navigator.pushAndRemoveUntil(
            MaterialPageRoute<void>(
              builder: (_) => const RootScreen(initialTab: 2),
            ),
            (route) => false,
          ),
          onHome: () => navigator.pushAndRemoveUntil(
            MaterialPageRoute<void>(
              builder: (_) => const RootScreen(initialTab: 0),
            ),
            (route) => false,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sortedSeats = _selectedSeats.toList()..sort();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pesan Tiket'),
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 110),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: SizedBox(
                    width: 70,
                    height: 92,
                    child: PosterArt(
                      movie: widget.movie,
                      borderRadius: BorderRadius.circular(14),
                      showAgeBadge: false,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.movie.title,
                        style: const TextStyle(
                          color: AppColors.text,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        widget.movie.genre,
                        style: const TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            size: 13,
                            color: Color(0xFFFFC857),
                          ),
                          const SizedBox(width: 3),
                          Text(
                            widget.movie.rating.toStringAsFixed(1),
                            style: const TextStyle(
                              color: AppColors.text,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            widget.movie.duration,
                            style: const TextStyle(
                              color: AppColors.textMuted,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const _SectionTitle(title: 'Pilih Tanggal'),
            const SizedBox(height: 10),
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _dates.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  return ChoiceChip(
                    label: Text(formatDateShort(_dates[index])),
                    selected: index == _selectedDate,
                    onSelected: (_) => setState(() => _selectedDate = index),
                  );
                },
              ),
            ),
            const SizedBox(height: 22),
            const _SectionTitle(title: 'Pilih Jam'),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: showtimes.map((time) {
                final selected = time == _selectedTime;
                return ChoiceChip(
                  label: Text('$time WIB'),
                  selected: selected,
                  onSelected: (_) => setState(() => _selectedTime = time),
                );
              }).toList(),
            ),
            const SizedBox(height: 22),
            const _SectionTitle(title: 'Pilih Bioskop'),
            const SizedBox(height: 10),
            Column(
              children: List.generate(cinemas.length, (index) {
                final selected = index == _selectedCinema;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: InkWell(
                    onTap: () => setState(() => _selectedCinema = index),
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: selected ? AppColors.accent : AppColors.border,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: AppColors.accent.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(
                              Icons.meeting_room_rounded,
                              color: AppColors.accent,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  cinemas[index],
                                  style: const TextStyle(
                                    color: AppColors.text,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  index == 0 ? 'Jakarta Selatan • 1,2 km' : 'Jakarta Pusat • 2,4 km',
                                  style: const TextStyle(
                                    color: AppColors.textMuted,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            selected
                                ? Icons.radio_button_checked
                                : Icons.radio_button_unchecked,
                            color: selected ? AppColors.accent : AppColors.textMuted,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 12),
            const _SectionTitle(title: 'Pilih Kursi'),
            const SizedBox(height: 6),
            const Text(
              'Maksimal 4 kursi per pemesanan',
              style: TextStyle(color: AppColors.textMuted, fontSize: 11),
            ),
            const SizedBox(height: 14),
            LayoutBuilder(
              builder: (context, constraints) {
                final seatWidth =
                    ((constraints.maxWidth - 18) / 8).clamp(26.0, 36.0).toDouble();
                return Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: 160,
                        height: 5,
                        decoration: BoxDecoration(
                          color: AppColors.border,
                          borderRadius: BorderRadius.circular(99),
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        'LAYAR',
                        style: TextStyle(
                          color: AppColors.textMuted,
                          fontSize: 9,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ...List.generate(_seatRows.length, (rowIndex) {
                        final row = _seatRows[rowIndex];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              for (var column = 1; column <= 8; column++) ...[
                                _SeatButton(
                                  label: '$row$column',
                                  width: seatWidth,
                                  selected: _selectedSeats.contains('$row$column'),
                                  occupied: occupiedSeats.contains('$row$column'),
                                  onTap: () => _toggleSeat('$row$column'),
                                ),
                                if (column == 4) const SizedBox(width: 18),
                              ],
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                _SeatLegend(color: AppColors.surfaceLight, label: 'Tersedia'),
                SizedBox(width: 14),
                _SeatLegend(color: AppColors.accent, label: 'Pilihanmu'),
                SizedBox(width: 14),
                _SeatLegend(color: Color(0xFF30364A), label: 'Terisi'),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              sortedSeats.isEmpty
                  ? 'Belum ada kursi dipilih'
                  : 'Kursi pilihan: ${sortedSeats.join(', ')}',
              style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
            ),
            const SizedBox(height: 22),
            const _SectionTitle(title: 'Metode Pembayaran'),
            const SizedBox(height: 10),
            ValueListenableBuilder<int>(
              valueListenable: defaultPaymentMethodIndex,
              builder: (context, defaultIndex, _) {
                return ValueListenableBuilder<List<PaymentMethod>>(
                  valueListenable: paymentMethodStore,
                  builder: (context, methods, _) {
                    final safeSelected = _selectedPayment < methods.length ? _selectedPayment : 0;
                    return Column(
                      children: List.generate(methods.length, (index) {
                        final method = methods[index];
                        final selected = index == safeSelected;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: InkWell(
                            onTap: () => setState(() => _selectedPayment = index),
                            borderRadius: BorderRadius.circular(14),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: AppColors.surface,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: selected ? AppColors.accent : AppColors.border,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 38,
                                    height: 38,
                                    decoration: BoxDecoration(
                                      color: method.color.withValues(alpha: 0.14),
                                      borderRadius: BorderRadius.circular(11),
                                    ),
                                    child: Icon(method.icon, color: method.color, size: 20),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          method.name,
                                          style: const TextStyle(
                                            color: AppColors.text,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        const SizedBox(height: 3),
                                        Text(
                                          method.subtitle,
                                          style: const TextStyle(
                                            color: AppColors.textMuted,
                                            fontSize: 10,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  if (index == defaultIndex)
                                    Container(
                                      margin: const EdgeInsets.only(right: 8),
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: AppColors.accent.withValues(alpha: 0.12),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Text(
                                        'Utama',
                                        style: TextStyle(color: AppColors.accent, fontSize: 9, fontWeight: FontWeight.w700),
                                      ),
                                    ),
                                  Icon(
                                    selected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                                    color: selected ? AppColors.accent : AppColors.textMuted,
                                    size: 20,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    );
                  },
                );
              },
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
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Total pembayaran',
                      style: TextStyle(color: AppColors.textMuted, fontSize: 11),
                    ),
                    Text(
                      formatRupiah(_total),
                      style: const TextStyle(
                        color: AppColors.accent,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 2,
                child: ValueListenableBuilder<List<PaymentMethod>>(
                  valueListenable: paymentMethodStore,
                  builder: (context, methods, _) {
                    final safe = _selectedPayment < methods.length ? _selectedPayment : 0;
                    final label = methods.isEmpty
                        ? 'Bayar'
                        : 'Bayar dengan ${methods[safe].name}';
                    return FilledButton(
                      onPressed: _canPay && methods.isNotEmpty ? _confirm : null,
                      child: Text(label),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        color: AppColors.text,
        fontSize: 15,
        fontWeight: FontWeight.w800,
      ),
    );
  }
}

class _SeatButton extends StatelessWidget {
  const _SeatButton({
    required this.label,
    required this.width,
    required this.selected,
    required this.occupied,
    required this.onTap,
  });

  final String label;
  final double width;
  final bool selected;
  final bool occupied;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: InkWell(
        onTap: occupied ? null : onTap,
        borderRadius: BorderRadius.circular(9),
        child: Container(
          width: width - 4,
          height: width - 4,
          decoration: BoxDecoration(
            color: selected
                ? AppColors.accent
                : occupied
                    ? const Color(0xFF30364A)
                    : AppColors.surfaceLight,
            borderRadius: BorderRadius.circular(9),
            border: Border.all(
              color: selected ? AppColors.accent : AppColors.border,
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: occupied
                    ? AppColors.textMuted.withValues(alpha: 0.5)
                    : selected
                        ? AppColors.onAccent
                        : AppColors.textMuted,
                fontSize: width < 30 ? 8 : 9,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SeatLegend extends StatelessWidget {
  const _SeatLegend({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 11,
          height: 11,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3)),
        ),
        const SizedBox(width: 5),
        Text(label, style: const TextStyle(color: AppColors.textMuted, fontSize: 9)),
      ],
    );
  }
}
