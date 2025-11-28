import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../colors_screen.dart';

class RMTextField extends StatelessWidget {
  final String? hint;
  final String? label;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final TextAlign? align;
  final EdgeInsets? contentPadding;
  final TextInputType? keyboardType;
  final bool enableCounter;
  final int? maxLength;
  final int? minLines;
  final int? maxLines;
  final TextEditingController controller;
  final TextCapitalization textCapitalization;
  final Widget? prefix;
  final Widget? prefixIcon;
  final bool autofocus;
  final List<TextInputFormatter>? inputFormatters;
  final Function(PointerDownEvent event)? onTapOutside;
  final Function()? onEditingComplete;
  final Function(String val)? onChanged;

  const RMTextField({
    Key? key,
    required this.controller,
    this.hint,
    this.label,
    this.color,
    this.fontSize,
    this.fontWeight,
    this.align,
    this.contentPadding,
    this.keyboardType,
    this.enableCounter = false,
    this.textCapitalization = TextCapitalization.none,
    this.maxLength,
    this.minLines,
    this.maxLines,
    this.prefix,
    this.prefixIcon,
    this.autofocus = false,
    this.inputFormatters,
    this.onTapOutside,
    this.onEditingComplete,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onTapOutside: onTapOutside,
      onEditingComplete: onEditingComplete,
      onChanged: onChanged,
      textAlign: align ?? TextAlign.start,
      style: TextStyle(
        color: color ?? ColorsClass.primaryColor,
        fontSize: fontSize ?? 15,
        fontWeight: fontWeight ?? FontWeight.normal,
      ),
      inputFormatters: inputFormatters,
      minLines: minLines,
      maxLines: maxLines,
      maxLength: maxLength,
      autofocus: autofocus,
      textCapitalization: textCapitalization,
      keyboardType: keyboardType ?? TextInputType.text,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.fromLTRB(15, 15, 15, 10),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        prefix: prefix,
        prefixIcon: prefixIcon,
        hintText: hint,
        labelText: label,
        counterText: enableCounter ? null : '',
        hintStyle: TextStyle(
          color: Colors.grey,
          fontSize: fontSize ?? 15,
          fontWeight: fontWeight ?? FontWeight.normal,
        ),
        // contentPadding: contentPadding,
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),
        errorBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),
        focusedErrorBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),
      ),
    );
  }
}

// class RMSearchBar extends StatelessWidget {
//   final String hint;
//   const RMSearchBar({super.key, required this.hint, required TextEditingController controller, required Future<void> Function(dynamic value) onSubmitted});
//
//   @override
//   Widget build(BuildContext context) {
//     return TextFormField(
//       decoration: InputDecoration(
//         contentPadding: EdgeInsets.all(10),
//         hintText: hint,
//         hintStyle:
//             TextStyle(fontWeight: FontWeight.normal, color: ColorsClass.gray),
//         prefixIcon: Icon(
//           Icons.near_me_sharp,
//           color: ColorsClass.gray,
//         ),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(5),
//         ),
//         enabledBorder: const OutlineInputBorder(
//           borderSide: BorderSide(color: ColorsClass.gray),
//         ),
//         focusedBorder: const OutlineInputBorder(
//           borderSide: BorderSide(color: ColorsClass.gray),
//         ),
//         errorBorder: const OutlineInputBorder(
//           borderSide: BorderSide(color: ColorsClass.gray),
//         ),
//         focusedErrorBorder: const OutlineInputBorder(
//           borderSide: BorderSide(color: ColorsClass.gray),
//         ),
//       ),
//     );
//   }
// }
