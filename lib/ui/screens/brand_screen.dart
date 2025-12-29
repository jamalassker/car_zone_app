import 'package:flutter/material.dart';

import '../../mvvm/brand_vm.dart';

class BrandScreen extends StatefulWidget {
  const BrandScreen({super.key});

  @override
  State<BrandScreen> createState() => _BrandScreenState();
}

class _BrandScreenState extends State<BrandScreen> {
  BrandVM brandvm = BrandVM();
  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}
