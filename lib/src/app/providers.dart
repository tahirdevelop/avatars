import 'package:flutter/material.dart';

class AppProviders extends StatelessWidget {
  final Widget child;
  const AppProviders({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    // TODO: может когданибудь понадобится глобальные провайдеры :) но пока... (смотреть ./bird.jpeg)

    // return MultiProvider(
    //   providers: const [],
    //   child: child,
    // );

    return child;
  }
}
