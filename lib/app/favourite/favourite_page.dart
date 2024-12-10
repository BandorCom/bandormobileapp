import 'package:bandar_motor/app/favourite/favourite_vm.dart';
import 'package:bandar_motor/app/home/viewmodel/beranda_vm.dart';
import 'package:bandar_motor/app/home/widgets/product_card_widget.dart';
import 'package:bandar_motor/app/home/widgets/sparepart_card_widget.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/failed_data_widget.dart';
import 'package:bandar_motor/shared/widgets/no_data_widget.dart';
import 'package:bandar_motor/shared/widgets/pagination_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stacked/stacked.dart';

class FavouritePage extends StatelessWidget {
  const FavouritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<FavouriteVM>.reactive(viewModelBuilder: () {
      return FavouriteVM();
    }, onViewModelReady: (model) {
      model.onInit(context);
    }, builder: (context, model, child) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + margin8,
              left: margin16,
              right: margin16,
            ),
            child: Text(
              Languages.of(context).favourite,
              style: mainBodyFont(context)
                  .copyWith(fontWeight: FontWeight.bold, fontSize: 24),
            ),
          ),
          SizedBox(
            height: margin8,
          ),
          Container(
            margin:
                EdgeInsets.only(top: margin8, left: margin16, bottom: margin16),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(model.getCategoryTitle(context).length,
                    (index) {
                  return GestureDetector(
                    onTap: () {
                      model.onChangeCategory(
                          context, model.getCategoryType()[index]);
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          vertical: margin8, horizontal: margin16),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: model.selectedCategory ==
                                  model.getCategoryType()[index]
                              ? Theme.of(context).primaryColor
                              : Colors.transparent),
                      child: Text(
                        model.getCategoryTitle(context)[index],
                        style: mainBody4.copyWith(
                            color: model.selectedCategory ==
                                    model.getCategoryType()[index]
                                ? Colors.white
                                : isDarkTheme(context)
                                    ? Colors.white54
                                    : Colors.black54,
                            fontWeight: model.selectedCategory ==
                                    model.getCategoryType()[index]
                                ? FontWeight.bold
                                : FontWeight.normal),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
          Expanded(
              child: BlocBuilder<FetchCubit, FetchState>(
                  bloc: model.likesCubit,
                  builder: (context, state) {
                    if (state is FavouriteListLoaded) {
                      if (state.data.data.isEmpty) {
                        return const NoDataWidget();
                      }

                      return PaginationWidgetListview(
                          isLoading: false,
                          onRefresh: () {},
                          onEndPage: () {},
                          child: SizedBox(
                              width: double.infinity,
                              child: Column(children: [
                                Container(
                                    margin: EdgeInsets.symmetric(
                                        horizontal: margin24),
                                    width: double.infinity,
                                    child: model.selectedCategory ==
                                            CategoryTypeEnum.bike
                                        ? Wrap(
                                            runSpacing: margin16,
                                            alignment:
                                                WrapAlignment.spaceBetween,
                                            children: List.generate(
                                                state.data.data.length,
                                                (index) {
                                              if (state.data.data[index].data !=
                                                  null) {
                                                return FractionallySizedBox(
                                                    widthFactor: 0.48,
                                                    child: ProductCardWidget(
                                                      data: state.data
                                                          .data[index].data!,
                                                      deleteAction: () {
                                                        model.deleteFavourite(
                                                            context,
                                                            state
                                                                .data
                                                                .data[index]
                                                                .data!
                                                                .slug);
                                                      },
                                                    ));
                                              }

                                              return Container();
                                            }),
                                          )
                                        : Wrap(
                                            runSpacing: margin16,
                                            alignment:
                                                WrapAlignment.spaceBetween,
                                            children: List.generate(
                                                state.data.data.length,
                                                (index) {
                                              if (state.data.data[index]
                                                      .dataSparepart !=
                                                  null) {
                                                return FractionallySizedBox(
                                                    widthFactor: 0.48,
                                                    child: SparepartCardWidget(
                                                      data: state
                                                          .data
                                                          .data[index]
                                                          .dataSparepart!,
                                                      deleteAction: () {
                                                        model.deleteFavourite(
                                                            context,
                                                            state
                                                                .data
                                                                .data[index]
                                                                .dataSparepart!
                                                                .slug);
                                                      },
                                                    ));
                                              }

                                              return Container();
                                            }),
                                          )),
                                const SizedBox(height: 110)
                              ])));
                    } else if (state is FetchLoading) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: Theme.of(context).primaryColor,
                        ),
                      );
                    } else {
                      return FailedDataWidget(
                        onRetry: () {
                          model.likesCubit.onLoadMyLikes(context,
                              type: model.selectedCategory);
                        },
                      );
                    }
                  })),
        ],
      );
    });
  }
}
