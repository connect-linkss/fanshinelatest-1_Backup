import 'package:fanshinelatest/common/widgets/custom_directionality_widget.dart';
import 'package:fanshinelatest/features/checkout/providers/checkout_provider.dart';
import 'package:flutter/material.dart';
import 'package:fanshinelatest/helper/price_converter_helper.dart';
import 'package:fanshinelatest/localization/language_constrants.dart';
import 'package:fanshinelatest/features/splash/providers/splash_provider.dart';
import 'package:fanshinelatest/utill/dimensions.dart';
import 'package:fanshinelatest/utill/styles.dart';
import 'package:provider/provider.dart';

class SelectDeliveryTypeWidget extends StatelessWidget {
  final String value;
  final String? title;
  const SelectDeliveryTypeWidget({Key? key, required this.value, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<CheckoutProvider>(
      builder: (context, checkoutProvider, child) {
        return InkWell(
          onTap: () => checkoutProvider.setOrderType(value),
          child: Row(
            children: [
              Radio(
                value: value,
                groupValue: checkoutProvider.orderType,
                activeColor: Theme.of(context).primaryColor,
                onChanged: (String? value) => checkoutProvider.setOrderType(value),
              ),
              const SizedBox(width: Dimensions.paddingSizeSmall),

              Text(title!, style: rubikRegular),
              const SizedBox(width: 5),

            ],
          ),
        );
      },
    );
  }
}
