import 'package:flutter/material.dart';
//import 'package:flutter_svg/svg.dart';
import 'package:task_manager/ui/utils/assets_paths.dart';
import 'package:flutter_svg/flutter_svg.dart';





class ScreenBackground extends StatelessWidget {
  const ScreenBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SvgPicture.asset(AssetsPaths.backgroundSVG,
          width: double.maxFinite,
          height: double.maxFinite,
          fit: BoxFit.cover,
        ),
        SafeArea(child: child)
      ],
    );
  }
}
