import 'package:flutter/material.dart';
import 'package:untiteld3/core/utils/App_Colors.dart';

class CustomTextFormField extends StatelessWidget{
  const CustomTextFormField({super.key,required this.controller,
    required this.prefixIcon,required this.suffixIcon,required this.hintText
  ,required this.validator});
  final TextEditingController controller;
  final Widget prefixIcon;
  final Widget? suffixIcon;
  final String hintText;
  final String? Function(String?)? validator;
  @override
  Widget build(BuildContext context){
    return TextFormField(
      validator: validator,
      controller: controller,
      style: TextStyle(
        color: AppColors.black,
        fontSize: 14,
        fontWeight: FontWeight.w200
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.white,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        hintText: hintText,
        hintStyle: TextStyle(
          fontWeight: FontWeight.w100,
          fontSize: 14,
          color: AppColors.grey

        ),
          border: borderBuilder(),
          enabledBorder: borderBuilder(),
          focusedBorder: borderBuilder(color: AppColors.primary),
          errorBorder: borderBuilder(color: AppColors.red),
        focusedErrorBorder: borderBuilder(color: AppColors.primary),
         ),
      );

  }
  InputBorder borderBuilder({Color color = AppColors.grey})=>OutlineInputBorder(
    borderRadius: BorderRadius.circular(15),
    borderSide: BorderSide(
      color: color
    )
  );
}