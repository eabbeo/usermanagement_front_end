import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';

// ignore: must_be_immutable
class CustomContainer extends StatefulWidget {
  CustomContainer({
    super.key,
    required this.containerColor,
    required this.containerWidth,
    required this.child,
    required this.conntainerborderColor,
    required this.containerBorderRadius,
    this.containerHeight,
  });
  final double containerWidth;
  double? containerHeight;
  final HexColor containerColor;
  final Widget child;
  final HexColor conntainerborderColor;
  final double containerBorderRadius;

  @override
  State<CustomContainer> createState() => _CustomContainerState();
}

class _CustomContainerState extends State<CustomContainer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.containerWidth,
      height: widget.containerHeight,
      decoration: BoxDecoration(
        color: widget.containerColor,
        border: Border.all(color: widget.conntainerborderColor, width: 1),
        borderRadius: BorderRadius.circular(widget.containerBorderRadius),
      ),
      child: widget.child,
    );
  }
}
