import 'package:bandar_motor/app/cart/widgets/cart_widget.dart';
import 'package:bandar_motor/app/product/cubits/sparepart_cubit.dart';
import 'package:bandar_motor/app/product/cubits/sparepart_state.dart';
import 'package:bandar_motor/app/product/sparepart_detail_vm.dart';
import 'package:bandar_motor/app/product/widgets/product_data_detail_widget.dart';
import 'package:bandar_motor/shared/api/api_connection.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_state.dart';
import 'package:bandar_motor/shared/functions/currency_formater.dart';
import 'package:bandar_motor/shared/languages/languages.dart';
import 'package:bandar_motor/shared/models/sparepart_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/image_carousel_page.dart';
import 'package:bandar_motor/shared/widgets/status_bar_widget.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stacked/stacked.dart';

class SparepartDetailPage extends StatelessWidget {
  final String slug;
  final String id;
  const SparepartDetailPage({super.key, required this.slug, required this.id});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<SparepartDetailVM>.reactive(viewModelBuilder: () {
      return SparepartDetailVM();
    }, onViewModelReady: (model) {
      model.onInitData(context, slug: slug);
      model.onLoadLikeStatus(context, slug);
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
                    ),
                    SizedBox(
                      width: margin8,
                    ),
                    CartWidget.buildCartWidget(context,
                        child: Icon(
                          Icons.shopping_cart,
                          color: isDarkTheme(context)
                              ? Colors.white
                              : Colors.black87,
                        )),
                  ],
                ),
              ),
              Expanded(
                  child: BlocBuilder<SparepartCubit, SparepartState>(
                      bloc: model.sparepartCubit,
                      builder: (context, state) {
                        if (state is SparepartLoading) {
                          return Center(
                            child: CircularProgressIndicator(
                              color: Theme.of(context).primaryColor,
                            ),
                          );
                        } else if (state is SparepartDetailLoaded) {
                          SparepartModel data = state.data;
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
                                                                  context,
                                                                  slug);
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
                                                Languages.of(context).condition,
                                            data: data.condition == 'bekas'
                                                ? 'Bekas'
                                                : 'Baru',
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
                                                data.description,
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
                                padding: EdgeInsets.symmetric(
                                    horizontal: margin16, vertical: margin8),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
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
                                    ),
                                    SizedBox(
                                      height: margin24 / 2,
                                    ),
                                    IntrinsicHeight(
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: GestureDetector(
                                              onTap: () {
                                                model.onDirectBuy(context, id);
                                              },
                                              child: Container(
                                                padding: EdgeInsets.symmetric(
                                                  vertical: margin24 / 2,
                                                ),
                                                width: double.infinity,
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8),
                                                    border: Border.all(
                                                        color: Theme.of(context)
                                                            .primaryColor)),
                                                alignment: Alignment.center,
                                                child: Text(
                                                  'Beli Langsung',
                                                  style: mainBody5.copyWith(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Theme.of(context)
                                                          .primaryColor),
                                                ),
                                              ),
                                            ),
                                          ),
                                          SizedBox(
                                            width: margin8,
                                          ),
                                          Expanded(
                                            child: GestureDetector(
                                              onTap: () {
                                                model.onAddToCart(context, id);
                                              },
                                              child: Container(
                                                padding: EdgeInsets.symmetric(
                                                  vertical: margin24 / 2,
                                                ),
                                                width: double.infinity,
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8),
                                                    gradient:
                                                        const LinearGradient(
                                                            colors: [
                                                          Color(0xff004643),
                                                          Color(0xff0C1618),
                                                        ],
                                                            begin: Alignment
                                                                .topLeft,
                                                            end: Alignment
                                                                .bottomRight)),
                                                alignment: Alignment.center,
                                                child: Text(
                                                  '+ ${Languages.of(context).addToCart}',
                                                  style: mainBody5.copyWith(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.white),
                                                ),
                                              ),
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap: () {
                                              model.onChatSeller(context,
                                                  user: data.seller,
                                                  userId: data.seller.id,
                                                  productSlug: data.slug,
                                                  productId: data.id);
                                            },
                                            child: Container(
                                              alignment: Alignment.center,
                                              margin: EdgeInsets.only(
                                                  left: margin8),
                                              child: AspectRatio(
                                                aspectRatio: 1,
                                                child: Container(
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              8),
                                                      color: Theme.of(context)
                                                          .primaryColor),
                                                  alignment: Alignment.center,
                                                  child: const Icon(Icons.chat,
                                                      size: 18,
                                                      color: Colors.white),
                                                ),
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        } else {
                          return Text(
                            'test',
                            style: mainBody1.copyWith(color: Colors.white),
                          );
                        }
                      })),
            ],
          ),
        ),
      );
    });
  }
}
