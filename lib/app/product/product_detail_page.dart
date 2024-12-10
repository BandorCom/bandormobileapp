import 'package:bandar_motor/app/product/cubits/product_cubit.dart';
import 'package:bandar_motor/app/product/cubits/product_state.dart';
import 'package:bandar_motor/app/product/product_detail_vm.dart';
import 'package:bandar_motor/app/product/widgets/product_data_detail_widget.dart';
import 'package:bandar_motor/shared/api/api_connection.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:bandar_motor/shared/functions/currency_formater.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/models/product_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/image_carousel_page.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stacked/stacked.dart';

class ProductDetailPage extends StatelessWidget {
  final String id;
  const ProductDetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<ProductDetailVM>.reactive(viewModelBuilder: () {
      return ProductDetailVM();
    }, onViewModelReady: (model) {
      model.onInitData(context, id);
      model.onLoadLikeStatus(context, id);
    }, builder: (context, model, child) {
      return StatusbarWidget(
        child: Scaffold(
          body: Column(
            children: [
              Container(
                padding: EdgeInsets.only(
                    top: MediaQuery.of(context).padding.top + margin8,
                    bottom: margin16,
                    left: margin16,
                    right: margin16),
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
                      width: margin4,
                    ),
                    Expanded(child: Container()),
                    SizedBox(
                      width: margin4,
                    ),
                    Icon(
                      Icons.share,
                      color:
                          isDarkTheme(context) ? Colors.white : Colors.black87,
                    )
                  ],
                ),
              ),
              Expanded(
                  child: BlocBuilder<ProductCubit, ProductState>(
                      bloc: model.productCubit,
                      builder: (context, state) {
                        if (state is ProductLoading) {
                          return Center(
                            child: CircularProgressIndicator(
                              color: Theme.of(context).primaryColor,
                            ),
                          );
                        } else if (state is ProductDetailLoaded) {
                          ProductModel data = state.data;

                          return Column(
                            children: [
                              Expanded(
                                child: ListView(
                                  padding: EdgeInsets.zero,
                                  children: [
                                    Container(
                                      margin: EdgeInsets.symmetric(
                                          horizontal: margin16),
                                      child: AspectRatio(
                                          aspectRatio: 1,
                                          child: Stack(
                                            children: [
                                              CarouselSlider(
                                                  items: List.generate(
                                                      data.images.length,
                                                      (index) {
                                                    return GestureDetector(
                                                      onTap: () {
                                                        Navigator.push(
                                                            context,
                                                            MaterialPageRoute(
                                                                builder: (_) =>
                                                                    EvidenceCarouselPage(
                                                                      data: List.generate(
                                                                          data.images
                                                                              .length,
                                                                          (index) {
                                                                        return data
                                                                            .images[index]
                                                                            .url;
                                                                      }),
                                                                      currentIndex:
                                                                          index,
                                                                    )));
                                                      },
                                                      child: Container(
                                                        decoration: BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8),
                                                            color: isDarkTheme(
                                                                    context)
                                                                ? Colors.white12
                                                                : Colors
                                                                    .black12,
                                                            image: DecorationImage(
                                                                fit: BoxFit
                                                                    .cover,
                                                                image: NetworkImage(
                                                                    data
                                                                        .images[
                                                                            index]
                                                                        .url))),
                                                      ),
                                                    );
                                                  }),
                                                  options: CarouselOptions(
                                                      enableInfiniteScroll:
                                                          true,
                                                      onPageChanged:
                                                          (value, _) {
                                                        model
                                                            .onChangeSelectedImage(
                                                                value);
                                                      },
                                                      autoPlay: false,
                                                      autoPlayInterval:
                                                          const Duration(
                                                              seconds: 10),
                                                      height: double.infinity,
                                                      viewportFraction: 1)),
                                              Positioned(
                                                bottom: margin8,
                                                right: margin8,
                                                child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                      vertical: margin4,
                                                      horizontal: margin8),
                                                  decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              20),
                                                      color: Colors.black54),
                                                  child: Text(
                                                    '${model.selectedImage + 1}/${data.images.length}',
                                                    style: mainBody5.copyWith(
                                                        color: Colors.white),
                                                  ),
                                                ),
                                              )
                                            ],
                                          )),
                                    ),
                                    SizedBox(
                                      height: margin16,
                                    ),
                                    Container(
                                      margin: EdgeInsets.symmetric(
                                          horizontal: margin16),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  data.name,
                                                  style: mainBodyFont(context),
                                                ),
                                                Row(
                                                  children: [
                                                    Icon(
                                                      Icons.location_on,
                                                      color:
                                                          isDarkTheme(context)
                                                              ? Colors.white
                                                              : Colors.black87,
                                                    ),
                                                    const SizedBox(
                                                      width: 2,
                                                    ),
                                                    BlocBuilder<FetchCubit,
                                                            FetchState>(
                                                        bloc: model.cityCubit,
                                                        builder: (context,
                                                            cityState) {
                                                          return BlocBuilder<
                                                              FetchCubit,
                                                              FetchState>(
                                                            bloc: model
                                                                .districtCubit,
                                                            builder: (context,
                                                                districtState) {
                                                              if (cityState
                                                                      is CityLoaded &&
                                                                  districtState
                                                                      is DistrictLoaded) {
                                                                return Expanded(
                                                                    child: Text(
                                                                  '${districtState.data[data.seller.districtCode]}, ${cityState.data[data.seller.cityCode]}',
                                                                  style: mainBodyFont(
                                                                      context),
                                                                ));
                                                              } else {
                                                                return SizedBox(
                                                                  width: 20,
                                                                  height: 20,
                                                                  child:
                                                                      CircularProgressIndicator(
                                                                    color: Theme.of(
                                                                            context)
                                                                        .primaryColor,
                                                                  ),
                                                                );
                                                              }
                                                            },
                                                          );
                                                        }),
                                                  ],
                                                )
                                              ],
                                            ),
                                          ),
                                          SizedBox(
                                            width: margin8,
                                          ),
                                          model.onRequestLikes
                                              ? SizedBox(
                                                  width: 24,
                                                  height: 24,
                                                  child:
                                                      CircularProgressIndicator(
                                                    color: Theme.of(context)
                                                        .primaryColor,
                                                  ),
                                                )
                                              : BlocBuilder<FetchCubit,
                                                      FetchState>(
                                                  bloc: model.statusLikeCubit,
                                                  builder:
                                                      (context, stateLike) {
                                                    if (stateLike
                                                        is LikeStatusProductLoaded) {
                                                      return GestureDetector(
                                                        onTap: () {
                                                          model
                                                              .onChangeStatusLike(
                                                                  context, id);
                                                        },
                                                        child: Container(
                                                          width: 45,
                                                          height: 45,
                                                          decoration: BoxDecoration(
                                                              shape: BoxShape
                                                                  .circle,
                                                              color: stateLike
                                                                      .data
                                                                  ? Colors.red
                                                                  : Colors
                                                                      .transparent),
                                                          child: Icon(
                                                            Icons
                                                                .favorite_rounded,
                                                            color: isDarkTheme(
                                                                    context)
                                                                ? Colors.white
                                                                : stateLike.data
                                                                    ? Colors
                                                                        .white
                                                                    : Colors
                                                                        .black54,
                                                          ),
                                                        ),
                                                      );
                                                    } else if (stateLike
                                                        is FetchLoading) {
                                                      return SizedBox(
                                                        width: 24,
                                                        height: 24,
                                                        child:
                                                            CircularProgressIndicator(
                                                          color:
                                                              Theme.of(context)
                                                                  .primaryColor,
                                                        ),
                                                      );
                                                    } else {
                                                      return Container();
                                                    }
                                                  })
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height: margin24,
                                    ),
                                    Container(
                                      margin: EdgeInsets.symmetric(
                                          horizontal: margin16),
                                      padding: EdgeInsets.all(margin16),
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          color: Theme.of(context)
                                              .primaryColor
                                              .withOpacity(0.1)),
                                      child: Row(
                                        children: [
                                          Container(
                                            width: 40,
                                            height: 40,
                                            decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: isDarkTheme(context)
                                                    ? Colors.white12
                                                    : Colors.black12,
                                                image: DecorationImage(
                                                    image: NetworkImage(
                                                        '$baseUrlStorage/${data.seller.avatar}'),
                                                    fit: BoxFit.cover)),
                                          ),
                                          SizedBox(
                                            width: margin8,
                                          ),
                                          Expanded(
                                              child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                data.seller.name,
                                                style: mainBodyFont(context)
                                                    .copyWith(
                                                        fontWeight:
                                                            FontWeight.bold),
                                              ),
                                              Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Icon(
                                                    Icons.location_on,
                                                    color: isDarkTheme(context)
                                                        ? Colors.white54
                                                        : Colors.black54,
                                                    size: 16,
                                                  ),
                                                  const SizedBox(
                                                    width: 2,
                                                  ),
                                                  BlocBuilder<FetchCubit,
                                                      FetchState>(
                                                    bloc: model.cityCubit,
                                                    builder:
                                                        (context, cityState) {
                                                      if (cityState
                                                          is CityLoaded) {
                                                        return Expanded(
                                                            child: Text(
                                                          cityState.data[data
                                                              .seller.cityCode],
                                                          style: mainBodyFont(
                                                              context,
                                                              type: FontBodyType
                                                                  .body5,
                                                              textOpacity:
                                                                  0.56),
                                                        ));
                                                      } else {
                                                        return SizedBox(
                                                          width: 20,
                                                          height: 20,
                                                          child:
                                                              CircularProgressIndicator(
                                                            color: Theme.of(
                                                                    context)
                                                                .primaryColor,
                                                          ),
                                                        );
                                                      }
                                                    },
                                                  )
                                                ],
                                              )
                                            ],
                                          )),
                                          Icon(
                                            Icons.arrow_forward_ios_rounded,
                                            color: isDarkTheme(context)
                                                ? Colors.white54
                                                : Colors.black54,
                                            size: 20,
                                          )
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height: margin16,
                                    ),
                                    Container(
                                      margin: EdgeInsets.symmetric(
                                          horizontal: margin16),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            Languages.of(context)
                                                .productInformation,
                                            style: mainBodyFont(context,
                                                    type: FontBodyType.body3)
                                                .copyWith(
                                                    fontWeight:
                                                        FontWeight.bold),
                                          ),
                                          SizedBox(
                                            height: margin8,
                                          ),
                                          ProductDataDetailWidget(
                                            title: Languages.of(context)
                                                .productType,
                                            data: data.category.name,
                                          ),
                                          ProductDataDetailWidget(
                                            title:
                                                Languages.of(context).category,
                                            data: data.subCategory.name,
                                          ),
                                          ProductDataDetailWidget(
                                            title: Languages.of(context).merk,
                                            data: data.merk.name,
                                          ),
                                          ProductDataDetailWidget(
                                            title: Languages.of(context).model,
                                            data: data.type.name,
                                          ),
                                          ProductDataDetailWidget(
                                            title: Languages.of(context).year,
                                            data: data.year,
                                          ),
                                          ProductDataDetailWidget(
                                            title:
                                                Languages.of(context).condition,
                                            data: data.condition == 'bekas'
                                                ? 'Bekas'
                                                : 'Baru',
                                          ),
                                          ProductDataDetailWidget(
                                            title: Languages.of(context).color,
                                            data: data.color ?? '-',
                                          ),
                                          ProductDataDetailWidget(
                                            title:
                                                '${Languages.of(context).odometer} (KM)',
                                            data: moneyChanger(data.odometer,
                                                customLabel: ''),
                                            isLastData: true,
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height: margin16,
                                    ),
                                    Container(
                                        margin: EdgeInsets.symmetric(
                                            horizontal: margin16),
                                        child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                Languages.of(context)
                                                    .productDesc,
                                                style: mainBodyFont(context,
                                                        type:
                                                            FontBodyType.body3)
                                                    .copyWith(
                                                        fontWeight:
                                                            FontWeight.bold),
                                              ),
                                              SizedBox(
                                                height: margin8,
                                              ),
                                              Text(
                                                data.desc,
                                                style: mainBodyFont(context),
                                              )
                                            ])),
                                    SizedBox(
                                      height: margin40,
                                    )
                                  ],
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                    border: Border(
                                        top: BorderSide(
                                            color: isDarkTheme(context)
                                                ? Colors.white12
                                                : Colors.black12))),
                                padding: EdgeInsets.all(margin16),
                                child: Row(
                                  children: [
                                    Expanded(
                                        child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          Languages.of(context).price,
                                          style: mainBodyFont(context,
                                              textOpacity: 0.54,
                                              type: FontBodyType.body5),
                                        ),
                                        Text(
                                          moneyChanger(data.price),
                                          style: mainBodyFont(context,
                                                  type: FontBodyType.body3)
                                              .copyWith(
                                                  fontWeight: FontWeight.bold),
                                        )
                                      ],
                                    )),
                                    IntrinsicHeight(
                                      child: Row(
                                        children: [
                                          GestureDetector(
                                            onTap: () {
                                              model.onChatSeller(context,
                                                  user: data.seller,
                                                  userId: data.seller.id,
                                                  productSlug: data.slug,
                                                  productId: data.id);
                                            },
                                            child: Container(
                                              padding: EdgeInsets.symmetric(
                                                  vertical: margin24 / 2,
                                                  horizontal: margin24),
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                  gradient:
                                                      const LinearGradient(
                                                          colors: [
                                                        Color(0xff004643),
                                                        Color(0xff0C1618),
                                                      ],
                                                          begin:
                                                              Alignment.topLeft,
                                                          end: Alignment
                                                              .bottomRight)),
                                              child: Text(
                                                Languages.of(context)
                                                    .chatSeller,
                                                style: mainBody5.copyWith(
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.white),
                                              ),
                                            ),
                                          ),
                                          data.seller.private
                                              ? Container()
                                              : Container(
                                                  margin: EdgeInsets.only(
                                                      left: margin8),
                                                  child: AspectRatio(
                                                    aspectRatio: 1,
                                                    child: Container(
                                                      width: double.infinity,
                                                      height: double.infinity,
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(8),
                                                          color: Theme.of(
                                                                  context)
                                                              .primaryColor),
                                                      alignment:
                                                          Alignment.center,
                                                      child: const Icon(
                                                          Icons.call,
                                                          color: Colors.white),
                                                    ),
                                                  ),
                                                )
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          );
                        } else {
                          return Container();
                        }
                      })),
            ],
          ),
        ),
      );
    });
  }
}
