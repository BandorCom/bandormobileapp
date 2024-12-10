import 'package:bandar_motor/app/home/viewmodel/beranda_vm.dart';
import 'package:bandar_motor/app/home/viewmodel/search_result_vm.dart';
import 'package:bandar_motor/app/home/widgets/product_card_widget.dart';
import 'package:bandar_motor/app/home/widgets/sparepart_card_widget.dart';
import 'package:bandar_motor/app/product/cubits/product_cubit.dart';
import 'package:bandar_motor/app/product/cubits/product_state.dart';
import 'package:bandar_motor/app/product/cubits/sparepart_cubit.dart';
import 'package:bandar_motor/app/product/cubits/sparepart_state.dart';
import 'package:bandar_motor/app/product/product_filter_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/custom_textfield.dart';
import 'package:bandar_motor/shared/widgets/pagination_list_widget.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stacked/stacked.dart';

class SearchResultPage extends StatelessWidget {
  final ProductFilterModel? currentFilter;
  final CategoryTypeEnum type;
  const SearchResultPage({super.key, this.currentFilter, required this.type});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<SearchResultVM>.reactive(viewModelBuilder: () {
      return SearchResultVM();
    }, onViewModelReady: (model) {
      model.onInitPage(context, currentFilter: currentFilter, type: type);
    }, builder: (context, model, child) {
      return StatusbarWidget(
          child: Scaffold(
        body: Column(
          children: [
            Container(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + margin24 / 2,
              ),
              decoration: BoxDecoration(
                  border: Border(
                      bottom: BorderSide(
                          color: isDarkTheme(context)
                              ? Colors.white12
                              : Colors.black12))),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: margin16),
                    child: IntrinsicHeight(
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: Icon(
                              Icons.arrow_back,
                              color: isDarkTheme(context)
                                  ? Colors.white
                                  : Colors.black87,
                            ),
                          ),
                          SizedBox(
                            width: margin16,
                          ),
                          Expanded(
                              child: CustomTextfield(
                            hintText: 'Cari..',
                            controller: model.searchController,
                            onChanged: (value) {
                              model.onSearchChanged(context, value);
                            },
                            prefixWidget: const Icon(Icons.search),
                          )),
                          SizedBox(
                            width: margin16,
                          ),
                          AspectRatio(
                            aspectRatio: 1,
                            child: GestureDetector(
                              onTap: () {
                                model.onTapFilter(context);
                              },
                              child: Container(
                                width: double.infinity,
                                height: double.infinity,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: model
                                            .getFilterApplied(context)
                                            .isNotEmpty
                                        ? Theme.of(context).primaryColor
                                        : Colors.transparent,
                                    border: Border.all(
                                        color: Theme.of(context).primaryColor)),
                                alignment: Alignment.center,
                                child: Stack(
                                  children: [
                                    Container(
                                      alignment: Alignment.center,
                                      child: Icon(
                                        Icons.filter_alt_rounded,
                                        color: model
                                                .getFilterApplied(context)
                                                .isEmpty
                                            ? Theme.of(context).primaryColor
                                            : Colors.white,
                                      ),
                                    ),
                                    model.getFilterApplied(context).isEmpty
                                        ? Container()
                                        : Positioned(
                                            top: margin4,
                                            right: margin8,
                                            child: Container(
                                              padding: EdgeInsets.all(margin4),
                                              decoration: const BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: Colors.red),
                                              child: Text(
                                                model
                                                    .getFilterApplied(context)
                                                    .length
                                                    .toString(),
                                                style: mainBody6.copyWith(
                                                    color: Colors.white),
                                              ),
                                            ),
                                          ),
                                  ],
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  Row(children: [
                    Flexible(
                      flex: 1,
                      child: GestureDetector(
                        onTap: () {
                          model.onChangeIndex(context, 0);
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: margin16),
                          decoration: BoxDecoration(
                              border: Border(
                                  bottom: BorderSide(
                                      color: model.selectedIndex == 0
                                          ? Theme.of(context).primaryColor
                                          : Colors.transparent))),
                          alignment: Alignment.center,
                          child: Text(
                            'Motor',
                            style: model.selectedIndex == 0
                                ? mainBody4.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(context).primaryColor)
                                : mainBodyFont(context),
                          ),
                        ),
                      ),
                    ),
                    Flexible(
                      flex: 1,
                      child: GestureDetector(
                        onTap: () {
                          model.onChangeIndex(context, 1);
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: margin16),
                          decoration: BoxDecoration(
                              border: Border(
                                  bottom: BorderSide(
                                      color: model.selectedIndex == 1
                                          ? Theme.of(context).primaryColor
                                          : Colors.transparent))),
                          alignment: Alignment.center,
                          child: Text(
                            'Sparepart',
                            style: model.selectedIndex == 1
                                ? mainBody4.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(context).primaryColor)
                                : mainBodyFont(context),
                          ),
                        ),
                      ),
                    ),
                    Flexible(
                      flex: 1,
                      child: GestureDetector(
                        onTap: () {
                          model.onChangeIndex(context, 2);
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: margin16),
                          decoration: BoxDecoration(
                              border: Border(
                                  bottom: BorderSide(
                                      color: model.selectedIndex == 2
                                          ? Theme.of(context).primaryColor
                                          : Colors.transparent))),
                          alignment: Alignment.center,
                          child: Text(
                            'Apparel',
                            style: model.selectedIndex == 2
                                ? mainBody4.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(context).primaryColor)
                                : mainBodyFont(context),
                          ),
                        ),
                      ),
                    ),
                  ]),
                ],
              ),
            ),
            model.getFilterApplied(context).isEmpty
                ? Container()
                : Container(
                    margin: EdgeInsets.only(top: margin16),
                    width: double.infinity,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(
                            model.getFilterApplied(context).length, (index) {
                          return Container(
                            margin: EdgeInsets.only(
                                left: index == 0 ? margin16 : margin4,
                                right: index ==
                                        model.getFilterApplied(context).length -
                                            1
                                    ? margin16
                                    : 0),
                            padding: EdgeInsets.symmetric(
                                vertical: margin4, horizontal: margin8),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                    color: Theme.of(context).primaryColor)),
                            child: Text(
                              model.getFilterApplied(context)[index],
                              style: mainBody5.copyWith(
                                  color: Theme.of(context).primaryColor),
                            ),
                          );
                        }),
                      ),
                    ),
                  ),
            Expanded(
                child: model.selectedIndex != 0
                    ? PaginationWidgetListview(
                        isLoading: false,
                        bottomMargin: 32,
                        onRefresh: () {
                          model.onLoadDataSparepartFilter(context, type: type);
                        },
                        onEndPage: () {},
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: margin24),
                          width: double.infinity,
                          child: BlocBuilder<SparepartCubit, SparepartState>(
                              bloc: model.sparepartCubit,
                              builder: (context, state) {
                                if (state is SparepartLoading) {
                                  return Container(
                                    margin: EdgeInsets.only(top: margin32),
                                    alignment: Alignment.center,
                                    child: CircularProgressIndicator(
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  );
                                } else if (state is SparepartLoaded) {
                                  return Container(
                                    margin: EdgeInsets.only(top: margin16),
                                    child: Wrap(
                                      runSpacing: margin16,
                                      alignment: WrapAlignment.spaceBetween,
                                      children: List.generate(
                                          state.data.data.length, (index) {
                                        return FractionallySizedBox(
                                            widthFactor: 0.48,
                                            child: SparepartCardWidget(
                                              data: state.data.data[index],
                                            ));
                                      }),
                                    ),
                                  );
                                } else {
                                  return const Text('Failed');
                                }
                              }),
                        ),
                      )
                    : PaginationWidgetListview(
                        isLoading: false,
                        bottomMargin: 32,
                        onRefresh: () {
                          model.onLoadDataProductFilter(context);
                        },
                        onEndPage: () {},
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: margin24),
                          width: double.infinity,
                          child: BlocBuilder<ProductCubit, ProductState>(
                              bloc: model.productCubit,
                              builder: (context, state) {
                                if (state is ProductLoading) {
                                  return Container(
                                    margin: EdgeInsets.only(top: margin32),
                                    alignment: Alignment.center,
                                    child: CircularProgressIndicator(
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  );
                                } else if (state is ProductListLoaded) {
                                  return Container(
                                    margin: EdgeInsets.only(top: margin16),
                                    child: Wrap(
                                      runSpacing: margin16,
                                      alignment: WrapAlignment.spaceBetween,
                                      children: List.generate(
                                          state.data.data.length, (index) {
                                        return FractionallySizedBox(
                                            widthFactor: 0.48,
                                            child: ProductCardWidget(
                                              data: state.data.data[index],
                                            ));
                                      }),
                                    ),
                                  );
                                } else {
                                  return const Text('Failed');
                                }
                              }),
                        ),
                      ))
          ],
        ),
      ));
    });
  }
}
