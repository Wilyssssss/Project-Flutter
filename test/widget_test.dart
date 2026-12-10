import 'package:app/main.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Menampilkan beranda dan perpindahan menu', (tester) async {
    await tester.pumpWidget(const AplikasiBioskop());
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Cinema Willy'), findsOneWidget);
    expect(find.text('Promo Spesial'), findsOneWidget);
    expect(find.text('Sedang Tayang'), findsOneWidget);
    expect(find.text('Akan Datang'), findsOneWidget);

    await tester.tap(find.text('Film'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Jelajah Film'), findsOneWidget);

    await tester.tap(find.text('Tiket'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Tiket Saya'), findsOneWidget);

    await tester.tap(find.text('Profil'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Menu Akun'), findsOneWidget);
    expect(find.text('William Okta Jaya'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Alur pemesanan tiket hingga e-ticket', (tester) async {
    await tester.pumpWidget(const AplikasiBioskop());
    await tester.pump(const Duration(milliseconds: 100));

    await tester.ensureVisible(find.text('Petualangan Nusantara').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Petualangan Nusantara').first);
    await tester.pumpAndSettle();
    expect(find.text('Sinopsis'), findsOneWidget);

    await tester.tap(find.text('Pesan Tiket'));
    await tester.pumpAndSettle();
    expect(find.text('Pilih Kursi'), findsOneWidget);

    await tester.ensureVisible(find.text('A1'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('A1'));
    await tester.pump();
    await tester.tap(find.text('Bayar dengan E-Wallet'));
    await tester.pumpAndSettle();

    expect(find.text('Pemesanan Berhasil!'), findsOneWidget);
    expect(find.text('Kode Booking'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Tata letak pemesanan tetap pas di layar kecil', (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 720));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const AplikasiBioskop());
    await tester.pump(const Duration(milliseconds: 100));

    await tester.ensureVisible(find.text('Petualangan Nusantara').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Petualangan Nusantara').first);
    await tester.pumpAndSettle();
    expect(find.text('Sinopsis'), findsOneWidget);

    await tester.tap(find.text('Pesan Tiket'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('A1'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('A1'));
    await tester.pump();

    await tester.tap(find.text('Bayar dengan E-Wallet'));
    await tester.pumpAndSettle();
    expect(find.text('Pemesanan Berhasil!'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Semua menu tampil di layar kecil', (tester) async {
    await tester.binding.setSurfaceSize(const Size(360, 720));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const AplikasiBioskop());
    await tester.pump(const Duration(milliseconds: 100));

    await tester.tap(find.text('Film'));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('Jelajah Film'), findsOneWidget);

    await tester.tap(find.text('Tiket'));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('Tiket Saya'), findsOneWidget);

    await tester.tap(find.text('Profil'));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('William Okta Jaya'), findsOneWidget);

    await tester.tap(find.text('Beranda'));
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('Cinema Willy'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('Pembayaran QRIS menampilkan kode QR lalu berhasil', (tester) async {
    await tester.pumpWidget(const AplikasiBioskop());
    await tester.pump(const Duration(milliseconds: 100));

    await tester.ensureVisible(find.text('Petualangan Nusantara').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Petualangan Nusantara').first);
    await tester.pumpAndSettle();
    expect(find.text('Sinopsis'), findsOneWidget);

    await tester.tap(find.text('Pesan Tiket'));
    await tester.pumpAndSettle();
    expect(find.text('Pilih Kursi'), findsOneWidget);

    await tester.ensureVisible(find.text('A1'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('A1'));
    await tester.pump();

    await tester.ensureVisible(find.text('QRIS'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('QRIS'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Bayar dengan QRIS'));
    await tester.pumpAndSettle();

    expect(find.text('Pembayaran QRIS'), findsOneWidget);
    expect(find.text('Saya Sudah Bayar'), findsOneWidget);

    await tester.tap(find.text('Saya Sudah Bayar'));
    await tester.pumpAndSettle();

    expect(find.text('Pemesanan Berhasil!'), findsOneWidget);
    expect(find.text('QRIS'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
  });
}

