import 'package:fanshinelatest/common/enums/footer_type_enum.dart';
import 'package:fanshinelatest/common/enums/product_filter_type_enum.dart';
import 'package:fanshinelatest/common/widgets/custom_app_bar_widget.dart';
import 'package:fanshinelatest/common/widgets/custom_single_child_list_widget.dart';
import 'package:fanshinelatest/common/widgets/footer_web_widget.dart';
import 'package:fanshinelatest/common/widgets/home_app_bar_widget.dart';
import 'package:fanshinelatest/common/widgets/product_filter_popup_widget.dart';
import 'package:fanshinelatest/common/widgets/title_widget.dart';
import 'package:fanshinelatest/features/auth/providers/auth_provider.dart';
import 'package:fanshinelatest/features/category/providers/category_provider.dart';
import 'package:fanshinelatest/features/direct_link/direct_link_provider.dart';
import 'package:fanshinelatest/features/home/enums/banner_type_enum.dart';
import 'package:fanshinelatest/features/home/providers/banner_provider.dart';
import 'package:fanshinelatest/features/flash_sale/providers/flash_sale_provider.dart';
import 'package:fanshinelatest/features/home/widgets/banner_widget.dart';
import 'package:fanshinelatest/features/home/widgets/best_seller_widget.dart';
import 'package:fanshinelatest/features/home/widgets/category_shimmer_widget.dart';
import 'package:fanshinelatest/features/home/widgets/category_widget.dart';
import 'package:fanshinelatest/features/home/widgets/feature_category_widget.dart';
import 'package:fanshinelatest/features/home/widgets/flash_sale_widget.dart';
import 'package:fanshinelatest/features/home/widgets/main_slider_shimmer_widget.dart';
import 'package:fanshinelatest/features/home/widgets/main_slider_widget.dart';
import 'package:fanshinelatest/features/home/widgets/new_arrival_widget.dart';
import 'package:fanshinelatest/features/home/widgets/offer_product_widget.dart';
import 'package:fanshinelatest/features/home/widgets/product_list_widget.dart';
import 'package:fanshinelatest/features/home/widgets/top_rate_widget.dart';
import 'package:fanshinelatest/features/home/widgets/about_us_widget.dart';
import 'package:fanshinelatest/features/menu/widgets/options_widget.dart';
import 'package:fanshinelatest/features/product/providers/product_provider.dart';
import 'package:fanshinelatest/features/profile/providers/profile_provider.dart';
import 'package:fanshinelatest/features/splash/providers/splash_provider.dart';
import 'package:fanshinelatest/features/wishlist/providers/wishlist_provider.dart';
import 'package:fanshinelatest/helper/responsive_helper.dart';
import 'package:fanshinelatest/localization/language_constrants.dart';
import 'package:fanshinelatest/utill/dimensions.dart';
import 'package:fanshinelatest/utill/routes.dart';
import 'package:fanshinelatest/utill/styles.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();

  static Future<void> loadData(BuildContext context, bool reload) async {
    final CategoryProvider categoryProvider = Provider.of<CategoryProvider>(context, listen: false);
    final BannerProvider bannerProvider = Provider.of<BannerProvider>(context, listen: false);
    final ProductProvider productProvider = Provider.of<ProductProvider>(context, listen: false);
    final SplashProvider splashProvider = Provider.of<SplashProvider>(context, listen: false);
    final WishListProvider wishListProvider = Provider.of<WishListProvider>(context, listen: false);
    final FlashSaleProvider flashSaleProvider = Provider.of<FlashSaleProvider>(context, listen: false);
    final ProfileProvider profileProvider = Provider.of<ProfileProvider>(context, listen: false);
    final AuthProvider authProvider = Provider.of<AuthProvider>(context, listen: false);
    final DirectLinkProvider directLinkProvider = Provider.of<DirectLinkProvider>(context, listen: false);


    if(reload){
      splashProvider.initConfig();
      splashProvider.getDeliveryInfo();
    }

    splashProvider.getPolicyPage(reload: reload);

    if(authProvider.isLoggedIn() && (profileProvider.userInfoModel == null || reload)) {
       profileProvider.getUserInfo();
    }
    if(authProvider.isLoggedIn()){
       wishListProvider.getWishList();
    }

    categoryProvider.getFeatureCategories(reload, isUpdate: reload);
    categoryProvider.getCategoryList(reload);
    bannerProvider.getBannerList(reload);
    productProvider.getOfferProductList(reload);
    productProvider.getLatestProductList(1, isUpdate: reload);
    productProvider.getBestSellerProducts(1,reload);
    productProvider.getTopRatingProducts(1,reload);
    flashSaleProvider.getFlashSaleProducts(1, reload);
    productProvider.getNewArrivalProducts(1, reload);
    directLinkProvider.getDirectLinks(reload);

  }
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> drawerGlobalKey = GlobalKey();
  ProductFilterType? filterType;
  final ScrollController scrollController = ScrollController();
  final ScrollController newArrivalScrollController = ScrollController();

  @override
  Widget build(BuildContext context) {

    return SafeArea(
      child: Scaffold(
        key: drawerGlobalKey,
        endDrawerEnableOpenDragGesture: false,
        drawer: ResponsiveHelper.isTab(context) ? const Drawer(child: OptionsWidget(onTap: null)) : const SizedBox(),
        appBar: const CustomAppBarWidget(onlyDesktop: true, space: 0),

        body: RefreshIndicator(
          color: Theme.of(context).secondaryHeaderColor,
          onRefresh: () async {
            filterType = null;
            Provider.of<ProductProvider>(context, listen: false).offset = 1;
            await HomeScreen.loadData(context, true);
          },
          backgroundColor: Theme.of(context).primaryColor,
          child: CustomScrollView(
            controller: scrollController,
            slivers: [
              // App Bar
              ResponsiveHelper.isDesktop(context) ? const SliverToBoxAdapter(child: SizedBox()) : HomeAppBarWidget(drawerGlobalKey: drawerGlobalKey),

              // Search Button
              ResponsiveHelper.isDesktop(context) ? const SliverToBoxAdapter(child: SizedBox()) : SliverPersistentHeader(
                pinned: true,
                delegate: _SliverDelegate(child: Center(
                  child: InkWell(
                    onTap: () => RouteHelper.getSearchRoute(context, action: RouteAction.push),
                    child: Container(
                      height: 60, width: Dimensions.webScreenWidth,
                      color: Theme.of(context).cardColor,
                      padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall, vertical: Dimensions.paddingSizeExtraSmall),
                      child: Container(
                        decoration: BoxDecoration(color: Theme.of(context).primaryColor.withOpacity(0.04), borderRadius: BorderRadius.circular(50), border: Border.all(color: Theme.of(context).primaryColor.withOpacity(0.05))),
                        child: Row(children: [
                          Padding(padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall), child: Icon(Icons.search, size: 25, color: Theme.of(context).primaryColor,)),
                          Expanded(child: Text(getTranslated('search_for_products', context), style: rubikRegular.copyWith(fontSize: 12))),
                        ]),
                      ),
                    ),
                  ),
                )),
              ),
 
              SliverToBoxAdapter(
                child: Column(
                  children: [
                     ResponsiveHelper.isDesktop(context) ? Padding(
                          padding: const EdgeInsets.only(top: Dimensions.paddingSizeDefault, left: Dimensions.paddingSizeLarge, right: Dimensions.paddingSizeLarge),
                          child: Consumer<BannerProvider>(
                            builder: (context, bannerProvider, _) {
                              return bannerProvider.bannerList == null ? const MainSliderShimmerWidget() : (bannerProvider.bannerList?.isNotEmpty ?? false) ? SizedBox(
                                height: 400,
                                child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                                  if(bannerProvider.bannerList!.isNotEmpty) SizedBox(
                                    width: MediaQuery.of(context).size.width - 40,
                                    child: MainSliderWidget(
                                      bannerList: bannerProvider.bannerList,
                                      bannerType: BannerType.primary,
                                      isMainOnly: true,
                                    ),
                                  ),

                                ]),
                              ) : const SizedBox();
                            }
                          ),
                        ):  const SizedBox(),
                        
                    Center(child: SizedBox(
                      width: Dimensions.webScreenWidth,
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

                        ResponsiveHelper.isDesktop(context) ? const SizedBox() : Consumer<BannerProvider>(
                          builder: (context, banner, child) {
                            return banner.bannerList == null ? const BannerWidget() : banner.bannerList!.isEmpty ? const SizedBox() : const BannerWidget();
                          },
                        ) ,

                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                        

                        Consumer<DirectLinkProvider>(
                          builder: (context, provider, _) {
                            if (provider.directLinkList == null) {
                              return const SizedBox();
                            }
                            if (provider.directLinkList!.isEmpty) {
                              return const SizedBox();
                            }

                            return Container(
                                height: ResponsiveHelper.isDesktop(context) ? 150 : 90,
                                padding: ResponsiveHelper.isDesktop(context) ? 
                                const EdgeInsets.only(top: Dimensions.paddingSizeDefault , bottom: Dimensions.paddingSizeDefault) : null,
                                alignment: Alignment.center,
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  shrinkWrap: true,
                                  itemCount: provider.directLinkList!.length,
                                  itemBuilder: (context, index) {
                                    final item = provider.directLinkList![index];
                                    return GestureDetector(
                                      onTap: () {
                                        if (item.link != null && item.link!.isNotEmpty) {
                                          launchUrl(Uri.parse(item.link!));
                                        } else {
                                          print("Link is null or empty");
                                        }
                                      },
                                      child: Container(
                                        alignment: Alignment.center,
                                        padding: const EdgeInsets.symmetric(horizontal: 8),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(8),
                                          child: Image.network(
                                            item.imageFullPath ?? '',
                                            height: ResponsiveHelper.isDesktop(context) ? 150 : 90,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) {
                                              return const Icon(Icons.broken_image, size: 100, color: Colors.grey);
                                            },
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                            );
                          },
                        ),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        const CategoryWidget(),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                        // About Us Section (Desktop Only)
                        const AboutUsWidget(),
                        
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                        ResponsiveHelper.isDesktop(context) ? Padding(
                          padding: const EdgeInsets.only(top: Dimensions.paddingSizeDefault),
                          child: Consumer<BannerProvider>(
                            builder: (context, bannerProvider, _) {
                              return bannerProvider.bannerList == null ? const MainSliderShimmerWidget() : (bannerProvider.bannerList?.isNotEmpty ?? false) ? SizedBox(
                                height: 380,
                                child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [

                                  if(bannerProvider.secondaryBannerList!.isNotEmpty) SizedBox(
                                    width: Dimensions.webScreenWidth,
                                    child: MainSliderWidget(
                                      bannerList: bannerProvider.secondaryBannerList,
                                      bannerType: BannerType.secondary,
                                    ),
                                  ),

                                ]),
                              ) : const SizedBox();
                            }
                          ),
                        ):  const SizedBox(),

                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                        /// Flash Sale
                        const FlashSaleWidget(),

                        /// Banner
                         if(!ResponsiveHelper.isDesktop(context)) Consumer<BannerProvider>(
                          builder: (context, bannerProvider, _) {
                            return MainSliderWidget(
                              bannerType: BannerType.secondary, bannerList: bannerProvider.secondaryBannerList,
                            );
                          }
                        ),

                        const SizedBox(height: Dimensions.paddingSizeExtraLarge),

                        /// Offer Product
                        Consumer<ProductProvider>(
                          builder: (context, offerProduct, child) {
                            return offerProduct.offerProductList == null ? const SizedBox() : offerProduct.offerProductList!.isEmpty
                                ? const SizedBox() : const OfferProductWidget();
                          },
                        ),

                        const SizedBox(height: Dimensions.paddingSizeDefault),

                        /// Campaign
                       

                        /// New Arrival
                        const NewArrivalWidget(),
                        const SizedBox(height: Dimensions.paddingSizeDefault),
                        const BestSellerWidget(),
                        const SizedBox(height: Dimensions.paddingSizeDefault),
                        const TopRateWidget(),
                        const SizedBox(height: Dimensions.paddingSizeDefault),

                        Consumer<CategoryProvider>(builder: (context, categoryProvider, _){
                          return categoryProvider.featureCategoryMode != null ?  CustomSingleChildListWidget(
                            itemCount: categoryProvider.featureCategoryMode?.featuredData?.length ?? 0,
                            itemBuilder: (index) => FeatureCategoryWidget(
                              featuredCategory: categoryProvider.featureCategoryMode!.featuredData?[index],
                            ),
                          ) : const SizedBox();
                        }),

                        Consumer<ProductProvider>(builder: (context, productProvider, _) {
                          return Padding(
                              padding: ResponsiveHelper.isDesktop(context)
                                  ? const EdgeInsets.only(top: Dimensions.paddingSizeExtraLarge,bottom: Dimensions.paddingSizeLarge)
                                  : const EdgeInsets.fromLTRB(10, 20, 10, 10),
                            child: TitleWidget(
                              title: getTranslated('all_items', context),
                              leadingButton: ProductFilterPopupWidget(
                                isFilterActive: filterType != null,
                                onSelected: (result){
                                  filterType = result;
                                  productProvider.getLatestProductList(1, filterType: result);
                                },
                              ),
                            ),

                          );
                        }),

                        ProductListWidget(scrollController: scrollController, filterType: filterType),
                        const SizedBox(height: Dimensions.paddingSizeExtraSmall),

                      ]),
                    )),

                  ],
                ),
              ),

              const FooterWebWidget(footerType: FooterType.sliver),

            ],
          ),
        ),
      ),
    );
  }
}


class _SliverDelegate extends SliverPersistentHeaderDelegate {
  Widget child;

  _SliverDelegate({required this.child});

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return child;
  }

  @override
  double get maxExtent => 50;

  @override
  double get minExtent => 50;

  @override
  bool shouldRebuild(_SliverDelegate oldDelegate) {
    return oldDelegate.maxExtent != 50 || oldDelegate.minExtent != 50 || child != oldDelegate.child;
  }
}



