import 'package:bandar_motor/app/home/viewmodel/beranda_vm.dart';
import 'package:bandar_motor/app/home/widgets/sparepart_card_widget.dart';
import 'package:bandar_motor/app/product/cubits/sparepart_cubit.dart';
import 'package:bandar_motor/app/product/cubits/sparepart_state.dart';
import 'package:bandar_motor/shared/cubits/const/const_helper.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/pagination_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BerandaSparepartSection extends StatelessWidget {
  final BerandaVM model;
  const BerandaSparepartSection({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children:
                  List.generate(model.dataFilterSparepart.length, (index) {
                return GestureDetector(
                  onTap: () {
                    model.onChangeFilterSparepart(index);
                  },
                  child: Container(
                    padding: EdgeInsets.only(
                        top: margin4,
                        bottom: margin4,
                        left: margin24 / 2,
                        right: margin24 / 2),
                    margin:
                        EdgeInsets.only(left: index == 0 ? margin16 : margin4),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border:
                            Border.all(color: Theme.of(context).primaryColor),
                        color: model.selectedFiltersparepart == index
                            ? Theme.of(context).primaryColor
                            : Colors.transparent),
                    child: Text(
                      model.dataFilterSparepart[index],
                      style: mainBody4.copyWith(
                          color: model.selectedFiltersparepart == index
                              ? Colors.white
                              : isDarkTheme(context)
                                  ? Colors.white54
                                  : Colors.black54,
                          fontWeight: model.selectedFiltersparepart == index
                              ? FontWeight.bold
                              : FontWeight.normal),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
        SizedBox(
          height: margin16,
        ),
        Expanded(
          child: PaginationWidgetListview(
            isLoading: false,
            bottomMargin: 120,
            onRefresh: () {
              model.sparepartCubit.onLoadSparepart(context,
                  categoryId: ConstHelper.sparepartId);
            },
            onEndPage: () {},
            child: SizedBox(
              width: double.infinity,
              child: Column(
                children: [
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: margin24),
                    width: double.infinity,
                    child: BlocBuilder<SparepartCubit, SparepartState>(
                        bloc: model.sparepartCubit,
                        builder: (context, state) {
                          if (state is SparepartLoading) {
                            return Center(
                              child: CircularProgressIndicator(
                                color: Theme.of(context).primaryColor,
                              ),
                            );
                          } else if (state is SparepartLoaded) {
                            return Wrap(
                              runSpacing: margin16,
                              alignment: WrapAlignment.spaceBetween,
                              children: List.generate(state.data.data.length,
                                  (index) {
                                return FractionallySizedBox(
                                    widthFactor: 0.48,
                                    child: SparepartCardWidget(
                                      data: state.data.data[index],
                                    ));
                              }),
                            );
                          } else {
                            return const Text('Failed');
                          }
                        }),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
