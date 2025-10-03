import 'package:flutter/material.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:funfit_app/view/screens/reel_bottom_nav_bar.dart';
import 'package:funfit_app/view/widgets/custom-field.dart';
import 'package:get/get.dart';

class SearchReels extends StatelessWidget {
  const SearchReels({super.key});

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          height: mediaQuerySize.height,
          width: mediaQuerySize.width,
          child: Column(
            children: [
              Container(
                height: mediaQuerySize.height * 0.15,
                width: mediaQuerySize.width,
                decoration: const BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(15),
                        bottomRight: Radius.circular(15))),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: mediaQuerySize.width * 0.04,
                      vertical: mediaQuerySize.height * 0.04),
                  child: CustomField(
                    color: AppColors.whiteColor,
                    prefixIcon: const Icon(Icons.search),
                    isPrefixIcon: true,
                    text: 'Search for a reels...',
                  ),
                ),
              ),
              Expanded(
                  child: SingleChildScrollView(
                child: Column(
                  children: [
                    Wrap(
                      children: List.generate(
                        30,
                        (index) => GestureDetector(
                          onTap: () {
                            Get.to(() => ReelBottomNavBar());
                          },
                          child: Container(
                            margin: EdgeInsets.symmetric(
                                horizontal: mediaQuerySize.width * 0.01,
                                vertical: mediaQuerySize.height * 0.005),
                            height: mediaQuerySize.height * 0.26,
                            width: mediaQuerySize.width * 0.47,
                            decoration: BoxDecoration(
                                image: const DecorationImage(
                                    opacity: 0.6,
                                    fit: BoxFit.cover,
                                    image: AssetImage(
                                        'assets/images/category_image.png')),
                                color: AppColors.blackColor,
                                borderRadius: BorderRadius.circular(15)),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: mediaQuerySize.width * 0.015,
                                  vertical: mediaQuerySize.height * 0.008),
                              child: FittedBox(
                                alignment: Alignment.bottomCenter,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Container(
                                        height: mediaQuerySize.height * 0.055,
                                        width: mediaQuerySize.width * 0.1,
                                        decoration: const BoxDecoration(
                                          image: DecorationImage(
                                              fit: BoxFit.cover,
                                              image: AssetImage(
                                                  'assets/images/category_image.png')),
                                          shape: BoxShape.circle,
                                          color: AppColors.blackColor,
                                        ),
                                        child: Image.asset(
                                            'assets/images/profile.png')),
                                    SizedBox(
                                      width: mediaQuerySize.width * 0.015,
                                    ),
                                    const Column(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          'Francene Vandyne',
                                          style: TextStyle(
                                              color: AppColors.whiteColor,
                                              fontWeight: FontWeight.bold),
                                        ),
                                        Text(
                                          '4 month ago',
                                          style: TextStyle(
                                            color: AppColors.whiteColor,
                                          ),
                                        )
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ))
            ],
          ),
        ),
      ),
    );
  }
}
