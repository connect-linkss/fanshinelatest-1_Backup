import 'package:fanshinelatest/common/models/cart_model.dart';
import 'package:fanshinelatest/common/models/product_model.dart';
import 'package:fanshinelatest/common/models/userinfo_model.dart';
import 'package:fanshinelatest/features/auth/providers/auth_provider.dart';
import 'package:fanshinelatest/features/profile/providers/profile_provider.dart';
import 'package:fanshinelatest/helper/price_converter_helper.dart';
import 'package:provider/provider.dart';
import 'package:fanshinelatest/main.dart';

class CartHelper{
  static CartModel? getCartModel(Product product, {List<int>? variationIndexList, int? quantity}){
    CartModel? cartModel;
    List<Variation> variation = [];

    int? stock = 0;
    List variationList = [];

    final ProfileProvider profileProvider = Provider.of<ProfileProvider>(Get.context!, listen: false);
    final AuthProvider authProvider = Provider.of<AuthProvider>(Get.context!, listen: false);

    UserInfoModel? userInfoModel = profileProvider.userInfoModel;

    double? price = !authProvider.isLoggedIn() || userInfoModel == null
        ? product.price
        : userInfoModel.type == "normal"
            ? product.price
            : userInfoModel.type == "t_normal"
                ? product.wholesalePrice
                : product.bulkWholesalePrice;

    stock = product.totalStock;

    for(int index = 0; index < (product.choiceOptions?.length ?? 0); index++) {
      if((product.choiceOptions?[index].options?.isNotEmpty ?? false) && (variationIndexList?.isNotEmpty ?? false)) {

        variationList.add(product.choiceOptions?[index].options?[variationIndexList![index]].replaceAll(' ', ''));

      }
    }

    String variationType = '';
    bool isFirst = true;


    for (var variation in variationList) {
      if(isFirst) {
        variationType = '$variationType$variation';
        isFirst = false;
      }else {
        variationType = '$variationType-$variation';
      }
    }

    for(Variation variationValue in product.variations!) {
      if(variationValue.type == variationType) {
        price = variationValue.price;
        variation.add(variationValue);
        stock = variationValue.stock;
        break;
      }
    }

    cartModel = CartModel(product.id,
      price, PriceConverterHelper.convertWithDiscount(price, product.discount, product.discountType), variation,
      (price! - PriceConverterHelper.convertWithDiscount(price, product.discount, product.discountType)!),
      quantity ?? 1, price - PriceConverterHelper.convertWithDiscount(price, product.tax, product.taxType)!,
      stock, product,
    );

    return cartModel;
  }

  static int getCartItemCount(List<CartModel?> cartList) {
    int item = 0;
    for(CartModel? cart in cartList) {
      item = item + (cart?.quantity ?? 0);
    }
    return item;
  }



}
