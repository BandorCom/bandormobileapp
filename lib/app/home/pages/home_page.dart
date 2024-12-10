import 'package:bandar_motor/app/cart/cubits/cart_cubit.dart';
import 'package:bandar_motor/app/home/viewmodel/home_vm.dart';
import 'package:bandar_motor/app/home/widgets/bottom_navigation_widget.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stacked/stacked.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<HomeVM>.reactive(viewModelBuilder: () {
      return HomeVM();
    }, onViewModelReady: (model) {
      BlocProvider.of<CartCubit>(context).onLoadCart(context);
    }, builder: (context, model, child) {
      return PopScope(
        canPop: false,
        onPopInvoked: (value) {
          model.onBackButton(context);
        },
        child: StatusbarWidget(
            customBrightness:
                isDarkTheme(context) ? Brightness.light : Brightness.dark,
            child: Scaffold(
              body: Stack(
                children: [
                  model.getScreenWidget(context, model),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: BottomNavigationWidget(
                      model: model,
                    ),
                  )
                ],
              ),
            )),
      );
    });
  }
}
