import 'package:bandar_motor/app/home/widgets/product_category_multi_picker.dart';
import 'package:bandar_motor/app/home/widgets/product_merk_multi_picker.dart';
import 'package:bandar_motor/app/product/product_filter_model.dart';
import 'package:bandar_motor/shared/functions/currency_formater.dart';
import 'package:bandar_motor/shared/widgets/year_picker.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class ProductFilterVM extends BaseViewModel {
  TextEditingController startOdometerController = TextEditingController();
  TextEditingController endOdometerController = TextEditingController();
  TextEditingController startPriceController = TextEditingController();
  TextEditingController endPriceController = TextEditingController();

  List<String> sortData = ['Terbaru', 'Harga Tertinggi', 'Harga Terendah'];
  List<String> conditionData = ['Semua', 'Baru', 'Bekas'];

  List<String> selectedCategory = [];
  List<String> selectedMerk = [];

  int selectedIndexSort = 0;
  int selectedCondition = 0;

  int? selectedYearStart;
  int? selectedYearEnd;

  String? odometerValidation;
  String? priceValidation;

  onInitFilter(ProductFilterModel data) {
    if (data.priceOrderBy != null) {
      if (data.priceOrderBy == 'asc') {
        onChangeDataIndexSort(1);
      } else {
        onChangeDataIndexSort(2);
      }
    }

    if (data.subCategory != null) {
      selectedCategory =
          List.generate(data.subCategory!.split(',').length, (index) {
        return data.subCategory!.split(',')[index];
      });
    }

    if (data.merk != null) {
      selectedMerk = List.generate(data.merk!.split(',').length, (index) {
        return data.merk!.split(',')[index];
      });
    }

    if (data.condition != null) {
      if (data.condition == 'baru') {
        onChangeCondition(1);
      } else {
        onChangeCondition(2);
      }
    }

    if (data.minYear != null) {
      selectedYearStart = int.parse(data.minYear!);
    }

    if (data.maxYear != null) {
      selectedYearEnd = int.parse(data.maxYear!);
    }

    if (data.minOdometer != null) {
      startOdometerController.text =
          moneyChanger(double.parse(data.minOdometer!), customLabel: '');
    }

    if (data.maxOdometer != null) {
      endOdometerController.text =
          moneyChanger(double.parse(data.maxOdometer!), customLabel: '');
    }

    if (data.minPrice != null) {
      startPriceController.text =
          moneyChanger(double.parse(data.minPrice!), customLabel: '');
    }

    if (data.maxPrice != null) {
      endPriceController.text =
          moneyChanger(double.parse(data.maxPrice!), customLabel: '');
    }

    notifyListeners();
  }

  onChangeDataIndexSort(int value) {
    selectedIndexSort = value;
    notifyListeners();
  }

  onChangeCondition(int value) {
    selectedCondition = value;
    notifyListeners();
  }

  onReset() {
    selectedIndexSort = 0;
    selectedCategory = [];
    selectedMerk = [];
    selectedYearStart = null;
    selectedYearEnd = null;
    selectedCondition = 0;

    startOdometerController.text = '';
    endOdometerController.text = '';
    startPriceController.text = '';
    endPriceController.text = '';
    notifyListeners();
  }

  onChangeOdometer(BuildContext context, String value, bool isStart) {
    if (isStart) {
      if (endOdometerController.text.isNotEmpty) {
        if (int.parse(value.replaceAll('.', '')) >
            int.parse(endOdometerController.text.replaceAll('.', ''))) {
          odometerValidation =
              'Odometer awal harus lebih kecil dari odometer akhir';
        }
      } else {
        odometerValidation = null;
      }
    } else {
      if (startOdometerController.text.isNotEmpty) {
        if (int.parse(value.replaceAll('.', '')) <
            int.parse(startOdometerController.text.replaceAll('.', ''))) {
          odometerValidation =
              'Odometer akhir harus lebih besar dari odometer awal';
        }
      } else {
        odometerValidation = null;
      }
    }

    notifyListeners();
  }

  onChangePrice(BuildContext context, String value, bool isStart) {
    if (isStart) {
      if (endPriceController.text.isNotEmpty) {
        if (int.parse(value.replaceAll('.', '')) >
            int.parse(endPriceController.text.replaceAll('.', ''))) {
          priceValidation = 'Harga awal harus lebih kecil dari Harga akhir';
        }
      } else {
        priceValidation = null;
      }
    } else {
      if (startPriceController.text.isNotEmpty) {
        if (int.parse(value.replaceAll('.', '')) <
            int.parse(startPriceController.text.replaceAll('.', ''))) {
          priceValidation = 'Harga akhir harus lebih besar dari Harga awal';
        }
      } else {
        priceValidation = null;
      }
    }

    notifyListeners();
  }

  onChangeCategory(BuildContext context) async {
    List<String>? data = await showModalBottomSheet(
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
          return ProductCategoryMultiPicker(
            currenData: selectedCategory,
          );
        });

    if (data != null) {
      selectedCategory = data;
      notifyListeners();
    }
  }

  onChangeMerk(BuildContext context) async {
    List<String>? data = await showModalBottomSheet(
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
          return ProductMerkMultiPicker(
            currenData: selectedMerk,
          );
        });

    if (data != null) {
      selectedMerk = data;
      notifyListeners();
    }
  }

  onremoveDataCategory(int index) {
    selectedCategory.removeAt(index);
    notifyListeners();
  }

  onremoveDataMerk(int index) {
    selectedMerk.removeAt(index);
    notifyListeners();
  }

  onChangeYear(BuildContext context, {bool isStart = false}) async {
    int? result = await showYearPicker(context,
        title: 'Tahun Produk',
        maxYear: selectedYearEnd,
        minYear: selectedYearStart);

    if (result != null) {
      if (isStart) {
        selectedYearStart = result;
      } else {
        selectedYearEnd = result;
      }

      notifyListeners();
    }
  }

  String? generateCategoryToString() {
    if (selectedCategory.isEmpty) {
      return null;
    } else {
      String finalResult = '';
      for (var i = 0; i < selectedCategory.length; i++) {
        finalResult = '$finalResult${selectedCategory[i]}';
        if (selectedCategory.length - 1 != i) {
          finalResult = '$finalResult,';
        }
      }

      return finalResult;
    }
  }

  String? generateMerkToString() {
    if (selectedMerk.isEmpty) {
      return null;
    } else {
      String finalResult = '';
      for (var i = 0; i < selectedMerk.length; i++) {
        finalResult = '$finalResult${selectedMerk[i]}';
        if (selectedMerk.length - 1 != i) {
          finalResult = '$finalResult,';
        }
      }

      return finalResult;
    }
  }

  onSave(BuildContext context) {
    Navigator.pop(
        context,
        ProductFilterModel(
            subCategory: generateCategoryToString(),
            merk: generateMerkToString(),
            minYear: selectedYearStart?.toString(),
            maxYear: selectedYearEnd?.toString(),
            minOdometer: startOdometerController.text.isEmpty
                ? null
                : startOdometerController.text.replaceAll('.', ''),
            maxOdometer: endOdometerController.text.isEmpty
                ? null
                : endOdometerController.text.replaceAll('.', ''),
            minPrice: startPriceController.text.isEmpty
                ? null
                : startPriceController.text.replaceAll('.', ''),
            maxPrice: endPriceController.text.isEmpty
                ? null
                : endPriceController.text.replaceAll('.', ''),
            condition: selectedCondition == 0
                ? null
                : selectedCondition == 1
                    ? 'baru'
                    : 'bekas',
            priceOrderBy: selectedIndexSort == 0
                ? null
                : selectedIndexSort == 1
                    ? 'desc'
                    : 'asc'));
  }
}
