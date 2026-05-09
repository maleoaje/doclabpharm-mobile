// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:doc_lab_pharm/ui/app_assets/app_color.dart';
import 'package:doc_lab_pharm/ui/app_assets/app_image.dart';
import 'package:doc_lab_pharm/ui/widget/text_form_widget.dart';
import 'package:doc_lab_pharm/ui/widget/text_widget.dart';
import 'package:stacked/stacked.dart';
import '../../../core/connect_end/view_model/auth_view_model.dart';
import '../../../core/core_folder/app/app.locator.dart';
import '../../app_assets/app_validatiion.dart';
import '../../widget/button_widget.dart';

// ignore: must_be_immutable
class DeleteScreen extends StatelessWidget {
  DeleteScreen({super.key});

  TextEditingController passwordTextController = TextEditingController();

  TextEditingController emailTextController = TextEditingController();

  GlobalKey<FormState> formKeyLogin = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<AuthViewModel>.reactive(
      viewModelBuilder: () => locator<AuthViewModel>(),
      onViewModelReady: (model) {},
      disposeViewModel: false,
      builder: (_, AuthViewModel model, __) {
        return Scaffold(
          backgroundColor: AppColor.white,
          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 60.w),
            child: Form(
              key: formKeyLogin,
              child: Column(
                children: [
                  SvgPicture.asset(AppImage.hands, height: 40.h, width: 40.w),
                  SizedBox(height: 10.h),
                  TextView(
                    text: 'Delete Account',
                    textStyle: GoogleFonts.gabarito(
                      color: AppColor.black,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 30.h),
                  TextFormWidget(
                    label: 'Email Address',
                    border: 10,
                    isFilled: true,
                    fillColor: AppColor.white,
                    controller: emailTextController,
                    prefixWidget: Padding(
                      padding: EdgeInsets.all(9.2.w),
                      child: SvgPicture.asset(
                        AppImage.message,
                        height: 20.h,
                        width: 20.w,
                      ),
                    ),
                    validator: AppValidator.validateEmail(),
                  ),
                  SizedBox(height: 20.h),
                  TextFormWidget(
                    label: 'Enter your password',
                    border: 10,
                    isFilled: true,
                    fillColor: AppColor.white,
                    controller: passwordTextController,
                    prefixWidget: Padding(
                      padding: EdgeInsets.all(9.2.w),
                      child: SvgPicture.asset(
                        AppImage.lock,
                        height: 20.h,
                        width: 20.w,
                      ),
                    ),
                    suffixWidget: Padding(
                      padding: EdgeInsets.all(9.2.w),
                      child: GestureDetector(
                        onTap: model.isOnTogglePassword,
                        child: SvgPicture.asset(
                          !model.isTogglePassword
                              ? AppImage.close_eye
                              : AppImage.opened_eye,
                          color: AppColor.grey,
                          height: !model.isTogglePassword ? 20.h : 14.h,
                          width: !model.isTogglePassword ? 20.w : 14.h,
                        ),
                      ),
                    ),
                    obscureText: !model.isTogglePassword,
                    validator: AppValidator.validateString(),
                  ),
                  SizedBox(height: 20.h),
                  SizedBox(height: 60.h),
                  ButtonWidget(
                    buttonText: 'Delelte',
                    buttonColor: AppColor.primary1,
                    buttonBorderColor: AppColor.transparent,
                    textStyle: GoogleFonts.dmSans(
                      color: AppColor.white,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    onPressed: () {
                      if (formKeyLogin.currentState!.validate()) {
                        model.deleteUserAccount(context,
                            email: emailTextController.text.trim(),
                            password: passwordTextController.text.trim());
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
