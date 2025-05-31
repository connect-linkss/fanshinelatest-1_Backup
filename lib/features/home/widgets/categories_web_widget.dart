import 'dart:async';

import 'package:fanshinelatest/features/home/widgets/category_shimmer_widget.dart';
import 'package:fanshinelatest/localization/language_constrants.dart';
import 'package:fanshinelatest/features/category/providers/category_provider.dart';
import 'package:fanshinelatest/utill/dimensions.dart';
import 'package:fanshinelatest/utill/images.dart';
import 'package:fanshinelatest/utill/routes.dart';
import 'package:fanshinelatest/utill/styles.dart';
import 'package:flutter/material.dart';
import 'package:infinite_carousel/infinite_carousel.dart';
import 'package:provider/provider.dart';

class CategoriesWebWidget extends StatefulWidget {
  const CategoriesWebWidget({Key? key}) : super(key: key);

  @override
  State<CategoriesWebWidget> createState() => _CategoriesWebWidgetState();
}

class _CategoriesWebWidgetState extends State<CategoriesWebWidget> {

  ScrollController scrollController = ScrollController();

  late InfiniteScrollController _controller;
  Timer? _autoScrollTimer;
  bool _isHovering = false;

  @override
  void initState() {
    super.initState();
    _controller = InfiniteScrollController(initialItem: 1200);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startAutoScroll();
    });
  }

  void _startAutoScroll() {
    _autoScrollTimer = Timer.periodic(const Duration(milliseconds: 1500), (_) {
      if (!_isHovering) {
        _controller.nextItem(); // يتحرك خطوة للأمام كل 50ms
      }
    });
  }

  void _stopAutoScroll() {
    setState(() => _isHovering = true);
  }

  void _resumeAutoScroll() {
    setState(() => _isHovering = false);
  }

  @override
  void dispose() {
    _autoScrollTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Consumer<CategoryProvider>(builder: (context,category,child){

      return category.categoryList != null? category.categoryList!.isNotEmpty ?
      MouseRegion(
          onEnter: (_) => _stopAutoScroll(),
          onExit: (_) => _resumeAutoScroll(),
          child: SizedBox(
            height: 130,
            child: InfiniteCarousel.builder(
              itemCount: category.categoryList!.length,
              itemExtent: 140,
              controller: _controller,
              loop: true,
              itemBuilder: (context, index, realIndex) {
                final cat = category.categoryList![index];
                return Container(
                  margin: const EdgeInsets.only(right: 12),
                  width: 130,
                  child: InkWell(
                    onTap: () => RouteHelper.getCategoryRoute(
                      context,
                      cat,
                      action: RouteAction.push,
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(40),
                            border: Border.all(
                              width: 0.5,
                              color: Theme.of(context).dividerColor,
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(40),
                            child: FadeInImage.assetNetwork(
                              placeholder: Images.placeholder(context),
                              image: cat.image ?? '',
                              width: 95,
                              height: 95,
                              fit: BoxFit.cover,
                              imageErrorBuilder: (c, o, t) => Image.asset(
                                Images.placeholder(context),
                                width: 95,
                                height: 95,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),
                        SizedBox(
                          width: 110,
                          child: Center(
                            child: Text(
                              cat.name ?? '',
                              style: rubikMedium.copyWith(
                                fontSize: Dimensions.fontSizeSmall,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ) : Center(child: Text(getTranslated('no_category_available', context))) : const CategoryShimmerWidget();
    });
  }
}
