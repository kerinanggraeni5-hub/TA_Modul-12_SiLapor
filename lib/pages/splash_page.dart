
import 'package:flutter/material.dart';

class SplashPage extends StatelessWidget {
  final String? errorMessage;

  const SplashPage({
    super.key,
    this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/logo.png',
                width: 130,
                height: 130,
              ),

              const SizedBox(height: 20),

              Text(
                'SiLapor',
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colors.primary,
                    ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Laporan Jalan & Fasilitas Publik',
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 35),

              if (errorMessage != null)
                Text(
                  errorMessage!,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: colors.error),
                )
              else
                const CircularProgressIndicator(),
            ],
          ),
        ),
      ),
    );
  }
}
