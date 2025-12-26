import 'package:flutter/material.dart';
import 'package:untiteld3/core/utils/App_Colors.dart';

class CustomBtn extends StatelessWidget{
  const CustomBtn({super.key,required this.text, required this.onPressed});

  final String text;
  final void Function()? onPressed;
  @override
  Widget build (BuildContext context){
    return SizedBox(
      width: double.infinity,
      child:  ElevatedButton(
          style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14)
        ),
              shadowColor : AppColors.primary
      ),
      onPressed: onPressed,
      child : Text(
        text,
        style: TextStyle(
          color: AppColors.white,
          fontSize: 19,
          fontWeight: FontWeight.w100
        )
       )
      ),
    );
  }
}