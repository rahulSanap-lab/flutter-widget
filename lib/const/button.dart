  
  import 'package:flutter/material.dart';

class CustomBtn extends StatelessWidget {

  final String? text;
  final double? width;
  final double? height;
  final Color? TextColor;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final double? borderRadius;
  final int? fontSize;
  final Color? borderside;
  
  const CustomBtn({
    super.key,
    this.text,
    this.onPressed,
    this.backgroundColor,
    this.TextColor,
    this.width,
    this.height,
    this.borderRadius,
    this.fontSize,
    this.borderside
  
  
  
  });

 @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: onPressed ?? (){}, 
    style: ElevatedButton.styleFrom(
      backgroundColor:backgroundColor ?? Colors.green,
      shape: BeveledRectangleBorder(
       
        borderRadius: BorderRadiusGeometry.circular(borderRadius ?? 10, ),
        // side: BorderSide(color: borderside ?? Colors.black)
      )
    
    ),
    
    
    child:Text(text ?? "press",style: TextStyle(color: TextColor ?? const Color.fromARGB(255, 2, 96, 219)),));
  }
}
