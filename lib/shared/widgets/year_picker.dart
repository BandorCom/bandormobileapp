import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/custom_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Future<int?> showYearPicker(BuildContext context,
    {required String title, int? maxYear, int? minYear}) async {
  int? returnValue;

  returnValue = await showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.5,
          minHeight: MediaQuery.of(context).size.height * 0.5),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return YearPickerCustomWidget(
          title: title,
          maxYear: maxYear,
          minYear: minYear,
        );
      });
  return returnValue;
}

class YearPickerCustomWidget extends StatefulWidget {
  final String title;
  final int? maxYear;
  final int? minYear;

  const YearPickerCustomWidget(
      {super.key, required this.title, this.maxYear, this.minYear});

  @override
  State<YearPickerCustomWidget> createState() => _YearPickerCustomWidgetState();
}

class _YearPickerCustomWidgetState extends State<YearPickerCustomWidget> {
  int selectedYear = DateTime.now().year;

  @override
  Widget build(BuildContext context) {
    List<int> finalData = [];

    for (var i = 0; i < 100; i++) {
      bool isShow = true;

      if (widget.minYear != null) {
        if ((DateTime.now().year - i) < widget.minYear!) {
          isShow = false;
        }
      }

      if (widget.maxYear != null) {
        if ((DateTime.now().year - i) > widget.maxYear!) {
          isShow = false;
        }
      }

      if (isShow) {
        finalData.add(DateTime.now().year - i);
      }
    }

    return Container(
      color: Colors.transparent,
      child: Column(
        children: [
          Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                  horizontal: margin16, vertical: margin24 / 2),
              decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.4),
                      blurRadius: 8,
                      offset: const Offset(1, -1), // Shadow position
                    ),
                  ],
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10)),
                  color: isDarkTheme(context) ? Colors.black : Colors.white),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(widget.title,
                      style: mainBodyFont(context, type: FontBodyType.body3)
                          .copyWith(fontSize: 14, fontWeight: FontWeight.bold)),
                  GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Icon(Icons.close,
                          color: isDarkTheme(context)
                              ? Colors.white
                              : Colors.black))
                ],
              )),
          Expanded(
            child: Container(
                color: isDarkTheme(context) ? Colors.black : Colors.white,
                child: CupertinoPicker(
                  itemExtent: 50,
                  onSelectedItemChanged: (value) {
                    setState(() {
                      selectedYear = (DateTime.now().year - value).toInt();
                    });
                  },
                  children: List.generate(finalData.length, (index) {
                    return Container(
                        height: 50,
                        alignment: Alignment.center,
                        child: Text(
                          finalData[index].toString(),
                          style: mainBodyFont(context, type: FontBodyType.body2)
                              .copyWith(fontWeight: FontWeight.bold),
                        ));
                  }),
                )),
          ),
          Container(
            color: isDarkTheme(context) ? Colors.black : Colors.white,
            padding: EdgeInsets.all(margin16),
            child: CustomButton(
              title: 'Simpan',
              onTap: () {
                Navigator.pop(context, selectedYear);
              },
            ),
          )
        ],
      ),
    );
  }
}
