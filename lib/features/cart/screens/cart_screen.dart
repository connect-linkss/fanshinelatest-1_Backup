import 'package:flutter/material.dart';
import 'package:fanshinelatest/common/enums/footer_type_enum.dart';
import 'package:fanshinelatest/common/widgets/custom_app_bar_widget.dart';
import 'package:fanshinelatest/common/widgets/custom_web_title_widget.dart';
import 'package:fanshinelatest/common/widgets/footer_web_widget.dart';
import 'package:fanshinelatest/common/widgets/no_data_screen.dart';
import 'package:fanshinelatest/features/cart/providers/cart_provider.dart';
import 'package:fanshinelatest/features/cart/widgets/button_view_widget.dart';
import 'package:fanshinelatest/features/cart/widgets/cart_details_widget.dart';
import 'package:fanshinelatest/features/cart/widgets/cart_product_list_widget.dart';
import 'package:fanshinelatest/features/checkout/providers/checkout_provider.dart';
import 'package:fanshinelatest/features/coupon/providers/coupon_provider.dart';
import 'package:fanshinelatest/features/splash/providers/splash_provider.dart';
import 'package:fanshinelatest/helper/responsive_helper.dart';
import 'package:fanshinelatest/localization/language_constrants.dart';
import 'package:fanshinelatest/utill/dimensions.dart';
import 'package:fanshinelatest/utill/images.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatefulWidget {
  final bool fromDetails;
  const CartScreen({super.key, this.fromDetails = false});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  double customDiscount = 0.0;

  void updateCustomDiscount(double newDiscount) {
    setState(() {
      customDiscount = newDiscount;
    });
  }
  @override
  Widget build(BuildContext context) {
    Provider.of<CouponProvider>(context, listen: false).removeCouponData(false);
    Provider.of<CheckoutProvider>(context, listen: false).setOrderType('delivery', notify: false);
    final TextEditingController couponController = TextEditingController();
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: CustomAppBarWidget(title: getTranslated('my_cart', context), isBackButtonExist: widget.fromDetails),
      body: Consumer<CartProvider>(
        builder: (context, cart, child) {
          double? deliveryCharge = 0;
          double itemPrice = 0;
          double discount = 0;
          double tax = 0;
          for (var cartModel in cart.cartList) {
            itemPrice = itemPrice + (cartModel!.price! * cartModel.quantity!);
            discount = discount + (cartModel.discountAmount! * cartModel.quantity!);
            tax = tax + (cartModel.taxAmount! * cartModel.quantity!);
          }
          double subTotal = itemPrice + tax;
          double total = subTotal - discount - Provider.of<CouponProvider>(context).discount! + deliveryCharge!;

          return cart.cartList.isNotEmpty ? Column(children: [
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    Center(
                      child: Container(
                        padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                        constraints: BoxConstraints(minHeight: !ResponsiveHelper.isDesktop(context) && height < 600 ? height : height - 400),
                        width: Dimensions.webScreenWidth,
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              CustomWebTitleWidget(title: getTranslated('cart', context)),

                              if(!ResponsiveHelper.isDesktop(context)) const CartProductListWidget(),
                              // Product

                              if(!ResponsiveHelper.isDesktop(context)) CartDetailsWidget(
                                itemPrice: itemPrice,
                                tax: tax,
                                discount: discount,
                                deliveryCharge: deliveryCharge,
                                total: total, couponController: couponController,
                                onCustomDiscountChanged: updateCustomDiscount,
                              ),

                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if(ResponsiveHelper.isDesktop(context)) const Expanded(flex: 6, child: CartProductListWidget()),
                                  const SizedBox(width: Dimensions.paddingSizeLarge),

                                  if(ResponsiveHelper.isDesktop(context)) Expanded(flex: 4, child: CartDetailsWidget(
                                    itemPrice: itemPrice,
                                    tax: tax,
                                    discount: discount,
                                    deliveryCharge: deliveryCharge,
                                    total: total, couponController: couponController,
                                    onCustomDiscountChanged: updateCustomDiscount,
                                  )),
                                ],
                              ),
                              // Order type


                            ]),
                      ),
                    ),

                    const FooterWebWidget(footerType: FooterType.nonSliver),

                  ],
                ),
              ),
            ),

            if(!ResponsiveHelper.isDesktop(context)) ButtonViewWidget(
              itemPrice: itemPrice,total: total - customDiscount,
              deliveryCharge: deliveryCharge, discount: discount,customDiscount:customDiscount
            ),

          ]) : NoDataScreen(
            image: Images.wishListNoData ,
            title: getTranslated('empty_cart', context),
            subTitle: getTranslated('look_like_have_not_added', context),
            showFooter: true,
          );
        },
      ),
    );
  }
}




