import 'dart:developer';

import 'package:bandar_motor/app/product/cubits/product_state.dart';
import 'package:bandar_motor/app/product/product_filter_model.dart';
import 'package:bandar_motor/app/product/product_service.dart';
import 'package:bandar_motor/shared/api/api_helper.dart';
import 'package:bandar_motor/shared/models/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit() : super(ProductInitial());

  onLoadProductSubcategory(BuildContext context,
      {Function(List<ProductSubCategory>)? onDataReady}) {
    emit(ProductLoading());
    ProductService.fetchSubCategory(
      context,
    ).then((value) {
      log(value.status.toString());
      if (value.status == RequestStatus.successRequest) {
        if (onDataReady != null) {
          onDataReady(value.data);
        }
        emit(ProductSubCategoryLoaded(value.data));
      } else {
        emit(ProductFailed());
      }
    });
  }

  onLoadDetailProduct(BuildContext context,
      {required String id, Function(ProductModel)? onDataReady}) {
    emit(ProductLoading());
    ProductService.fetchProductDetail(context, id: id).then((value) {
      log(value.status.toString());
      if (value.status == RequestStatus.successRequest) {
        if (onDataReady != null) {
          onDataReady(value.data);
        }
        emit(ProductDetailLoaded(value.data));
      } else {
        emit(ProductFailed());
      }
    });
  }

  onLoadProduct(BuildContext context,
      {ProductPaginationModel? currentData,
      required ProductFilterModel filter,
      Function(bool)? onLoadingCallback}) {
    if (currentData == null) {
      emit(ProductLoading());
      ProductService.fetchProduct(context, filter: filter, page: '1')
          .then((value) {
        log(value.status.toString());
        if (value.status == RequestStatus.successRequest) {
          emit(ProductListLoaded(value.data));
        } else {
          emit(ProductFailed());
        }
      });
    } else {
      if (currentData.page < currentData.lastPage) {
        if (onLoadingCallback != null) {
          onLoadingCallback(true);
        }
        ProductService.fetchProduct(context,
                filter: filter, page: (currentData.page + 1).toString())
            .then((value) {
          if (onLoadingCallback != null) {
            onLoadingCallback(false);
          }

          if (value.status == RequestStatus.successRequest) {
            ProductPaginationModel dataFinal = value.data;
            List<ProductModel> dataProduct = currentData.data;
            dataProduct.addAll(value.data);
            dataFinal.data = dataProduct;

            emit(ProductLoading());
            emit(ProductListLoaded(dataFinal));
          }
        });
      }
    }
  }

  onLoadMyProduct(BuildContext context,
      {ProductPaginationModel? currentData,
      Function(bool)? onLoadingCallback}) {
    if (currentData == null) {
      emit(ProductLoading());
      ProductService.fetchMyProduct(context, page: '1').then((value) {
        log(value.status.toString());
        if (value.status == RequestStatus.successRequest) {
          emit(ProductListLoaded(value.data));
        } else {
          emit(ProductFailed());
        }
      });
    } else {
      if (currentData.page < currentData.lastPage) {
        if (onLoadingCallback != null) {
          onLoadingCallback(true);
        }
        ProductService.fetchMyProduct(context,
                page: (currentData.page + 1).toString())
            .then((value) {
          if (onLoadingCallback != null) {
            onLoadingCallback(false);
          }

          if (value.status == RequestStatus.successRequest) {
            ProductPaginationModel dataFinal = value.data;
            List<ProductModel> dataProduct = currentData.data;
            dataProduct.addAll(value.data);
            dataFinal.data = dataProduct;

            emit(ProductLoading());
            emit(ProductListLoaded(dataFinal));
          }
        });
      }
    }
  }
}
