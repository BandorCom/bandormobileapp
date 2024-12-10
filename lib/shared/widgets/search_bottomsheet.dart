import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';

Future<int?> modalBottomSheetWithSearch(BuildContext context,
    {required List<String> data,
    required String title,
    Widget? customWidget}) async {
  int? returnValue;

  returnValue = await showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.85,
          minHeight: MediaQuery.of(context).size.height * 0.85),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return SearchBottomSheetWidget(title: title, data: data);
      });
  return returnValue;
}

class SearchBottomSheetWidget extends StatefulWidget {
  final String title;
  final List<String> data;
  const SearchBottomSheetWidget(
      {super.key, required this.title, required this.data});

  @override
  State<SearchBottomSheetWidget> createState() =>
      _SearchBottomSheetWidgetState();
}

class _SearchBottomSheetWidgetState extends State<SearchBottomSheetWidget> {
  TextEditingController searchController = TextEditingController();
  String searchValue = '';

  @override
  Widget build(BuildContext context) {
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
                  color: isDarkTheme(context) ? Colors.black87 : Colors.white),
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
                              : Colors.black87))
                ],
              )),
          Container(
            color: isDarkTheme(context) ? Colors.black87 : Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            child: CustomTextfield(
                controller: searchController,
                onChanged: (value) {
                  setState(() {
                    searchValue = value;
                  });
                },
                prefixWidget: const Icon(Icons.search),
                hintText: 'Cari ${widget.title}'),
          ),
          Expanded(
            child: Container(
              color: isDarkTheme(context) ? Colors.black87 : Colors.white,
              child: ListView(
                children: List.generate(widget.data.length, (index) {
                  bool isShow = false;

                  if (widget.data[index]
                      .toLowerCase()
                      .contains(searchValue.toLowerCase())) {
                    isShow = true;
                  }

                  return !isShow
                      ? Container()
                      : GestureDetector(
                          onTap: () {
                            Navigator.pop(context, index);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 12, horizontal: 16),
                            decoration: BoxDecoration(
                                border: Border(
                                    bottom: BorderSide(
                                        color: isDarkTheme(context)
                                            ? Colors.white12
                                            : Colors.black12))),
                            child: Text(
                              widget.data[index],
                              style: mainBodyFont(context,
                                      type: FontBodyType.body3)
                                  .copyWith(fontSize: 14),
                            ),
                          ),
                        );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
