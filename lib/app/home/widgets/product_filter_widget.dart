import 'package:bandar_motor/app/home/viewmodel/product_filter_vm.dart';
import 'package:bandar_motor/app/product/product_filter_model.dart';
import 'package:bandar_motor/shared/styles/font_style.dart';
import 'package:bandar_motor/shared/styles/size_style.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:bandar_motor/shared/widgets/custom_button.dart';
import 'package:bandar_motor/shared/widgets/custom_dropdown.dart';
import 'package:bandar_motor/shared/widgets/custom_textfield.dart';
import 'package:bandar_motor/shared/widgets/title_with_widget.dart';
import 'package:currency_text_input_formatter/currency_text_input_formatter.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class ProductFilterWidget extends StatelessWidget {
  final ProductFilterModel currentFilter;
  const ProductFilterWidget({super.key, required this.currentFilter});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<ProductFilterVM>.reactive(viewModelBuilder: () {
      return ProductFilterVM();
    }, onViewModelReady: (model) {
      model.onInitFilter(currentFilter);
    }, builder: (context, model, child) {
      return SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(margin24),
              child: Text(
                'Filter',
                style: mainBodyFont(context, type: FontBodyType.body1)
                    .copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            Expanded(
                child: ListView(
              padding: EdgeInsets.symmetric(horizontal: margin24),
              children: [
                TitleWithWidget(
                    title: 'Urutkan Berdasarkan',
                    child: Wrap(
                      runSpacing: margin8,
                      spacing: margin8,
                      children: List.generate(model.sortData.length, (index) {
                        return GestureDetector(
                          onTap: () {
                            model.onChangeDataIndexSort(index);
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                vertical: margin8, horizontal: margin16),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: index == model.selectedIndexSort
                                    ? Theme.of(context).primaryColor
                                    : Colors.transparent,
                                border: Border.all(
                                    color: Theme.of(context).primaryColor)),
                            child: Text(model.sortData[index],
                                style: mainBody4.copyWith(
                                    fontWeight: index == model.selectedIndexSort
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                    color: index == model.selectedIndexSort
                                        ? Colors.white
                                        : Theme.of(context).primaryColor)),
                          ),
                        );
                      }),
                    )),
                SizedBox(
                  height: margin24,
                ),
                TitleWithWidget(
                  title: 'Kategori',
                  crossTitleWidget: GestureDetector(
                    onTap: () {
                      model.onChangeCategory(context);
                    },
                    child: Text(
                      'Selengkapnya',
                      style: mainBody5.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor),
                    ),
                  ),
                  child: model.selectedCategory.isEmpty
                      ? Text(
                          'Semua Kategori',
                          style: mainBodyFont(
                            context,
                          ),
                        )
                      : Wrap(
                          runSpacing: margin4,
                          spacing: margin4,
                          children: List.generate(model.selectedCategory.length,
                              (index) {
                            return Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: 6, horizontal: margin24 / 2),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Theme.of(context).primaryColor,
                                  border: Border.all(
                                      color: Theme.of(context).primaryColor)),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(model.selectedCategory[index],
                                      style: mainBody5.copyWith(
                                          fontWeight: FontWeight.normal,
                                          color: Colors.white)),
                                  const SizedBox(
                                    width: 6,
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      model.onremoveDataCategory(index);
                                    },
                                    child: Container(
                                      width: 16,
                                      height: 16,
                                      decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.white),
                                      child: Icon(
                                        Icons.close,
                                        color: Theme.of(context).primaryColor,
                                        size: 12,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            );
                          }),
                        ),
                ),
                SizedBox(
                  height: margin24,
                ),
                TitleWithWidget(
                  title: 'Merk',
                  crossTitleWidget: GestureDetector(
                    onTap: () {
                      model.onChangeMerk(context);
                    },
                    child: Text(
                      'Selengkapnya',
                      style: mainBody5.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor),
                    ),
                  ),
                  child: model.selectedMerk.isEmpty
                      ? Text(
                          'Semua Merk',
                          style: mainBodyFont(
                            context,
                          ),
                        )
                      : Wrap(
                          runSpacing: margin4,
                          spacing: margin4,
                          children:
                              List.generate(model.selectedMerk.length, (index) {
                            return Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: 6, horizontal: margin24 / 2),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Theme.of(context).primaryColor,
                                  border: Border.all(
                                      color: Theme.of(context).primaryColor)),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(model.selectedMerk[index],
                                      style: mainBody5.copyWith(
                                          fontWeight: FontWeight.normal,
                                          color: Colors.white)),
                                  const SizedBox(
                                    width: 6,
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      model.onremoveDataMerk(index);
                                    },
                                    child: Container(
                                      width: 16,
                                      height: 16,
                                      decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.white),
                                      child: Icon(
                                        Icons.close,
                                        color: Theme.of(context).primaryColor,
                                        size: 12,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            );
                          }),
                        ),
                ),
                SizedBox(
                  height: margin24,
                ),
                TitleWithWidget(
                  title: 'Tahun',
                  child: Row(
                    children: [
                      Flexible(
                        flex: 1,
                        child: CustomDropdown(
                          data: model.selectedYearStart?.toString(),
                          hintText: 'Tahun Awal',
                          onTap: () {
                            model.onChangeYear(context, isStart: true);
                          },
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: margin8),
                        width: 12,
                        height: 1,
                        color: isDarkTheme(context)
                            ? Colors.white54
                            : Colors.black54,
                      ),
                      Flexible(
                        flex: 1,
                        child: CustomDropdown(
                          data: model.selectedYearEnd?.toString(),
                          hintText: 'Tahun Akhir',
                          onTap: () {
                            model.onChangeYear(context, isStart: false);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: margin24,
                ),
                TitleWithWidget(
                    title: 'Kondisi',
                    child: Wrap(
                      runSpacing: margin4,
                      spacing: margin4,
                      children:
                          List.generate(model.conditionData.length, (index) {
                        return GestureDetector(
                          onTap: () {
                            model.onChangeCondition(index);
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                vertical: margin8, horizontal: margin16),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: index == model.selectedCondition
                                    ? Theme.of(context).primaryColor
                                    : Colors.transparent,
                                border: Border.all(
                                    color: Theme.of(context).primaryColor)),
                            child: Text(model.conditionData[index],
                                style: mainBody4.copyWith(
                                    fontWeight: index == model.selectedCondition
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                    color: index == model.selectedCondition
                                        ? Colors.white
                                        : Theme.of(context).primaryColor)),
                          ),
                        );
                      }),
                    )),
                SizedBox(
                  height: margin24,
                ),
                TitleWithWidget(
                  title: 'Odometer',
                  validation: model.odometerValidation,
                  child: Row(
                    children: [
                      Flexible(
                        flex: 1,
                        child: CustomTextfield(
                          controller: model.startOdometerController,
                          hintText: 'Awal',
                          onChanged: (value) {
                            model.onChangeOdometer(context, value, true);
                          },
                          inputFormatters: [
                            CurrencyTextInputFormatter.currency(
                                locale: 'id', decimalDigits: 0, symbol: '')
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: margin8),
                        width: 12,
                        height: 1,
                        color: isDarkTheme(context)
                            ? Colors.white54
                            : Colors.black54,
                      ),
                      Flexible(
                        flex: 1,
                        child: CustomTextfield(
                          controller: model.endOdometerController,
                          hintText: 'Akhir',
                          onChanged: (value) {
                            model.onChangeOdometer(context, value, false);
                          },
                          inputFormatters: [
                            CurrencyTextInputFormatter.currency(
                                locale: 'id', decimalDigits: 0, symbol: '')
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: margin24,
                ),
                TitleWithWidget(
                  title: 'Harga (Rp)',
                  validation: model.priceValidation,
                  child: Row(
                    children: [
                      Flexible(
                        flex: 1,
                        child: CustomTextfield(
                          controller: model.startPriceController,
                          onChanged: (value) {
                            model.onChangePrice(context, value, true);
                          },
                          hintText: 'Awal',
                          inputFormatters: [
                            CurrencyTextInputFormatter.currency(
                                locale: 'id', decimalDigits: 0, symbol: '')
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: margin8),
                        width: 12,
                        height: 1,
                        color: isDarkTheme(context)
                            ? Colors.white54
                            : Colors.black54,
                      ),
                      Flexible(
                        flex: 1,
                        child: CustomTextfield(
                          controller: model.endPriceController,
                          onChanged: (value) {
                            model.onChangePrice(context, value, false);
                          },
                          inputFormatters: [
                            CurrencyTextInputFormatter.currency(
                                locale: 'id', decimalDigits: 0, symbol: '')
                          ],
                          hintText: 'Akhir',
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: margin40,
                )
              ],
            )),
            Container(
              padding: EdgeInsets.symmetric(
                  horizontal: margin24, vertical: margin16),
              decoration: BoxDecoration(
                  border: Border(
                      top: BorderSide(
                          color: isDarkTheme(context)
                              ? Colors.white12
                              : Colors.black12))),
              child: IntrinsicHeight(
                child: Row(
                  children: [
                    AspectRatio(
                      aspectRatio: 1,
                      child: GestureDetector(
                        onTap: () {
                          model.onReset();
                        },
                        child: Container(
                          width: double.infinity,
                          height: double.infinity,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.orange),
                          child: const Icon(
                            Icons.refresh,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: margin16,
                    ),
                    Expanded(
                      child: CustomButton(
                        onTap: () {
                          model.onSave(context);
                        },
                        title: 'Simpan',
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      );
    });
  }
}
