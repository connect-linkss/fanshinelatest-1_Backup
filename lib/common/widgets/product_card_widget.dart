import 'package:fanshinelatest/common/models/cart_model.dart';
import 'package:fanshinelatest/common/models/product_model.dart';
import 'package:fanshinelatest/common/models/userinfo_model.dart';
import 'package:fanshinelatest/features/profile/providers/profile_provider.dart';
import 'package:fanshinelatest/helper/cart_helper.dart';
import 'package:fanshinelatest/helper/price_converter_helper.dart';
import 'package:fanshinelatest/helper/responsive_helper.dart';
import 'package:fanshinelatest/localization/language_constrants.dart';
import 'package:fanshinelatest/features/auth/providers/auth_provider.dart';
import 'package:fanshinelatest/features/cart/providers/cart_provider.dart';
import 'package:fanshinelatest/features/splash/providers/splash_provider.dart';
import 'package:fanshinelatest/features/wishlist/providers/wishlist_provider.dart';
import 'package:fanshinelatest/utill/color_resources.dart';
import 'package:fanshinelatest/utill/dimensions.dart'; 
import 'package:fanshinelatest/utill/routes.dart';
import 'package:fanshinelatest/utill/styles.dart';
import 'package:fanshinelatest/common/widgets/custom_alert_dialog_widget.dart';
import 'package:fanshinelatest/common/widgets/custom_directionality_widget.dart';
import 'package:fanshinelatest/common/widgets/custom_image_widget.dart';
import 'package:fanshinelatest/helper/custom_snackbar_helper.dart';
import 'package:fanshinelatest/common/widgets/on_hover.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class ProductCardWidget extends StatelessWidget {
  final Product product;
  final Axis direction;
  const ProductCardWidget({Key? key, required this.product, this.direction = Axis.vertical}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(builder: (context, cartProvider, _) {
      final ProfileProvider profileProvider = Provider.of<ProfileProvider>(context, listen: false);
      final AuthProvider authProvider = Provider.of<AuthProvider>(context, listen: false);

      UserInfoModel? userInfoModel = profileProvider.userInfoModel;

      PriceRange priceRange = PriceConverterHelper.getPriceRange(product);
      double? discountedPrice = PriceConverterHelper.convertWithDiscount(
          !authProvider.isLoggedIn() || userInfoModel == null
              ? product.price
              : userInfoModel.type == "normal"
                  ? product.price
                  : userInfoModel.type == "t_normal"
                      ? product.wholesalePrice
                      : product.bulkWholesalePrice,
          product.discount,
          product.discountType);

      CartModel? cartModel = CartHelper.getCartModel(product);
      int? cartIndex = cartProvider.getCartProductIndex(cartModel);
      bool isExistInCart = cartIndex != null;

      return OnHover(
          isItem: true,
          child: InkWell(
            hoverColor: Colors.transparent,
            onTap: () => RouteHelper.getProductDetailsRoute(context, product.id),
            child: Container(
              decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(Dimensions.paddingSizeDefault),
                  border: Border.all(color: Theme.of(context).primaryColor.withOpacity(0.05), width: 1),
                  boxShadow: [
                    BoxShadow(
                      color: Theme.of(context).focusColor.withOpacity(0.05),
                      blurRadius: 30,
                      offset: const Offset(2, 10),
                    )
                  ]),
              padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
              child: direction == Axis.vertical
                  ? Column(mainAxisSize: MainAxisSize.min, children: [
                      ProductImageView(
                        product: product,
                        isExistInCart: isExistInCart,
                        cartModel: cartModel,
                        cartIndex: cartIndex,
                        direction: direction,
                      ),
                      const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                      _ProductDescriptionView(
                        product: product,
                        discountedPrice: discountedPrice,
                        priceRange: priceRange,
                        direction: direction,
                      ),
                    ])
                  : Row(mainAxisAlignment: MainAxisAlignment.start, crossAxisAlignment: CrossAxisAlignment.start, children: [
                      ProductImageView(
                        product: product,
                        isExistInCart: isExistInCart,
                        cartModel: cartModel,
                        cartIndex: cartIndex,
                        direction: direction,
                      ),
                      const SizedBox(width: Dimensions.paddingSizeSmall),
                      Flexible(
                        child: _ProductDescriptionView(
                          product: product,
                          discountedPrice: discountedPrice,
                          priceRange: priceRange,
                          direction: direction,
                        ),
                      ),
                    ]),
            ),
          ));
    });
  }
}

class _ProductDescriptionView extends StatelessWidget {
  const _ProductDescriptionView({
    Key? key,
    required this.product,
    required this.discountedPrice,
    required this.priceRange,
    required this.direction,
  }) : super(key: key);

  final Product product;
  final double? discountedPrice;
  final PriceRange priceRange;
  final Axis direction;

  @override
  Widget build(BuildContext context) {
    final isVertical = direction == Axis.vertical;

    return Column(crossAxisAlignment: isVertical ? CrossAxisAlignment.center : CrossAxisAlignment.start, children: [
      const SizedBox(height: Dimensions.paddingSizeSmall),
      // Row(mainAxisAlignment: isVertical ? MainAxisAlignment.center : MainAxisAlignment.spaceBetween, children: [
      //   product.rating != null && product.rating!.isNotEmpty && (product.rating!.first.average?.length ?? 0) > 0
      //       ? _ProductRatingView(isVertical: isVertical, product: product)
      //       : const SizedBox(),

      //   // if(!isVertical) ProductWishListButton(product: product)
      // ]),
      const SizedBox(height: Dimensions.paddingSizeExtraSmall),
      if (!isVertical)
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(12), // Add padding for spacing
            decoration: BoxDecoration(
              color: const Color(0xFF0189d0), // Set background color
              borderRadius: BorderRadius.circular(10), // Rounded corners
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: !isVertical ? CrossAxisAlignment.start : CrossAxisAlignment.center,
              children: [
                Text(
                  product.name ?? '',
                  maxLines: 2,
                  textAlign: !isVertical ? TextAlign.start : TextAlign.center, // Center the text
                  overflow: TextOverflow.ellipsis,
                  style: customWhite,
                ),
                const SizedBox(height: Dimensions.paddingSizeSmall),
                _PriceView(
                  product: product,
                  discountedPrice: discountedPrice,
                  price: priceRange.startPrice ?? 0,
                  direction: direction,
                  isWhiteText: true,
                ),
              ],
            ),
          ),
        ),
      if (isVertical)
        Container(
          padding: const EdgeInsets.all(12), // Add padding for spacing
          decoration: BoxDecoration(
            color: const Color(0xFF0189d0), // Set background color
            borderRadius: BorderRadius.circular(10), // Rounded corners
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: !isVertical ? CrossAxisAlignment.start : CrossAxisAlignment.center,
            children: [
              Text(
                product.name ?? '',
                maxLines: 2,
                textAlign: !isVertical ? TextAlign.start : TextAlign.center, // Center the text
                overflow: TextOverflow.ellipsis,
                style: customWhite,
              ),
              const SizedBox(height: Dimensions.paddingSizeSmall),
              _PriceView(
                product: product,
                discountedPrice: discountedPrice,
                price: priceRange.startPrice ?? 0,
                direction: direction,
                isWhiteText: true,
              ),
            ],
          ),
        ),
    ]);
  }
}

class _ProductRatingView extends StatelessWidget {
  const _ProductRatingView({
    Key? key,
    required this.isVertical,
    required this.product,
  }) : super(key: key);

  final bool isVertical;
  final Product product;

  @override
  Widget build(BuildContext context) {
    return Row(
        mainAxisAlignment: isVertical ? MainAxisAlignment.center : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(Icons.star_rounded, color: ColorResources.getRatingColor(context), size: 20),
          const SizedBox(width: Dimensions.paddingSizeSmall),
          Text(double.parse(product.rating?.first.average ?? '0').toStringAsFixed(1), style: rubikMedium),
        ]);
  }
}

class ProductWishListButton extends StatelessWidget {
  final Product product;
  const ProductWishListButton({
    Key? key,
    required this.product,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<WishListProvider>(builder: (context, wishListProvider, _) {
      return InkWell(
        onTap: () {
          if (Provider.of<AuthProvider>(context, listen: false).isLoggedIn()) {
            List<int?> productIdList = [];
            productIdList.add(product.id);

            if (wishListProvider.wishIdList.contains(product.id)) {
              ResponsiveHelper.showDialogOrBottomSheet(
                  context,
                  CustomAlertDialogWidget(
                    title: getTranslated('remove_from_wish_list', context),
                    subTitle: getTranslated('remove_this_item_from_your_favorite_list', context),
                    icon: Icons.contact_support_outlined,
                    leftButtonText: getTranslated('cancel', context),
                    rightButtonText: getTranslated('remove', context),
                    buttonColor: Theme.of(context).colorScheme.error.withOpacity(0.9),
                    onPressRight: () {
                      Navigator.pop(context);
                      wishListProvider.removeFromWishList(product, context);
                    },
                  ));
            } else {
              wishListProvider.addToWishList(product);
            }
          } else {
            showCustomSnackBar(getTranslated('now_you_are_in_guest_mode', context), context);
          }
        },
        child: Container(
          height: 35,
          width: 35,
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor.withOpacity(0.9),
            border: Border.all(width: 0.6, color: Theme.of(context).hintColor.withOpacity(0.2)),
            borderRadius: BorderRadius.circular(Dimensions.radiusSizeDefault),
          ),
          alignment: Alignment.center,
          child: Icon(wishListProvider.wishIdList.contains(product.id) ? Icons.favorite : Icons.favorite_border,
              color: wishListProvider.wishIdList.contains(product.id) ? Theme.of(context).primaryColor : Theme.of(context).primaryColor,
              size: Dimensions.paddingSizeDefault),
        ),
      );
    });
  }
}

class ProductImageView extends StatelessWidget {
  const ProductImageView({
    Key? key,
    required this.product,
    required this.isExistInCart,
    required this.cartModel,
    required this.cartIndex,
    required this.direction,
  }) : super(key: key);

  final Product product;
  final bool isExistInCart;
  final CartModel? cartModel;
  final int? cartIndex;
  final Axis? direction;

  @override
  Widget build(BuildContext context) {
    final SplashProvider splashProvider = Provider.of<SplashProvider>(context, listen: false);
    final ProfileProvider profileProvider = Provider.of<ProfileProvider>(context, listen: false);

    UserInfoModel? userInfoModel = profileProvider.userInfoModel;

    final isVertical = direction == Axis.vertical;

    return Consumer<CartProvider>(builder: (context, cartProvider, _) {
      return Container(
        decoration: BoxDecoration(
          border: Border.all(color: Theme.of(context).primaryColor.withOpacity(0.05), width: 1),
          borderRadius: BorderRadius.circular(Dimensions.paddingSizeDefault),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(Dimensions.paddingSizeDefault),
          child: Container(
            decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(Dimensions.paddingSizeDefault),
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(context).focusColor.withOpacity(0.05),
                    blurRadius: 30,
                    offset: const Offset(15, 15),
                  )
                ]),
            child: Stack(children: [
              CustomImageWidget(
                image: '${splashProvider.baseUrls!.productImageUrl}/${product.image![0]}',
                height: 160,
                width: isVertical ? 350 : 150,
                // width: 145,
              ),
              if (isVertical)
                Positioned.fill(
                    child: Padding(
                  padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                  child: Align(
                    alignment: Alignment.topRight,
                    child: ProductWishListButton(product: product),
                  ),
                )),
              if (!isVertical)
                Positioned.fill(
                    child: Padding(
                  padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: ProductWishListButton(product: product),
                  ),
                )),
              Positioned.fill(
                  child: Padding(
                padding: const EdgeInsets.all(Dimensions.paddingSizeSmall).copyWith(top: isVertical ? 55 : 10),
                child: Align(
                  alignment: Alignment.topRight,
                  child: InkWell(
                    onTap: () {
                      if (product.variations == null || product.variations!.isEmpty) {
                        if (isExistInCart) {
                          showCustomSnackBar(getTranslated('already_added', context), context);
                        } else if ((cartModel?.stock ?? 0) < 1) {
                          showCustomSnackBar(getTranslated('out_of_stock', context), context);
                        } else {
                          cartProvider.addToCart(cartModel!, null);
                          showCustomSnackBar(getTranslated('added_to_cart', context), context, isError: false);
                        }
                      } else {
                        RouteHelper.getProductDetailsRoute(context, product.id);
                      }
                    },
                    child: Container(
                      height: isExistInCart ? 80 : 35,
                      width: 35,
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor.withOpacity(0.9),
                        border: Border.all(width: 0.6, color: Theme.of(context).hintColor.withOpacity(0.2)),
                        borderRadius: BorderRadius.circular(Dimensions.radiusSizeDefault),
                      ),
                      alignment: Alignment.center,
                      child: isExistInCart
                          ? Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                              InkWell(
                                onTap: () => cartProvider.setQuantity(
                                  true,
                                  cartModel,
                                  cartModel?.stock,
                                  context,
                                  true,
                                  cartProvider.getCartProductIndex(cartModel),
                                ),
                                child: const Icon(Icons.add),
                              ),
                              const SizedBox(height: Dimensions.paddingSizeExtraSmall),
                              Text('${cartProvider.cartList[cartIndex!]?.quantity}',
                                  style: rubikBold.copyWith(color: Theme.of(context).textTheme.titleLarge?.color)),
                              const SizedBox(height: Dimensions.paddingSizeExtraSmall),
                              InkWell(
                                onTap: () {
                                  if (cartProvider.cartList[cartIndex!]!.quantity! > 1) {
                                    cartProvider.setQuantity(
                                      false,
                                      cartModel,
                                      cartModel!.stock,
                                      context,
                                      true,
                                      cartProvider.getCartProductIndex(cartModel),
                                    );
                                  } else if (cartProvider.cartList[cartIndex!]?.quantity == 1) {
                                    cartProvider.removeFromCart(cartProvider.cartList[cartIndex!]!);
                                  }
                                },
                                child: const Icon(Icons.remove_outlined),
                              ),
                            ])
                          : Icon(
                              Icons.shopping_cart,
                              size: Dimensions.paddingSizeDefault,
                              color: Theme.of(context).primaryColor,
                            ),
                    ),
                  ),
                ),
              )),
              product.discount != 0 && userInfoModel?.type == "normal" || product.discount != 0 && userInfoModel == null
                  ? Positioned(
                      left: 10,
                      top: 10,
                      child: Container(
                        height: 30,
                        padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: ColorResources.getRatingColor(context),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Center(
                              child: CustomDirectionalityWidget(
                                child: Text(
                                  product.discountType == 'percent'
                                      ? '-${product.discount} %'
                                      : '-${PriceConverterHelper.convertPrice(product.discount)}',
                                  style: rubikRegular.copyWith(fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).cardColor),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : const SizedBox(),
            ]),
          ),
        ),
      );
    });
  }
}

class _PriceView extends StatelessWidget {
  const _PriceView({
    Key? key,
    required this.product,
    required this.discountedPrice,
    required this.price,
    this.direction = Axis.vertical,
    this.isWhiteText = false,
  }) : super(key: key);

  final Product product;
  final double? discountedPrice;
  final double price;
  final Axis? direction;
  final bool isWhiteText;

  @override
  Widget build(BuildContext context) {
    final ProfileProvider profileProvider = Provider.of<ProfileProvider>(context, listen: false);
    UserInfoModel? userInfoModel = profileProvider.userInfoModel;
    Color textColor = isWhiteText ? Colors.white : Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black;

    // If user type is not normal, only show the appropriate wholesale price without discount
    if (userInfoModel != null && userInfoModel.type != "normal") {
      return Row(
        mainAxisAlignment: direction == Axis.vertical ? MainAxisAlignment.center : MainAxisAlignment.start,
        children: [
          Flexible(
            child: CustomDirectionalityWidget(
              child: Text(
                PriceConverterHelper.convertPrice(
                  userInfoModel.type == "t_normal" ? product.wholesalePrice : product.bulkWholesalePrice,
                ),
                style: rubikMedium.copyWith(color: textColor),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      );
    }

    // For normal users, show price with discount if applicable
    bool hasDiscount = (product.price ?? 0) > (discountedPrice ?? 0);

    return Row(
      mainAxisAlignment: direction == Axis.vertical ? MainAxisAlignment.center : MainAxisAlignment.start,
      children: [
        if (hasDiscount)
          CustomDirectionalityWidget(
            child: Text(
              PriceConverterHelper.convertPrice(price),
              style: rubikRegular.copyWith(
                color: isWhiteText ? Colors.white : Theme.of(context).hintColor,
                decoration: TextDecoration.lineThrough,
                fontSize: Dimensions.fontSizeExtraSmall,
              ),
            ),
          ),
        const SizedBox(width: 5),
        Flexible(
          child: CustomDirectionalityWidget(
            child: Text(
              PriceConverterHelper.convertPrice(
                price,
                discount: product.discount,
                discountType: product.discountType,
              ),
              style: rubikMedium.copyWith(color: textColor),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ],
    );
  }
}
