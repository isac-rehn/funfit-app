import 'package:flutter/material.dart';
import 'package:funfit_app/controllers/getxControllers/auth_controllers.dart';
import 'package:funfit_app/controllers/getxControllers/theme_controller.dart';
import 'package:funfit_app/controllers/utils/app_colors.dart';
import 'package:funfit_app/controllers/utils/app_textstyles.dart';
import 'package:funfit_app/view/screens/authentication/login_screen.dart';
import 'package:funfit_app/view/screens/authentication/register_successfull.dart';
import 'package:funfit_app/view/widgets/custom_button.dart';
import 'package:get/get.dart';

class GenderScreen extends StatefulWidget {
  String fullName;
  String phoneNumber;
  String email;
  String password;
  GenderScreen(
      {super.key,
      required this.email,
      required this.fullName,
      required this.password,
      required this.phoneNumber});

  @override
  State<GenderScreen> createState() => _GenderScreenState();
}

class _GenderScreenState extends State<GenderScreen> {
  ThemeController themeController = Get.find();
  AuthControllers authControllers = Get.find();
  RxInt selectedGenderIndex = 0.obs;
  RxInt selectedGoalIndex = 0.obs;
  RxInt selectedLevelIndex = 0.obs;

  RxInt pageIndex = 0.obs;

  RxInt selectedYear = 1926.obs;

  RxBool isCm = false.obs;
  RxBool isKg = false.obs;

  final List<int> years = List.generate(100, (index) => 1925 + index);
  // Years from 2000 to 2049
  TextEditingController feetController = TextEditingController(text: '0');
  TextEditingController cmController = TextEditingController(text: '0');
  TextEditingController inchController = TextEditingController(text: '0');
  TextEditingController kgController = TextEditingController(text: '0');
  TextEditingController lbsController = TextEditingController(text: '0');

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Obx(() {
          return Container(
            color: themeController.selectedTheme.value == ThemeMode.light
                ? AppColors.blackColor.withOpacity(0.04)
                : AppColors.blackColor.withOpacity(0.8),
            height: mediaQuerySize.height,
            width: mediaQuerySize.width,
            child: Column(
              children: [
                SizedBox(
                  height: mediaQuerySize.height * 0.2,
                ),
                AppTextstyles().simpleText(
                    text: pageIndex.value == 0
                        ? "What's your Gender?"
                        : pageIndex.value == 1
                            ? "What's your Goal?"
                            : pageIndex.value == 2
                                ? "What's your fitness level?"
                                : pageIndex.value == 3
                                    ? "What's your age?"
                                    : pageIndex.value == 4
                                        ? "What's your height?"
                                        : pageIndex.value == 5
                                            ? "What's your weight?"
                                            : '',
                    textSize: 20,
                    fontWeight: FontWeight.bold),
                pageIndex.value == 0
                    ? Column(
                        children: [
                          SizedBox(
                            height: mediaQuerySize.height * 0.04,
                          ),
                          CustomButton(
                            isTitleCenter: false,
                            onTap: () {
                              selectedGenderIndex.value = 0;
                            },
                            name: 'Male',
                            color: themeController.selectedTheme.value ==
                                    ThemeMode.dark
                                ? selectedGenderIndex.value == 0
                                    ? AppColors.whiteColor.withOpacity(0.1)
                                    : AppColors.bottomNavBarColor
                                : selectedGenderIndex.value == 0
                                    ? AppColors.blackColor.withOpacity(0.4)
                                    : AppColors.bottomNavBarColor,
                            textColor: selectedGenderIndex.value == 0
                                ? AppColors.whiteColor
                                : AppColors.blackColor,
                          ),
                          SizedBox(
                            height: mediaQuerySize.height * 0.02,
                          ),
                          CustomButton(
                            isTitleCenter: false,
                            onTap: () {
                              selectedGenderIndex.value = 1;
                            },
                            name: 'Female',
                            color: themeController.selectedTheme.value ==
                                    ThemeMode.dark
                                ? selectedGenderIndex.value == 1
                                    ? AppColors.whiteColor.withOpacity(0.1)
                                    : AppColors.bottomNavBarColor
                                : selectedGenderIndex.value == 1
                                    ? AppColors.blackColor.withOpacity(0.4)
                                    : AppColors.bottomNavBarColor,
                            textColor: selectedGenderIndex.value == 1
                                ? AppColors.whiteColor
                                : AppColors.blackColor,
                          ),
                          SizedBox(
                            height: mediaQuerySize.height * 0.02,
                          ),
                        ],
                      )
                    : pageIndex.value == 1
                        ? Column(
                            children: [
                              SizedBox(
                                height: mediaQuerySize.height * 0.04,
                              ),
                              CustomButton(
                                isTitleCenter: false,
                                onTap: () {
                                  selectedGoalIndex.value = 0;
                                },
                                name: 'Lose Fat',
                                color: themeController.selectedTheme.value ==
                                        ThemeMode.dark
                                    ? selectedGoalIndex.value == 0
                                        ? AppColors.whiteColor.withOpacity(0.1)
                                        : AppColors.bottomNavBarColor
                                    : selectedGoalIndex.value == 0
                                        ? AppColors.blackColor.withOpacity(0.4)
                                        : AppColors.bottomNavBarColor,
                                textColor: selectedGoalIndex.value == 0
                                    ? AppColors.whiteColor
                                    : AppColors.blackColor,
                              ),
                              SizedBox(
                                height: mediaQuerySize.height * 0.02,
                              ),
                              CustomButton(
                                isTitleCenter: false,
                                onTap: () {
                                  selectedGoalIndex.value = 1;
                                },
                                name: 'Stay Fit',
                                color: themeController.selectedTheme.value ==
                                        ThemeMode.dark
                                    ? selectedGoalIndex.value == 1
                                        ? AppColors.whiteColor.withOpacity(0.1)
                                        : AppColors.bottomNavBarColor
                                    : selectedGoalIndex.value == 1
                                        ? AppColors.blackColor.withOpacity(0.4)
                                        : AppColors.bottomNavBarColor,
                                textColor: selectedGoalIndex.value == 1
                                    ? AppColors.whiteColor
                                    : AppColors.blackColor,
                              ),
                              SizedBox(
                                height: mediaQuerySize.height * 0.02,
                              ),
                              CustomButton(
                                isTitleCenter: false,
                                onTap: () {
                                  selectedGoalIndex.value = 2;
                                },
                                name: 'Stay Healthy',
                                color: themeController.selectedTheme.value ==
                                        ThemeMode.dark
                                    ? selectedGoalIndex.value == 2
                                        ? AppColors.whiteColor.withOpacity(0.1)
                                        : AppColors.bottomNavBarColor
                                    : selectedGoalIndex.value == 2
                                        ? AppColors.blackColor.withOpacity(0.4)
                                        : AppColors.bottomNavBarColor,
                                textColor: selectedGoalIndex.value == 2
                                    ? AppColors.whiteColor
                                    : AppColors.blackColor,
                              ),
                              SizedBox(
                                height: mediaQuerySize.height * 0.02,
                              ),
                            ],
                          )
                        : pageIndex.value == 2
                            ? Column(
                                children: [
                                  SizedBox(
                                    height: mediaQuerySize.height * 0.04,
                                  ),
                                  CustomButton(
                                    isTitleCenter: false,
                                    onTap: () {
                                      selectedLevelIndex.value = 0;
                                    },
                                    name: 'Begginer',
                                    color:
                                        themeController.selectedTheme.value ==
                                                ThemeMode.dark
                                            ? selectedLevelIndex.value == 0
                                                ? AppColors.whiteColor
                                                    .withOpacity(0.1)
                                                : AppColors.bottomNavBarColor
                                            : selectedLevelIndex.value == 0
                                                ? AppColors.blackColor
                                                    .withOpacity(0.4)
                                                : AppColors.bottomNavBarColor,
                                    textColor: selectedLevelIndex.value == 0
                                        ? AppColors.whiteColor
                                        : AppColors.blackColor,
                                  ),
                                  SizedBox(
                                    height: mediaQuerySize.height * 0.02,
                                  ),
                                  CustomButton(
                                    isTitleCenter: false,
                                    onTap: () {
                                      selectedLevelIndex.value = 1;
                                    },
                                    name: 'Intermediate',
                                    color:
                                        themeController.selectedTheme.value ==
                                                ThemeMode.dark
                                            ? selectedLevelIndex.value == 1
                                                ? AppColors.whiteColor
                                                    .withOpacity(0.1)
                                                : AppColors.bottomNavBarColor
                                            : selectedLevelIndex.value == 1
                                                ? AppColors.blackColor
                                                    .withOpacity(0.4)
                                                : AppColors.bottomNavBarColor,
                                    textColor: selectedLevelIndex.value == 1
                                        ? AppColors.whiteColor
                                        : AppColors.blackColor,
                                  ),
                                  SizedBox(
                                    height: mediaQuerySize.height * 0.02,
                                  ),
                                  CustomButton(
                                    isTitleCenter: false,
                                    onTap: () {
                                      selectedLevelIndex.value = 2;
                                    },
                                    name: 'Advanced',
                                    color:
                                        themeController.selectedTheme.value ==
                                                ThemeMode.dark
                                            ? selectedLevelIndex.value == 2
                                                ? AppColors.whiteColor
                                                    .withOpacity(0.1)
                                                : AppColors.bottomNavBarColor
                                            : selectedLevelIndex.value == 2
                                                ? AppColors.blackColor
                                                    .withOpacity(0.4)
                                                : AppColors.bottomNavBarColor,
                                    textColor: selectedLevelIndex.value == 2
                                        ? AppColors.whiteColor
                                        : AppColors.blackColor,
                                  ),
                                  SizedBox(
                                    height: mediaQuerySize.height * 0.02,
                                  ),
                                ],
                              )
                            : pageIndex.value == 3
                                ? Padding(
                                    padding: EdgeInsets.symmetric(
                                        vertical: mediaQuerySize.height * 0.04),
                                    child: Column(
                                      children: [
                                        Container(
                                          height: 200,
                                          child:
                                              ListWheelScrollView.useDelegate(
                                            itemExtent:
                                                50, // Height of each item
                                            perspective:
                                                0.002, // Adjust the 3D effect
                                            physics:
                                                const FixedExtentScrollPhysics(),
                                            onSelectedItemChanged: (index) {
                                              selectedYear.value = years[index];
                                            },
                                            childDelegate:
                                                ListWheelChildBuilderDelegate(
                                              builder: (context, index) {
                                                if (index < 0 ||
                                                    index >= years.length)
                                                  return null;
                                                return Center(
                                                  child: Container(
                                                    width:
                                                        mediaQuerySize.width *
                                                            0.2,
                                                    alignment: Alignment.center,
                                                    decoration: BoxDecoration(
                                                      color: selectedYear ==
                                                              years[index]
                                                          ? Colors.grey[300]
                                                          : Colors.transparent,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                    ),
                                                    child: Text(
                                                      years[index].toString(),
                                                      style: TextStyle(
                                                        fontSize: 24,
                                                        color: selectedYear ==
                                                                years[index]
                                                            ? Colors.blue
                                                            : themeController
                                                                        .selectedTheme
                                                                        .value ==
                                                                    ThemeMode
                                                                        .dark
                                                                ? AppColors
                                                                    .whiteColor
                                                                : AppColors
                                                                    .blackColor,
                                                        fontWeight:
                                                            selectedYear ==
                                                                    years[index]
                                                                ? FontWeight
                                                                    .bold
                                                                : FontWeight
                                                                    .normal,
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              },
                                              childCount: years.length,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: mediaQuerySize.height * 0.02,
                                        ),
                                        Text(
                                            "Your age is:  ${DateTime.now().year - selectedYear.value.toInt()}")
                                      ],
                                    ),
                                  )
                                : pageIndex.value == 4
                                    ? SizedBox(
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Container(
                                              width:
                                                  mediaQuerySize.width * 0.25,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(20),
                                                  border: Border.all(
                                                      color: AppColors
                                                          .primaryColor)),
                                              child: Padding(
                                                padding: EdgeInsets.all(1.0),
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                        child: GestureDetector(
                                                      onTap: () {
                                                        isCm.value =
                                                            !isCm.value;
                                                        feetController.clear();
                                                        inchController.clear();
                                                        print(
                                                            "feet value= ${feetController.text}, inch value: ${inchController.text}, cm value: ${cmController.text}");
                                                      },
                                                      child: Container(
                                                          padding: const EdgeInsets
                                                              .symmetric(
                                                              vertical: 10),
                                                          decoration: BoxDecoration(
                                                              color: isCm.value
                                                                  ? AppColors
                                                                      .primaryColor
                                                                  : AppColors
                                                                      .whiteColor,
                                                              borderRadius: BorderRadius.only(
                                                                  topLeft: Radius
                                                                      .circular(
                                                                          20),
                                                                  bottomLeft: Radius
                                                                      .circular(
                                                                          20))),
                                                          child: Center(
                                                              child: Text(
                                                            'cm',
                                                            style: TextStyle(
                                                                color: isCm
                                                                        .value
                                                                    ? AppColors
                                                                        .whiteColor
                                                                    : AppColors
                                                                        .blackColor),
                                                          ))),
                                                    )),
                                                    Expanded(
                                                        child: GestureDetector(
                                                      onTap: () {
                                                        isCm.value =
                                                            !isCm.value;
                                                        feetController.clear();
                                                        print(
                                                            "feet value= ${feetController.text}, inch value: ${inchController.text}, cm value: ${cmController.text}");
                                                      },
                                                      child: Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                vertical: 10),
                                                        decoration: BoxDecoration(
                                                            color: !isCm.value
                                                                ? AppColors
                                                                    .primaryColor
                                                                : AppColors
                                                                    .whiteColor,
                                                            borderRadius: BorderRadius.only(
                                                                topRight: Radius
                                                                    .circular(
                                                                        20),
                                                                bottomRight: Radius
                                                                    .circular(
                                                                        20))),
                                                        child: Center(
                                                          child: Text(
                                                            'ft',
                                                            style: TextStyle(
                                                                color: !isCm
                                                                        .value
                                                                    ? AppColors
                                                                        .whiteColor
                                                                    : AppColors
                                                                        .blackColor),
                                                          ),
                                                        ),
                                                      ),
                                                    ))
                                                  ],
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              height:
                                                  mediaQuerySize.height * 0.03,
                                            ),
                                            !isCm.value
                                                ? Container(
                                                    width:
                                                        mediaQuerySize.width *
                                                            0.5,
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 20,
                                                            vertical: 10),
                                                    decoration: BoxDecoration(
                                                      color:
                                                          Colors.grey.shade200,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              30),
                                                    ),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        SizedBox(
                                                          width: 30,
                                                          child: TextFormField(
                                                            controller:
                                                                feetController,
                                                            keyboardType:
                                                                TextInputType
                                                                    .number,
                                                            textAlign: TextAlign
                                                                .center,
                                                            decoration:
                                                                InputDecoration(
                                                              border:
                                                                  InputBorder
                                                                      .none,
                                                            ),
                                                            style: TextStyle(
                                                                fontSize: 24,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                color: AppColors
                                                                    .blackColor),
                                                          ),
                                                        ),
                                                        SizedBox(width: 5),
                                                        Text(
                                                          'ft',
                                                          style: TextStyle(
                                                              fontSize: 16,
                                                              color: AppColors
                                                                  .blackColor),
                                                        ),
                                                        SizedBox(width: 20),
                                                        SizedBox(
                                                          width: 30,
                                                          child: TextFormField(
                                                            controller:
                                                                inchController,
                                                            keyboardType:
                                                                TextInputType
                                                                    .number,
                                                            textAlign: TextAlign
                                                                .center,
                                                            decoration:
                                                                InputDecoration(
                                                              border:
                                                                  InputBorder
                                                                      .none,
                                                            ),
                                                            style: TextStyle(
                                                                fontSize: 24,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                color: AppColors
                                                                    .blackColor),
                                                          ),
                                                        ),
                                                        SizedBox(width: 5),
                                                        Text(
                                                          'in',
                                                          style: TextStyle(
                                                              fontSize: 16,
                                                              color: AppColors
                                                                  .blackColor),
                                                        ),
                                                      ],
                                                    ),
                                                  )
                                                : Container(
                                                    width:
                                                        mediaQuerySize.width *
                                                            0.4,
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 20,
                                                            vertical: 10),
                                                    decoration: BoxDecoration(
                                                      color:
                                                          Colors.grey.shade200,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              30),
                                                    ),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        SizedBox(
                                                          width: 45,
                                                          child: TextFormField(
                                                            controller:
                                                                cmController,
                                                            keyboardType:
                                                                TextInputType
                                                                    .number,
                                                            textAlign: TextAlign
                                                                .center,
                                                            decoration:
                                                                InputDecoration(
                                                              border:
                                                                  InputBorder
                                                                      .none,
                                                            ),
                                                            style: TextStyle(
                                                                fontSize: 24,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                color: AppColors
                                                                    .blackColor),
                                                          ),
                                                        ),
                                                        SizedBox(width: 5),
                                                        Text(
                                                          'cm',
                                                          style: TextStyle(
                                                              fontSize: 16,
                                                              color: AppColors
                                                                  .blackColor),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                            SizedBox(
                                              height:
                                                  mediaQuerySize.height * 0.02,
                                            )
                                          ],
                                        ),
                                      )
                                    : pageIndex.value == 5
                                        ? SizedBox(
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Container(
                                                  width: mediaQuerySize.width *
                                                      0.25,
                                                  decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              20),
                                                      border: Border.all(
                                                          color: AppColors
                                                              .primaryColor)),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsets.all(1.0),
                                                    child: Row(
                                                      children: [
                                                        Expanded(
                                                            child:
                                                                GestureDetector(
                                                          onTap: () {
                                                            isKg.value =
                                                                !isKg.value;
                                                            lbsController
                                                                .clear();
                                                            print(
                                                                'kg value: ${kgController.text}, lbs value: ${lbsController.text}');
                                                          },
                                                          child: Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      vertical:
                                                                          10),
                                                              decoration: BoxDecoration(
                                                                  color: isKg
                                                                          .value
                                                                      ? AppColors
                                                                          .primaryColor
                                                                      : AppColors
                                                                          .whiteColor,
                                                                  borderRadius: BorderRadius.only(
                                                                      topLeft: Radius
                                                                          .circular(
                                                                              20),
                                                                      bottomLeft:
                                                                          Radius.circular(
                                                                              20))),
                                                              child: Center(
                                                                  child: Text(
                                                                'kg',
                                                                style: TextStyle(
                                                                    color: isKg
                                                                            .value
                                                                        ? AppColors
                                                                            .whiteColor
                                                                        : AppColors
                                                                            .blackColor),
                                                              ))),
                                                        )),
                                                        Expanded(
                                                            child:
                                                                GestureDetector(
                                                          onTap: () {
                                                            isKg.value =
                                                                !isKg.value;
                                                          },
                                                          child: Container(
                                                            padding:
                                                                const EdgeInsets
                                                                    .symmetric(
                                                                    vertical:
                                                                        10),
                                                            decoration: BoxDecoration(
                                                                color: !isKg
                                                                        .value
                                                                    ? AppColors
                                                                        .primaryColor
                                                                    : AppColors
                                                                        .whiteColor,
                                                                borderRadius: BorderRadius.only(
                                                                    topRight: Radius
                                                                        .circular(
                                                                            20),
                                                                    bottomRight:
                                                                        Radius.circular(
                                                                            20))),
                                                            child: Center(
                                                              child: Text(
                                                                'lbs',
                                                                style: TextStyle(
                                                                    color: !isKg.value
                                                                        ? AppColors
                                                                            .whiteColor
                                                                        : AppColors
                                                                            .blackColor),
                                                              ),
                                                            ),
                                                          ),
                                                        ))
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  height:
                                                      mediaQuerySize.height *
                                                          0.03,
                                                ),
                                                isKg.value
                                                    ? Container(
                                                        width: mediaQuerySize
                                                                .width *
                                                            0.4,
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal: 20,
                                                                vertical: 10),
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors
                                                              .grey.shade200,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(30),
                                                        ),
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            SizedBox(
                                                              width: 45,
                                                              child:
                                                                  TextFormField(
                                                                controller:
                                                                    kgController,
                                                                keyboardType:
                                                                    TextInputType
                                                                        .number,
                                                                textAlign:
                                                                    TextAlign
                                                                        .center,
                                                                decoration:
                                                                    InputDecoration(
                                                                  border:
                                                                      InputBorder
                                                                          .none,
                                                                ),
                                                                style: TextStyle(
                                                                    fontSize:
                                                                        24,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                    color: AppColors
                                                                        .blackColor),
                                                              ),
                                                            ),
                                                            SizedBox(width: 5),
                                                            Text(
                                                              'kg',
                                                              style: TextStyle(
                                                                  fontSize: 16,
                                                                  color: AppColors
                                                                      .blackColor),
                                                            ),
                                                          ],
                                                        ),
                                                      )
                                                    : Container(
                                                        width: mediaQuerySize
                                                                .width *
                                                            0.4,
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal: 20,
                                                                vertical: 10),
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors
                                                              .grey.shade200,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(30),
                                                        ),
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            SizedBox(
                                                              width: 45,
                                                              child:
                                                                  TextFormField(
                                                                controller:
                                                                    lbsController,
                                                                keyboardType:
                                                                    TextInputType
                                                                        .number,
                                                                textAlign:
                                                                    TextAlign
                                                                        .center,
                                                                decoration:
                                                                    InputDecoration(
                                                                  border:
                                                                      InputBorder
                                                                          .none,
                                                                ),
                                                                style: TextStyle(
                                                                    fontSize:
                                                                        24,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .bold,
                                                                    color: AppColors
                                                                        .blackColor),
                                                              ),
                                                            ),
                                                            SizedBox(width: 5),
                                                            Text(
                                                              'lbs',
                                                              style: TextStyle(
                                                                  fontSize: 16,
                                                                  color: AppColors
                                                                      .blackColor),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                SizedBox(
                                                  height:
                                                      mediaQuerySize.height *
                                                          0.02,
                                                )
                                              ],
                                            ),
                                          )
                                        : SizedBox(),
                Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: mediaQuerySize.width * 0.25),
                  child: Obx(() {
                    return CustomButton(
                      isLoading: authControllers.isLoadingSignup.value,
                      textColor: AppColors.whiteColor,
                      color:
                          themeController.selectedTheme.value == ThemeMode.light
                              ? AppColors.blackColor.withOpacity(0.4)
                              : AppColors.whiteColor.withOpacity(0.1),
                      name: pageIndex.value == 5 ? "Create Account" : 'Next',
                      onTap: () {
                        if (pageIndex.value == 5) {
                          authControllers
                              .registerUser(
                                  context: context,
                                  email: widget.email,
                                  password: widget.password,
                                  fullName: widget.fullName,
                                  phone: widget.phoneNumber,
                                  gender: selectedGenderIndex.value == 0
                                      ? 'Male'
                                      : "Female",
                                  goal: selectedGoalIndex.value == 0
                                      ? "Lose Fat"
                                      : selectedGoalIndex.value == 1
                                          ? "Stay Fit"
                                          : "Stay Healthy",
                                  fitnessLevel: selectedLevelIndex.value == 0
                                      ? "Begginer"
                                      : selectedLevelIndex.value == 1
                                          ? "Intermediate"
                                          : "Advanced",
                                  age: selectedYear.value.toString(),
                                  cm: cmController.text,
                                  feet: feetController.text,
                                  inches: inchController.text,
                                  lbs: lbsController.text,
                                  kg: kgController.text)
                              .then(
                            (value) {
                              if (value == true) {
                                Get.offAll(() => RegisterSuccessfull());
                              }
                            },
                          );
                        } else {
                          pageIndex.value = pageIndex.value + 1;
                        }
                      },
                    );
                  }),
                )
              ],
            ),
          );
        }),
      ),
    );
  }
}
