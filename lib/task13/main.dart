import 'package:flutter/material.dart';
import 'package:hassan_farooq_siddiqi/task13/screens/home_screen.dart';
import 'package:hassan_farooq_siddiqi/task13/viewmodels/user_viewmodel.dart' show UserViewModel;
import 'package:provider/provider.dart';

void main() => runApp(const MyApp());


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UserViewModel(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const HomeScreen(),
      ),
    );
  }
}
