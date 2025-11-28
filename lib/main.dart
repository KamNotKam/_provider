import 'package:flutter/material.dart';
import 'package:_provider/models/keranjang.dart';
import 'package:_provider/screen/ProductScreen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Keranjang(),
      child: MaterialApp(
        title: 'Provide',
        debugShowCheckedModeBanner: false,
        home: Productscreen(),
      ),
    ),
  );
}
