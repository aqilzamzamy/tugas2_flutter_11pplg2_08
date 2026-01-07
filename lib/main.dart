import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tugas2_flutter_11pplg2_08/bloc/bangundatar_bloc.dart';
import 'package:tugas2_flutter_11pplg2_08/pages/bangundatar_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Persegi Panjang BLoC',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      
      home: BlocProvider(
        create: (context) => BangunDatarBloc(),
        child: const BangunDatarPage(),
      ),
    );
  }
}