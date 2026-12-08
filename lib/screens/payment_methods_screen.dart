import "package:app/models/cinema_models.dart";
import "package:app/state/ticket_store.dart";
import "package:app/theme/app_theme.dart";
import "package:material_ui/material_ui.dart";

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key, this.selectMode = false});

  final bool selectMode;

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  final _nameController = TextEditingController();
  final _detailController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _detailController.dispose();
    super.dispose();
  }

  Future<void> _addMethod() async {
    _nameController.clear();
    _detailController.clear();
    final result = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.surface,
          title: const Text('Tambah Metode', style: TextStyle(color: AppColors.text, fontSize: 16, fontWeight: FontWeight.w800)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _nameController,
                style: const TextStyle(color: AppColors.text, fontSize: 13),
                decoration: _decoration('Nama metode'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _detailController,
                style: const TextStyle(color: AppColors.text, fontSize: 13),
                decoration: _decoration('Detail (contoh: nomor/akun)'),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Batal')),
            FilledButton(
              onPressed: () {
                if (_nameController.text.trim().isEmpty) return;
                Navigator.pop(context, true);
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
    if (result == true) {
      final name = _nameController.text.trim();
      final detail = _detailController.text.trim().isEmpty ? 'Metode pembayaran kustom' : _detailController.text.trim();
      addPaymentMethod(PaymentMethod(
        id: 'custom_${DateTime.now().millisecondsSinceEpoch}',
        name: name,
        subtitle: detail,
        icon: Icons.payments_rounded,
        color: const Color(0xFF4FE0C6),
      ));
      setState(() {});
    }
  }

  InputDecoration _decoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 12),
      filled: true,
      fillColor: AppColors.surfaceLight,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.border)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.border)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.accent)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Metode Pembayaran'),
        actions: [
          IconButton(onPressed: _addMethod, icon: const Icon(Icons.add_rounded)),
        ],
      ),
      body: ValueListenableBuilder<List<PaymentMethod>>(
        valueListenable: paymentMethodStore,
        builder: (context, methods, _) {
          return ValueListenableBuilder<int>(
            valueListenable: defaultPaymentMethodIndex,
            builder: (context, defaultIndex, __) {
              return ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: const Text(
                      'Pilih metode utama untuk mempercepat pembayaran. Kamu juga bisa menambah metode baru.',
                      style: TextStyle(color: AppColors.textMuted, fontSize: 12, height: 1.5),
                    ),
                  ),
                  const SizedBox(height: 14),
                  ...List.generate(methods.length, (index) {
                    final method = methods[index];
                    final isDefault = index == defaultIndex;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: InkWell(
                        onTap: () {
                          setDefaultPaymentMethod(index);
                          if (widget.selectMode) Navigator.pop(context, index);
                        },
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: isDefault ? AppColors.accent : AppColors.border),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: method.color.withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(method.icon, color: method.color),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Flexible(
                                          child: Text(method.name, style: const TextStyle(color: AppColors.text, fontSize: 13, fontWeight: FontWeight.w700)),
                                        ),
                                        if (isDefault) ...[
                                          const SizedBox(width: 8),
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                            decoration: BoxDecoration(color: AppColors.accent.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(8)),
                                            child: const Text('Utama', style: TextStyle(color: AppColors.accent, fontSize: 9, fontWeight: FontWeight.w700)),
                                          ),
                                        ],
                                      ],
                                    ),
                                    const SizedBox(height: 3),
                                    Text(method.subtitle, style: const TextStyle(color: AppColors.textMuted, fontSize: 11)),
                                  ],
                                ),
                              ),
                              PopupMenuButton<String>(
                                icon: const Icon(Icons.more_vert_rounded, color: AppColors.textMuted),
                                onSelected: (value) {
                                  if (value == 'default') setDefaultPaymentMethod(index);
                                  if (value == 'delete') {
                                    if (methods.length <= 1) {
                                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Minimal satu metode pembayaran harus ada'), behavior: SnackBarBehavior.floating));
                                      return;
                                    }
                                    removePaymentMethod(index);
                                  }
                                },
                                itemBuilder: (context) => [
                                  const PopupMenuItem(value: 'default', child: Text('Jadikan utama')),
                                  const PopupMenuItem(value: 'delete', child: Text('Hapus')),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: _addMethod,
                    icon: const Icon(Icons.add_rounded),
                    label: const Text('Tambah Metode Pembayaran'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.accent,
                      side: const BorderSide(color: AppColors.accent),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
