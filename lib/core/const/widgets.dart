import 'package:flutter/material.dart';

SizedBox sh(double h) {
  return SizedBox(height: h);
}

SizedBox sw(double w) {
  return SizedBox(width: w);
}

Text customText({
  required String text,
  double fs = 14,
  FontWeight fw = FontWeight.normal,
  Color color = Colors.black,
}) {
  return Text(
    overflow: TextOverflow.ellipsis,
    text,
    style: TextStyle(fontSize: fs, fontWeight: fw, color: color),
  );
}
