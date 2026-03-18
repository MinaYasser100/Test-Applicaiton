import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_application/color_cubit.dart';

/// The main application widget.
class SampleAppWidget extends StatelessWidget {
  /// Creates a [SampleAppWidget] widget.
  const SampleAppWidget({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomeScreen(),
    );
  }
}

/// The home screen of the app, which displays a greeting and the RGB values
class HomeScreen extends StatelessWidget {
  /// Creates a [HomeScreen] widget.
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ColorCubit(),
      child: GestureDetector(
        onTap: () {
          context.read<ColorCubit>().changeColor();
        },
        child: BlocBuilder<ColorCubit, Color>(
          builder: (_, background) {
            return Scaffold(
              backgroundColor: background,
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Hello there',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "RGB: ${(background.r * 255.0).round().clamp(0, 255)}, "
                      "${(background.g * 255.0).round().clamp(0, 255)}, "
                      "${(background.b * 255.0).round().clamp(0, 255)}",
                      style: const TextStyle(fontSize: 18),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
