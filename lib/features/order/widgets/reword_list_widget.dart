import 'package:fanshinelatest/common/enums/footer_type_enum.dart';
import 'package:fanshinelatest/common/models/reword_model.dart';
import 'package:fanshinelatest/features/order/widgets/reword_item_widget.dart';
import 'package:fanshinelatest/helper/responsive_helper.dart';
import 'package:fanshinelatest/common/widgets/footer_web_widget.dart';
import 'package:fanshinelatest/features/order/widgets/order_item_widget.dart';
import 'package:fanshinelatest/localization/language_constrants.dart';
import 'package:fanshinelatest/utill/images.dart';
import 'package:flutter/material.dart';
import 'package:fanshinelatest/features/order/providers/order_provider.dart';
import 'package:fanshinelatest/utill/dimensions.dart';
import 'package:fanshinelatest/common/widgets/no_data_screen.dart';
import 'package:fanshinelatest/features/order/widgets/order_shimmer_widget.dart';
import 'package:provider/provider.dart';

class RewordListWidget extends StatelessWidget {
  final bool isRunning;
  const RewordListWidget({Key? key, required this.isRunning}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Consumer<OrderProvider>(
        builder: (context, order, index) {
          List<RewordModel>? rewordList;
          if(order.historyrewordList != null) {
            rewordList = isRunning ? order.historyrewordList!.reversed.toList() : order.historyrewordList!.reversed.toList();
          }

          return rewordList != null ? rewordList.isNotEmpty ? RefreshIndicator(
            color: Theme.of(context).secondaryHeaderColor,
            onRefresh: () async {
              await Provider.of<OrderProvider>(context, listen: false).getRewordList(context);
            },
            backgroundColor: Theme.of(context).primaryColor,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: !ResponsiveHelper.isDesktop(context) && height < 600 ? height : height - 450),
                      child: SizedBox(
                        width: Dimensions.webScreenWidth,
                        child: ListView.builder(
                          padding: EdgeInsets.symmetric(horizontal: ResponsiveHelper.isDesktop(context) ? 0 : Dimensions.paddingSizeSmall, vertical: Dimensions.paddingSizeSmall),
                          itemCount: rewordList.length,
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return  Padding(
                              padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeSmall),
                              child: RewordItemWidget(rewordList: rewordList, index: index),
                            );
                          },
                        ),
                      ),
                    ),
                  ),

                  const FooterWebWidget(footerType: FooterType.nonSliver),

                ],
              ),
            ),
          ) : NoDataScreen(
            image: Images.noOrderImage ,
            title: getTranslated('no_order_history_available', context),
            subTitle: getTranslated('buy_something_to_see', context),
            showFooter: true,
            scrollable: true,
          ) : const OrderShimmerWidget();
        },
      ),
    );
  }
}


