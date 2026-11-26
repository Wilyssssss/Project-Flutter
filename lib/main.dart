import 'package:app/screens/root_screen.dart';
import 'package:app/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const AplikasiBioskop());
}

class AplikasiBioskop extends StatelessWidget {
  const AplikasiBioskop({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cinema Willy',
      theme: AppTheme.dark(),
      home: const RootScreen(),
      builder: (context, child) {
        return DecoratedBox(
          decoration: const BoxDecoration(gradient: AppColors.auroraGradient),
          child: Stack(
            fit: StackFit.expand,
            children: [
              const Positioned(
                top: -150,
                right: -130,
                child: _AuroraBlob(color: Color(0x554FE0C6), size: 360),
              ),
              const Positioned(
                bottom: -190,
                left: -140,
                child: _AuroraBlob(color: Color(0x669C7BFF), size: 400),
              ),
              const Positioned(
                top: 220,
                left: -180,
                child: _AuroraBlob(color: Color(0x334FA8FF), size: 320),
              ),
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: child ?? const SizedBox.shrink(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _AuroraBlob extends StatelessWidget {
  const _AuroraBlob({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color, Colors.transparent],
          stops: const [0, 1],
        ),
      ),
    );
  }
}
