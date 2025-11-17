import 'package:deash_board/core/controller/c_theme.dart';
import 'package:deash_board/presentations/screens/s_deshboard.dart';
import 'package:deash_board/presentations/screens/test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

void main() async {
  await ScreenUtil.ensureScreenSize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final cTheme = Get.put(CTheme());

    return ScreenUtilInit(
      designSize: const Size(1000, 720),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, _) {
        return GetBuilder<CTheme>(
          builder: (cTheme) {
            print("theme updated");
            return GetMaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'Flutter Demo',
              theme: cTheme.lightTheme,
              darkTheme: cTheme.darkTheme,
              themeMode: ThemeMode.light, // we are using only light theme
              home: SDeshboard(),
            );
          },
        );
      },
    );
  }
}
