// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'package:funfit_app/controllers/utils/app_colors.dart';
// import 'package:funfit_app/view/widgets/common_appbar.dart';
// import 'package:funfit_app/view/widgets/custom-field.dart';

// class FoodLoggingScreen extends StatelessWidget {
//   const FoodLoggingScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     Size mediaQuerySize = MediaQuery.of(context).size;
//     return Scaffold(
//       body: SafeArea(
//         child: Container(
//           color: AppColors.primaryColor,
//           height: mediaQuerySize.height,
//           width: mediaQuerySize.width,
//           child: Column(
//             children: [
//               SizedBox(
//                 height: mediaQuerySize.height * 0.01,
//               ),
//               Padding(
//                   padding: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.05),
//                   child: CommonAppBar(
//                     title: 'Food Logging',
//                   )),
//               SizedBox(
//                 height: mediaQuerySize.height * 0.03,
//               ),
//               Expanded(
//                   child: Container(
//                 padding: EdgeInsets.symmetric(horizontal: mediaQuerySize.width * 0.06, vertical: mediaQuerySize.height * 0.04),
//                 width: mediaQuerySize.width,
//                 decoration: const BoxDecoration(color: AppColors.whiteColor, borderRadius: BorderRadius.only(topLeft: Radius.circular(25), topRight: Radius.circular(25))),
//                 child: SingleChildScrollView(
//                   child: Column(
//                     children: [
//                       CustomField(
//                         text: 'Meal name',
//                       ),
//                       SizedBox(
//                         height: mediaQuerySize.height * 0.015,
//                       ),
//                       CustomField(
//                         maxLine: 2,
//                         text: 'Portion Sizes',
//                         suffixIcon: Icon(Icons.keyboard_arrow_down),
//                         isSuffixIcon: true,
//                       ),
//                       SizedBox(
//                         height: mediaQuerySize.height * 0.025,
//                       ),
//                       Container(
//                         padding: EdgeInsets.symmetric(vertical: mediaQuerySize.height * 0.015),
//                         width: mediaQuerySize.width,
//                         decoration: BoxDecoration(
//                           color: AppColors.primaryColor,
//                           borderRadius: BorderRadius.circular(15),
//                         ),
//                         child: Column(
//                           children: [
//                             Icon(
//                               Icons.camera_alt,
//                               color: AppColors.whiteColor,
//                             ),
//                             Text(
//                               'Add Photo',
//                               style: TextStyle(color: AppColors.whiteColor, fontWeight: FontWeight.bold, fontSize: 16),
//                             )
//                           ],
//                         ),
//                       ),
//                       SizedBox(
//                         height: mediaQuerySize.height * 0.04,
//                       ),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text(
//                             'Share with',
//                             style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.blackColor, fontSize: 16),
//                           ),
//                           Container(
//                             padding: EdgeInsets.all(8),
//                             decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.greyColor.withOpacity(0.4)),
//                             child: Icon(Icons.public),
//                           )
//                         ],
//                       ),
//                       SizedBox(
//                         height: mediaQuerySize.height * 0.04,
//                       ),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           SizedBox(
//                             height: mediaQuerySize.height * 0.1,
//                             width: mediaQuerySize.width * 0.15,
//                             child: FittedBox(
//                               child: Stack(
//                                 children: [
//                                   CircularProgressIndicator(
//                                     value: 0.8,
//                                     strokeWidth: 5,
//                                     backgroundColor: Colors.grey[300],
//                                     color: AppColors.blackColor,
//                                   ),
//                                   Positioned(
//                                     top: 8,
//                                     left: 9,
//                                     child: Text(
//                                       textAlign: TextAlign.center,
//                                       '-\nCal',
//                                       style: TextStyle(height: 0.8, fontSize: 10),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                           Column(
//                             children: [
//                               Text(
//                                 '0%',
//                                 style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.blackColor.withOpacity(0.7)),
//                               ),
//                               Text(
//                                 '0g',
//                                 style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.blackColor.withOpacity(0.8)),
//                               ),
//                               Text('Carbs')
//                             ],
//                           ),
//                           Column(
//                             children: [
//                               Text(
//                                 '0%',
//                                 style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.blackColor.withOpacity(0.7)),
//                               ),
//                               Text(
//                                 '0g',
//                                 style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.blackColor.withOpacity(0.8)),
//                               ),
//                               Text('Fat')
//                             ],
//                           ),
//                           Column(
//                             children: [
//                               Text(
//                                 '0%',
//                                 style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.blackColor.withOpacity(0.7)),
//                               ),
//                               Text(
//                                 '0g',
//                                 style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.blackColor.withOpacity(0.8)),
//                               ),
//                               Text('Protein')
//                             ],
//                           )
//                         ],
//                       ),
//                       SizedBox(
//                         height: mediaQuerySize.height * 0.015,
//                       ),
//                       Divider(),
//                       SizedBox(
//                         height: mediaQuerySize.height * 0.015,
//                       ),
//                       Align(
//                         alignment: Alignment.centerLeft,
//                         child: Text(
//                           'Percent of Your Daily Goals',
//                           style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.greyColor),
//                         ),
//                       ),
//                       SizedBox(
//                         height: mediaQuerySize.height * 0.02,
//                       ),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Column(
//                             children: [
//                               Text(
//                                 'Calories',
//                                 style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.greyColor),
//                               ),
//                               SizedBox(
//                                 width: mediaQuerySize.width * 0.2,
//                                 child: LinearProgressIndicator(
//                                   color: AppColors.blackColor,
//                                   minHeight: 3,
//                                   value: 0.8,
//                                   backgroundColor: AppColors.greyColor,
//                                 ),
//                               )
//                             ],
//                           ),
//                           Column(
//                             children: [
//                               Text(
//                                 'Carbs',
//                                 style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.greyColor),
//                               ),
//                               SizedBox(
//                                 width: mediaQuerySize.width * 0.2,
//                                 child: LinearProgressIndicator(
//                                   color: AppColors.primaryColor,
//                                   minHeight: 3,
//                                   value: 0.34,
//                                   backgroundColor: AppColors.blackColor,
//                                 ),
//                               )
//                             ],
//                           ),
//                           Column(
//                             children: [
//                               Text(
//                                 'Fat',
//                                 style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.greyColor),
//                               ),
//                               SizedBox(
//                                 width: mediaQuerySize.width * 0.2,
//                                 child: LinearProgressIndicator(
//                                   color: AppColors.primaryColor,
//                                   minHeight: 3,
//                                   value: 0.45,
//                                   backgroundColor: AppColors.blackColor,
//                                 ),
//                               )
//                             ],
//                           ),
//                           Column(
//                             children: [
//                               Text(
//                                 'Protein',
//                                 style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.greyColor),
//                               ),
//                               SizedBox(
//                                 width: mediaQuerySize.width * 0.2,
//                                 child: LinearProgressIndicator(
//                                   color: AppColors.greyColor,
//                                   minHeight: 3,
//                                   value: 0.6,
//                                   backgroundColor: AppColors.blackColor,
//                                 ),
//                               )
//                             ],
//                           )
//                         ],
//                       ),
//                       SizedBox(
//                         height: mediaQuerySize.height * 0.01,
//                       ),
//                       Row(
//                         children: [
//                           Text('0%'),
//                           SizedBox(
//                             width: mediaQuerySize.width * 0.02,
//                           ),
//                           Text('1,970')
//                         ],
//                       )
//                     ],
//                   ),
//                 ),
//               ))
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
