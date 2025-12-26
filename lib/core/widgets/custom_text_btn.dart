import 'package:flutter/material.dart';
import 'package:untiteld3/core/utils/App_Colors.dart';

class CustomTextBtn extends StatelessWidget{
  const CustomTextBtn({super.key,required this.text,required this.onPressed});

  final String text;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context){
    return TextButton(
        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(
            fontWeight: FontWeight.w200,
            fontSize:14,
            color: AppColors.black,
          ),
        )
    );
  }
}