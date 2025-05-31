import 'package:fanshinelatest/common/models/reword_model.dart';
import 'package:fanshinelatest/helper/date_converter_helper.dart';
import 'package:fanshinelatest/helper/responsive_helper.dart';
import 'package:fanshinelatest/localization/language_constrants.dart';
import 'package:fanshinelatest/provider/theme_provider.dart';
import 'package:fanshinelatest/utill/dimensions.dart';
import 'package:fanshinelatest/utill/styles.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RewordItemWidget extends StatelessWidget {
  final List<RewordModel>? rewordList;
  final int index;
  const RewordItemWidget({super.key, required this.rewordList, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ResponsiveHelper.isDesktop(context) ? Dimensions.paddingSizeExtraLarge : Dimensions.paddingSizeSmall),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        boxShadow: [
          BoxShadow(
            color: Colors.grey[Provider.of<ThemeProvider>(context).darkTheme ? 800 : 300]!, 
            spreadRadius: 1, 
            blurRadius: 5
          )
        ],
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [ 
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${getTranslated('reword_id', context)} :', style: rubikRegular.copyWith(fontSize: Dimensions.fontSizeDefault)),
              Text(rewordList![index].id?.toString() ?? 'N/A', style: rubikBold.copyWith(fontSize: Dimensions.fontSizeDefault)),
            ],
          ),
          const SizedBox(height: Dimensions.paddingSizeSmall),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${getTranslated('balance', context)} :', style: rubikRegular.copyWith(fontSize: Dimensions.fontSizeDefault)),
              Text(rewordList![index].balance ?? 'N/A', style: rubikBold.copyWith(fontSize: Dimensions.fontSizeDefault)),
            ],
          ),
          const SizedBox(height: Dimensions.paddingSizeSmall),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${getTranslated('from_user', context)} :', style: rubikRegular.copyWith(fontSize: Dimensions.fontSizeDefault)),
              Text(rewordList![index].fromId?.toString() ?? 'N/A', style: rubikBold.copyWith(fontSize: Dimensions.fontSizeDefault)),
            ],
          ),
          const SizedBox(height: Dimensions.paddingSizeSmall),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${getTranslated('date', context)} :', style: rubikRegular.copyWith(fontSize: Dimensions.fontSizeDefault)),
              Text(rewordList![index].createdAt != null ? DateConverterHelper.isoStringToLocalDateOnly(rewordList![index].createdAt!) : 'N/A', 
                style: rubikRegular.copyWith(fontSize: Dimensions.fontSizeDefault)),
            ],
          ),
        ],
      ),
    );
  }
}
