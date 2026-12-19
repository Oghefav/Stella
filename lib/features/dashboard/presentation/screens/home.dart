import 'package:flutter/material.dart';
import 'package:settla/features/dashboard/presentation/widgets/custom_drawer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: CustomDrawer(),
      appBar: AppBar(),
      body: Center(child: Text('Home page'),));
  }
}