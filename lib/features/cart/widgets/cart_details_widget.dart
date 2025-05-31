import 'package:fanshinelatest/common/models/config_model.dart';
import 'package:fanshinelatest/features/auth/providers/auth_provider.dart';
import 'package:fanshinelatest/features/cart/widgets/button_view_widget.dart';
import 'package:fanshinelatest/features/cart/widgets/cart_coupon_widget.dart';
import 'package:fanshinelatest/features/cart/widgets/select_delivery_type_widget.dart';
import 'package:fanshinelatest/features/coupon/providers/coupon_provider.dart';
import 'package:fanshinelatest/features/profile/providers/profile_provider.dart';
import 'package:fanshinelatest/features/splash/providers/splash_provider.dart';
import 'package:fanshinelatest/helper/price_converter_helper.dart';
import 'package:fanshinelatest/helper/responsive_helper.dart';
import 'package:fanshinelatest/localization/language_constrants.dart';
import 'package:fanshinelatest/utill/dimensions.dart';
import 'package:fanshinelatest/utill/styles.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../widgets/cart_item_widget.dart';

class CartDetailsWidget extends StatefulWidget {
  final double itemPrice;
  final double tax;
  final double discount;
  final double deliveryCharge;
  final double total;
  final TextEditingController couponController;
  final Function(double) onCustomDiscountChanged;

  const CartDetailsWidget({super.key,
    required this.itemPrice,
    required this.tax, required this.discount,
    required this.deliveryCharge,
    required this.total, required this.couponController,
    required this.onCustomDiscountChanged,

  });

  @override
  State<CartDetailsWidget> createState() => _CartDetailsWidgetState();
}

class _CartDetailsWidgetState extends State<CartDetailsWidget> {
  TextEditingController discountController = TextEditingController();
  double customDiscount = 0.0;
  double walletAmount = 0.0;
  double firstSubtotal =  0.0;
  double pointValue =  1;
  @override
  void initState() {
    super.initState();
    firstSubtotal = widget.total;
    final ProfileProvider profileProvider = Provider.of<ProfileProvider>(context, listen: false);
    pointValue = Provider.of<SplashProvider>(context, listen: false).configModel!.pointValue!;
    walletAmount = double.tryParse(profileProvider.userInfoModel?.balance ?? '0') ?? 0.0;
  }
  void updateDiscount(String value,newTotal) {
    setState(() {
      firstSubtotal = newTotal;
      double enteredDiscount = double.tryParse(value) ?? 0.0;
      if (enteredDiscount > walletAmount || enteredDiscount > firstSubtotal) {
        if(walletAmount > firstSubtotal){
          customDiscount = firstSubtotal;
          discountController.text = firstSubtotal.toString();
        }else{
          customDiscount = walletAmount;
          discountController.text = walletAmount.toString();
        }
      } else {
        customDiscount = enteredDiscount;
        
      }
      widget.onCustomDiscountChanged(customDiscount);
    });
  }
  @override
  Widget build(BuildContext context) {
   final bool isLoggedIn = Provider.of<AuthProvider>(context, listen: false).isLoggedIn();
   double subtotal = widget.total - (customDiscount * pointValue);
   return Selector <SplashProvider, ConfigModel?>(
     selector: (ctx, splashProvider)=> splashProvider.configModel,
     builder: (context, configModel, _){
       return Column( children: [

         configModel?.selfPickup == 1 ? Container(
           padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
           decoration: BoxDecoration(
             color: Theme.of(context).cardColor,
             borderRadius: BorderRadius.circular(10),
             boxShadow: [BoxShadow(color:Theme.of(context).shadowColor, blurRadius: 10)],
           ),
           child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
             Text(getTranslated('delivery_option', context), style: rubikMedium.copyWith(fontSize: Dimensions.fontSizeLarge)),
             SelectDeliveryTypeWidget(value: 'delivery', title: getTranslated('delivery', context)),
             SelectDeliveryTypeWidget(value: 'self_pickup', title: getTranslated('self_pickup', context)),
           ]),
         ) : const SizedBox(),

         SizedBox(height:  configModel?.selfPickup == 1 ? Dimensions.paddingSizeDefault : 0),

         Container(
           padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
           decoration: BoxDecoration(
             color: Theme.of(context).cardColor,
             borderRadius: BorderRadius.circular(10),
             boxShadow: [BoxShadow(color:Theme.of(context).shadowColor, blurRadius: 10)],
           ),
           child: Column(
             children: [
               if(isLoggedIn) CartCouponWidget(couponTextController: widget.couponController, totalAmount: widget.total),
               if (isLoggedIn) ...[
                  const SizedBox(height: 10),
                  // Row to display wallet and discount input field
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Wallet balance
                      Text(
                        '${getTranslated('wallet_balance', context)}: ${PriceConverterHelper.convertPrice(walletAmount)}',
                        style: const TextStyle(fontSize: Dimensions.fontSizeDefault),
                      ),
                      // Discount input field
                      SizedBox(
                        width: 120, // Set the width for the input field
                        child: TextField(
                          controller: discountController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: getTranslated('enter_discount', context),
                            border: const OutlineInputBorder(),
                          ),
                          onChanged: (value) => updateDiscount(value, widget.total),
                        ),
                      ),
                    ],
                  ),
                ],
               const SizedBox(height: Dimensions.paddingSizeDefault),

               // Total
               CartItemWidget(
                 title: getTranslated('items_price', context),
                 subTitle: PriceConverterHelper.convertPrice(widget.itemPrice),
               ),
               const SizedBox(height: 10),

               CartItemWidget(
                 title: getTranslated('tax', context),
                 subTitle: PriceConverterHelper.convertPrice(widget.tax),
               ),
               const SizedBox(height: 10),

               CartItemWidget(
                 title: getTranslated('discount', context),
                 subTitle: '- ${PriceConverterHelper.convertPrice(widget.discount + customDiscount)}',
               ),
               const SizedBox(height: 10),

               if(isLoggedIn) ...[
                 CartItemWidget(
                   title: getTranslated('coupon_discount', context),
                   subTitle: '- ${PriceConverterHelper.convertPrice(Provider.of<CouponProvider>(context).discount)}',
                 ),
                 const SizedBox(height: 10),
               ],
               const Divider(height: 20),
               CartItemWidget(
                 title: getTranslated('subtotal' , context),
                 subTitle: PriceConverterHelper.convertPrice(subtotal),
                 style: rubikMedium.copyWith(
                   fontSize: Dimensions.fontSizeExtraLarge,
                 ),
               ),

               SizedBox(height: ResponsiveHelper.isDesktop(context) ? 10 : 0),
               if(ResponsiveHelper.isDesktop(context)) ButtonViewWidget(
                 itemPrice: widget.itemPrice,total: widget.total - (customDiscount *pointValue),
                 deliveryCharge: widget.deliveryCharge, discount: widget.discount ,customDiscount: customDiscount,
               ),
             ],
           ),
         ),

         const SizedBox( height: Dimensions.paddingSizeDefault),
       ]);
     }
   );
  }
}
