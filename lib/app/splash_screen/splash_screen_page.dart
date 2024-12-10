import 'package:bandar_motor/app/splash_screen/splash_screen_vm.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class SplashScreenPage extends StatelessWidget {
  const SplashScreenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<SplashScreenVM>.reactive(viewModelBuilder: () {
      return SplashScreenVM();
    }, onViewModelReady: (model) {
      model.onInit(context);
    }, builder: (context, model, child) {
      return StatusbarWidget(
          customBrightness: Brightness.dark,
          child: Scaffold(
            body: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                  color: isDarkTheme(context) ? Colors.black : Colors.white
                  //     gradient: LinearGradient(colors: [
                  //   Color(0xff004643),
                  //   Color(0xff0C1618),
                  // ], begin: Alignment.topLeft, end: Alignment.bottomRight)
                  ),
              alignment: Alignment.center,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: const DecorationImage(
                        image: AssetImage('assets/logo_bator_1152.png'))),
              ),
            ),
          ));
    });
  }
}
