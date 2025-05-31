import 'package:fanshinelatest/helper/responsive_helper.dart';
import 'package:fanshinelatest/localization/language_constrants.dart';
import 'package:fanshinelatest/provider/localization_provider.dart';
import 'package:fanshinelatest/features/product/providers/product_provider.dart';
import 'package:fanshinelatest/common/enums/search_short_by_enum.dart';
import 'package:fanshinelatest/utill/dimensions.dart';
import 'package:fanshinelatest/utill/routes.dart';
import 'package:fanshinelatest/common/widgets/custom_slider_list_widget.dart';
import 'package:fanshinelatest/common/widgets/product_card_widget.dart';
import 'package:fanshinelatest/common/widgets/product_shimmer_widget.dart';
import 'package:fanshinelatest/common/widgets/title_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class NewArrivalWidget extends StatefulWidget {
  const NewArrivalWidget({Key? key}) : super(key: key);

  @override
  State<NewArrivalWidget> createState() => _NewArrivalWidgetState();
}

class _NewArrivalWidgetState extends State<NewArrivalWidget> {

  final ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    final bool isLtr = Provider.of<LocalizationProvider>(context, listen: false).isLtr;
    return Consumer<ProductProvider>(builder: (context, productProvider, child) {

      return productProvider.newArrivalProductsModel?.products != null && productProvider.newArrivalProductsModel!.products!.isNotEmpty ? 
      CustomSliderListWidget(
      controller: scrollController,
      verticalPosition: 125,
      horizontalPosition: 0,
      isShowForwardButton: productProvider.newArrivalProductsModel!.products!.length > 3,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Dimensions.paddingSizeDefault),
          color: Theme.of(context).focusColor.withOpacity(0.15),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 0, vertical: Dimensions.paddingSizeSmall),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
              child: TitleWidget(
                title: getTranslated('new_arrival', context),
                onTap: () {
                  RouteHelper.getSearchResultRoute(context, shortBy: SearchShortBy.newArrivals, action: RouteAction.push);
                },
              ),
            ),
            const SizedBox(height: Dimensions.paddingSizeDefault),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              height: 170,
              child: ListView.builder(
                controller: scrollController,
                physics: const ClampingScrollPhysics(),
                itemCount: productProvider.newArrivalProductsModel!.products?.length,
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeDefault),
                itemBuilder: (ctx, index) => productProvider.newArrivalProductsModel!.products![index].status! ? Container(
                  margin: const EdgeInsets.only(right: Dimensions.paddingSizeSmall),
                  width: ResponsiveHelper.isDesktop(context) ? 360 : MediaQuery.of(context).size.width * 0.85,
                  height: 170,
                  child: ProductCardWidget(
                    product: productProvider.newArrivalProductsModel!.products![index],
                    direction: Axis.horizontal,
                  ),
                ) : const SizedBox(),
              )),
            const SizedBox(height: Dimensions.paddingSizeSmall),
          ]),
        ),
      ),
     ) : const SizedBox();
    });
  }
}
