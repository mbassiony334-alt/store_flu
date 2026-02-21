import 'package:flutter/material.dart';

/// CustomTextField
/// ----------------
/// ليه بنعمل widget مخصص؟
/*
  1️⃣ نقلل التكرار في الكود (DRY)
  2️⃣ نوحد شكل كل الحقول في التطبيق
  3️⃣ أي تعديل في التصميم يتم من مكان واحد
  4️⃣ كود أنضف وأسهل في القراءة والصيانة
*/

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,

    // ===== الحاجات اللي بتختلف من حقل للتاني =====

    /// controller
    /// نوعه: TextEditingController
    /// السبب:
    /// - نقرأ القيمة اللي المستخدم كتبها
    /// - نعدلها أو نمسحها من الكود
    required this.controller,

    /// label
    /// نوعه: String
    /// السبب:
    /// - اسم الحقل (Email, Password, Phone...)
    required this.label,

    /// hint
    /// نوعه: String
    /// السبب:
    /// - مثال توضيحي للمستخدم
    required this.hint,

    /// keyboardType
    /// نوعه: TextInputType
    /// السبب:
    /// - كل حقل له كيبورد مختلف (إيميل، رقم، نص)
    this.keyboardType = TextInputType.text,

    /// textInputAction
    /// نوعه: TextInputAction
    /// السبب:
    /// - التحكم في زر الكيبورد (next / done)
    this.textInputAction = TextInputAction.done,

    /// validator
    /// نوعه: String? Function(String?)
    /// السبب:
    /// - التحقق من صحة البيانات
    /// - بيرجع رسالة خطأ أو null
    this.validator,

    /// prefixIcon
    /// نوعه: IconData?
    /// السبب:
    /// - أيقونة توضح نوع الإدخال
    this.prefixIcon,

    /// obscureText
    /// نوعه: bool
    /// السبب:
    /// - إخفاء النص (باسورد)
    this.obscureText = false,

    /// maxLength
    /// نوعه: int
    /// السبب:
    /// - تحديد عدد الحروف
    this.maxLength = 50,
  });

  // ===== تعريف المتغيرات =====

  final TextEditingController controller;
  final String label;
  final String hint;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final String? Function(String?)? validator;
  final IconData? prefixIcon;
  final bool obscureText;
  final int maxLength;


  @override
  Widget build(BuildContext context) {
    return TextFormField(
      // الكنترولر الأساسي
      controller: controller,

      // نوع الكيبورد
      keyboardType: keyboardType,

      // زر الكيبورد
      textInputAction: textInputAction,

      // إخفاء النص (للباسورد)
      obscureText: obscureText,

      // أقصى عدد حروف
      maxLength: maxLength,

      // التحقق من البيانات
      validator: validator,
      autovalidateMode : AutovalidateMode.onUserInteraction,

      // ==============================
      // كل اللي تحت ده ثابت (مش بيتغير)
      // ==============================
      decoration: InputDecoration(
        /*
          ليه التصميم هنا مش في constructor؟
          ---------------------------------
          لأن:
          - شكل الحقول واحد في كل التطبيق
          - مش منطقي كل شاشة تغير اللون والبوردر
          - التعديل يكون من مكان واحد
        */
        labelText: label,
        hintText: hint,

        prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,

        filled: true,
        fillColor: Colors.grey.shade100,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 18,
        ),

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.grey),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.blue, width: 2),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
      ),
    );
  }
}
