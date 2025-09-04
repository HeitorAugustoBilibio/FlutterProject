import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Buildbutton extends StatelessWidget{
  final String label;
  final VoidCallback? onTap;

  const Buildbutton({
    Key? key,
    required this.label,
    this.onTap,
  }) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        color: Colors.grey.shade200,
        child: Text(
          label,
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
