import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:atelier5_crud_flutter/providers/post_provider.dart';
import 'package:atelier5_crud_flutter/screens/list_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PostProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'CRUD Posts',
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.blue,
        ),
        home: const ListScreen(),
      ),
    );
  }
}