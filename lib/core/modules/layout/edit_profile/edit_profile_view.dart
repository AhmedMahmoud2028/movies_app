import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/core/configuration/routes/app_routes_name.dart';
import 'package:movies_app/core/configuration/theme/app_colors.dart';
import 'package:movies_app/core/modules/widgets/app_button_widget.dart';
import 'package:movies_app/core/modules/widgets/app_text_form_field.dart';
import 'package:movies_app/core/service/snack_bar_service.dart';
import 'package:movies_app/main.dart';

import '../../../configuration/gen/assets.gen.dart';
import 'edit_profile_cubit.dart';
import 'edit_profile_states.dart';

class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  // تعريف الـ Controllers لاستقبال البيانات وتعديلها
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  // دالة عرض نافذة تأكيد حذف الحساب
  void _showDeleteAccountDialog(BuildContext parentContext) {
    showDialog(
      context: parentContext,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E1E1E),
          title: const Text(
            "Delete Account",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          content: const Text(
            "Are you sure you want to delete your account?",
            style: TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              child: const Text(
                "Cancel",
                style: TextStyle(color: Colors.grey),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(); // إغلاق الـ Dialog أولاً
                // استدعاء دالة الحذف من الـ Cubit باستخدام الـ context الخارجي للشاشة
                parentContext.read<EditProfileCubit>().deleteAccount();
              },
              child: const Text(
                "Delete",
                style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocProvider(
      create: (context) => EditProfileCubit(),
      child: SafeArea(
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          appBar: AppBar(
            leading: GestureDetector(
              onTap: () {
                navigatorKey.currentState?.pop();
              },
              child: Icon(Icons.arrow_back, color: AppColors.buttonView),
            ),
            title: Text(
              "Edit Profile",
              style: theme.textTheme.bodyLarge?.copyWith(color: AppColors.buttonView),
            ),
          ),

          body: BlocConsumer<EditProfileCubit, EditProfileStates>(
            listener: (context, state) {
              if (state is DeleteAccountSuccess) {
              SnackBarService.showSuccessMessage("Your Account has been Deleted Successfully");
                navigatorKey.currentState?.pushNamedAndRemoveUntil(AppRoutesName.logIn, (route) => false);
              } else if (state is UpdateProfileSuccess){
                SnackBarService.showSuccessMessage("Profile Updated successfully");
                navigatorKey.currentState?.pop();
              } else if (state is EditProfileError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            builder: (context, state) {
              bool isLoading = state is EditProfileLoading;

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 120.0, vertical: 40),
                      child: CircleAvatar(
                        radius: 50,
                        backgroundImage: Assets.images.avatar1.provider(),
                      ),
                    ),

                    AppTextFormField(
                      hintText: "Enter Your Name",
                      controller: nameController,
                      prefixIcon: Assets.icons.profileIcon.svg(),
                    ),
                    const SizedBox(height: 20),

                    AppTextFormField(
                      hintText: "Enter Your Phone Number",
                      controller: phoneController,
                      prefixIcon: Assets.icons.phoneIcon.svg(),
                    ),
                    const SizedBox(height: 20),

                    Text(
                      "Reset Password",
                      style: theme.textTheme.bodyLarge?.copyWith(
                          color: AppColors.textMain,
                          fontWeight: FontWeight.w500,
                          fontSize: 14),
                      textAlign: TextAlign.start,
                    ),

                    const Spacer(),
                    AppButtonWidget(
                      onTap: isLoading
                          ? null
                          : () {
                        _showDeleteAccountDialog(context);
                      },
                      title: "Delete Account",
                      backgroundColor: AppColors.redButton,
                      titleColor: AppColors.textMain,
                    ),
                    const SizedBox(height: 20),

                    AppButtonWidget(
                      onTap: isLoading
                          ? null
                          : () {
                        context.read<EditProfileCubit>().updateUserData(
                          name: nameController.text.trim(),
                          phone: phoneController.text.trim(),
                        );
                      },
                      title: isLoading ? "Loading..." : "Update Data",
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}