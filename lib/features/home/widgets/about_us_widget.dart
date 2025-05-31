import 'package:fanshinelatest/common/models/config_model.dart';
import 'package:fanshinelatest/features/splash/providers/splash_provider.dart';
import 'package:fanshinelatest/utill/images.dart';
import 'package:flutter/material.dart';
import 'package:fanshinelatest/utill/dimensions.dart';
import 'package:fanshinelatest/utill/styles.dart';
import 'package:provider/provider.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:fanshinelatest/provider/language_provider.dart';
import 'package:fanshinelatest/localization/language_constrants.dart';
import 'package:fanshinelatest/utill/routes.dart';

class AboutUsWidget extends StatelessWidget {
  const AboutUsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(
        horizontal: isMobile ? Dimensions.paddingSizeSmall : Dimensions.paddingSizeLarge,
      ),
      padding: EdgeInsets.all(isMobile ? 20 : 30),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Theme.of(context).primaryColor.withOpacity(0.05),
            Theme.of(context).cardColor,
            Theme.of(context).primaryColor.withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(Dimensions.paddingSizeDefault),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).primaryColor.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: isMobile
          ? Column(
              children: [
                // Logo Section for Mobile
                Container(
                  width: 180,
                  height: 180,
                  padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(Dimensions.paddingSizeDefault),
                    boxShadow: [
                      BoxShadow(
                        color: Theme.of(context).primaryColor.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Image.asset(
                    Images.logo,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: Dimensions.paddingSizeLarge),
                _buildDescriptionSection(context),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Logo Section for Desktop
                Container(
                  width: 220,
                  height: 220,
                  padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(Dimensions.paddingSizeDefault),
                    boxShadow: [
                      BoxShadow(
                        color: Theme.of(context).primaryColor.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Image.asset(
                    Images.logo,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(width: Dimensions.paddingSizeExtraLarge),
                const SizedBox(width: Dimensions.paddingSizeExtraLarge),
                Expanded(
                  child: _buildDescriptionSection(context),
                ),
              ],
            ),
    );
  }

  Widget _buildDescriptionSection(BuildContext context) {
    final configModel = Provider.of<SplashProvider>(context, listen: false).configModel;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 4,
              height: 30,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFF1E88E5),
                    const Color(0xFF1E88E5).withOpacity(0.5),
                  ],
                ),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: Dimensions.paddingSizeDefault),
            Text(
              'About Us',
              style: rubikBold.copyWith(
                fontSize: 28,
                color: const Color(0xFF1E88E5),
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        const SizedBox(height: Dimensions.paddingSizeLarge),
        HtmlWidget(
          Provider.of<LanguageProvider>(context, listen: false).selectedLanguageModel?.languageCode == 'ar' 
              ? configModel!.aboutUsAr! 
              : configModel!.aboutUsEn!,
          textStyle: rubikMedium.copyWith(
            fontSize: 20,
            color: Theme.of(context).textTheme.bodyLarge?.color,
            letterSpacing: 0.3,
          ),
        ),
        const SizedBox(height: Dimensions.paddingSizeDefault),
        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
        const SizedBox(height: Dimensions.paddingSizeExtraLarge),
         
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: Dimensions.paddingSizeDefault,
            vertical: Dimensions.paddingSizeSmall,
          ),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFF1E88E5),
                const Color(0xFF1E88E5).withOpacity(0.8),
              ],
            ),
            borderRadius: BorderRadius.circular(Dimensions.paddingSizeSmall),
          ),
          child: InkWell(
            onTap: () {
              RouteHelper.getCategoryAllRoute(context, action: RouteAction.push);
            },
            child: Text(
              getTranslated('shopping_now', context),            
              style: rubikMedium.copyWith(
                color: Colors.white,
                fontSize: 16,
                letterSpacing: 0.3,
              ),
            ),
          ),
        ),
      ],
    );
  }
} 