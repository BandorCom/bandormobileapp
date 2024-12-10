import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';

class EvidenceCarouselPage extends StatefulWidget {
  final List<String> data;
  final int currentIndex;
  const EvidenceCarouselPage(
      {super.key, required this.data, this.currentIndex = 0});

  @override
  State<EvidenceCarouselPage> createState() => _EvidenceCarouselPageState();
}

class _EvidenceCarouselPageState extends State<EvidenceCarouselPage> {
  int currentIndex = 0;

  @override
  void initState() {
    setState(() {
      currentIndex = widget.currentIndex;
    });
    super.initState();
  }

  Widget getEvidenWidget() {
    return SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: PhotoView(
        imageProvider: NetworkImage(widget.data[currentIndex]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StatusbarWidget(
        child: Scaffold(
      body: Stack(
        children: [
          getEvidenWidget(),
          Positioned(
            right: margin8,
            top: margin8 + MediaQuery.of(context).padding.top,
            child: GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              child: Container(
                width: 45,
                height: 45,
                decoration: const BoxDecoration(
                    shape: BoxShape.circle, color: Colors.black54),
                child: const Icon(
                  Icons.close,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          Positioned(
            right: margin8,
            bottom: margin8 + MediaQuery.of(context).padding.bottom,
            child: Container(
                padding: EdgeInsets.symmetric(
                    vertical: margin4, horizontal: margin8),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.black54),
                child: Text(
                  "${currentIndex + 1}/${widget.data.length}",
                  style: mainBody5.copyWith(color: Colors.white),
                )),
          )
        ],
      ),
    ));
  }
}
