import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:flutter/material.dart';
import 'package:lazy_load_scrollview/lazy_load_scrollview.dart';

class PaginationWidgetListview extends StatelessWidget {
  final Widget child;
  final Function onEndPage;
  final Function onRefresh;
  final bool isLoading;
  final double bottomMargin;

  const PaginationWidgetListview(
      {super.key,
      required this.child,
      required this.onEndPage,
      required this.onRefresh,
      required this.isLoading,
      this.bottomMargin = 0});

  @override
  Widget build(BuildContext context) {
    return LazyLoadScrollView(
      onEndOfPage: () {
        onEndPage();
      },
      child: RefreshIndicator(
        onRefresh: () async {
          onRefresh();
        },
        color: Theme.of(context).primaryColor,
        child: ListView(
          physics: const ClampingScrollPhysics(),
          padding: EdgeInsets.zero,
          children: [
            child,
            isLoading
                ? Container(
                    margin: EdgeInsets.symmetric(vertical: margin16),
                    alignment: Alignment.center,
                    child: CircularProgressIndicator(
                      color: Theme.of(context).primaryColor,
                    ),
                  )
                : Container(),
            SizedBox(
              height: bottomMargin,
            )
          ],
        ),
      ),
    );
  }
}
