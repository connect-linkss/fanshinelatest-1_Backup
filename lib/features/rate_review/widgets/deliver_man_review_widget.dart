import 'package:fanshinelatest/common/enums/footer_type_enum.dart';
import 'package:fanshinelatest/common/models/order_model.dart';
import 'package:fanshinelatest/common/models/review_body_model.dart';
import 'package:fanshinelatest/common/widgets/custom_button_widget.dart';
import 'package:fanshinelatest/common/widgets/custom_text_field_widget.dart';
import 'package:fanshinelatest/common/widgets/footer_web_widget.dart';
import 'package:fanshinelatest/features/rate_review/providers/rate_review_provider.dart';
import 'package:fanshinelatest/features/order/widgets/delivery_man_widget.dart';
import 'package:fanshinelatest/helper/custom_snackbar_helper.dart';
import 'package:fanshinelatest/helper/responsive_helper.dart';
import 'package:fanshinelatest/localization/language_constrants.dart';
import 'package:fanshinelatest/utill/color_resources.dart';
import 'package:fanshinelatest/utill/dimensions.dart';
import 'package:fanshinelatest/utill/styles.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DeliveryManReviewWidget extends StatefulWidget {
  final DeliveryMan? deliveryMan;
  final String orderID;
  const DeliveryManReviewWidget({Key? key, required this.deliveryMan, required this.orderID}) : super(key: key);

  @override
  State<DeliveryManReviewWidget> createState() => _DeliveryManReviewWidgetState();
}

class _DeliveryManReviewWidgetState extends State<DeliveryManReviewWidget> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return SingleChildScrollView(
      child: Column(
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(minHeight: !ResponsiveHelper.isDesktop(context) && height < 600 ? height : height - 400),
            child: Consumer<RateReviewProvider>(
              builder: (context, rateReviewProvider, child) {
                if (widget.deliveryMan == null || widget.deliveryMan?.id == null) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
                      child: Text(
                        getTranslated('no_delivery_man_assigned', context),
                        style: rubikMedium.copyWith(fontSize: Dimensions.fontSizeLarge),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                }

                return Column(
                  children: [
                    const SizedBox(height: Dimensions.paddingSizeLarge),
                    SizedBox(
                      width: Dimensions.webScreenWidth,
                      child: DeliveryManWidget(deliveryMan: widget.deliveryMan),
                    ),
                    const SizedBox(height: Dimensions.paddingSizeLarge),

                    Container(
                      width: Dimensions.webScreenWidth,
                      padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [BoxShadow(
                          color: Theme.of(context).shadowColor,
                          blurRadius: 5, spreadRadius: 1,
                        )],
                      ),
                      child: Column(children: [
                        Text(
                          getTranslated('rate_his_service', context),
                          style: rubikMedium.copyWith(color: ColorResources.getGreyBunkerColor(context)), 
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: Dimensions.paddingSizeSmall),
                        SizedBox(
                          height: 30,
                          child: ListView.builder(
                            itemCount: 5,
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, i) {
                              return InkWell(
                                child: Icon(
                                  rateReviewProvider.deliveryManRating < (i + 1) ? Icons.star_border : Icons.star,
                                  size: 25,
                                  color: rateReviewProvider.deliveryManRating < (i + 1)
                                      ? ColorResources.getGreyColor(context)
                                      : Theme.of(context).primaryColor,
                                ),
                                onTap: () {
                                  rateReviewProvider.setDeliveryManRating(i + 1);
                                },
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: Dimensions.paddingSizeLarge),

                        Text(
                          getTranslated('share_your_opinion', context),
                          style: rubikMedium.copyWith(color: ColorResources.getGreyBunkerColor(context)), 
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: Dimensions.paddingSizeLarge),
                        CustomTextFieldWidget(
                          maxLines: 5,
                          capitalization: TextCapitalization.sentences,
                          controller: _controller,
                          hintText: getTranslated('write_your_review_here', context),
                          fillColor: ColorResources.getSearchBg(context),
                        ),
                        const SizedBox(height: 40),

                        // Submit button
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
                          child: Column(
                            children: [
                              !rateReviewProvider.isLoading ? CustomButtonWidget(
                                btnTxt: getTranslated('submit', context),
                                onTap: () {
                                  if (rateReviewProvider.deliveryManRating == 0) {
                                    showCustomSnackBar('Give a rating', context);
                                  } else if (_controller.text.isEmpty) {
                                    showCustomSnackBar('Write a review', context);
                                  } else if (widget.deliveryMan?.id == null) {
                                    showCustomSnackBar('Invalid delivery man information', context);
                                  } else {
                                    FocusScopeNode currentFocus = FocusScope.of(context);
                                    if (!currentFocus.hasPrimaryFocus) {
                                      currentFocus.unfocus();
                                    }
                                    ReviewBodyModel reviewBody = ReviewBodyModel(
                                      deliveryManId: widget.deliveryMan!.id.toString(),
                                      rating: rateReviewProvider.deliveryManRating.toString(),
                                      comment: _controller.text,
                                      orderId: widget.orderID,
                                    );
                                    rateReviewProvider.submitDeliveryManReview(reviewBody).then((value) {
                                      if (value.isSuccess) {
                                        showCustomSnackBar(value.message, context, isError: false);
                                        _controller.text = '';
                                        rateReviewProvider.setDeliveryManRating(0);
                                      } else {
                                        showCustomSnackBar(value.message, context);
                                      }
                                    });
                                  }
                                },
                              ) : Center(child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).primaryColor))),
                            ],
                          ),
                        ),
                      ]),
                    ),
                  ],
                );
              },
            ),
          ),
          const FooterWebWidget(footerType: FooterType.nonSliver),
        ],
      ),
    );
  }
}
