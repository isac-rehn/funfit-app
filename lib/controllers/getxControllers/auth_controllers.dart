// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:funfit_app/controllers/utils/snackbar.dart';
// import 'package:get/get.dart';
// import 'package:google_sign_in/google_sign_in.dart';

// class AuthControllers extends GetxController {
//   FirebaseAuth firebaseInstance = FirebaseAuth.instance;
//   FirebaseFirestore fireStore = FirebaseFirestore.instance;
//   var isPasswordVisible = false.obs;
//   RxString fullName = ''.obs;
//   RxString email = ''.obs;
//   RxString uId = ''.obs;

//   var isChecked = false.obs;
//   RxBool isLoadingSignup = false.obs;
//   RxBool isLoadingLogin = false.obs;
//   RxBool isLoadingResetPassword = false.obs;

//   void toggleChecked() {
//     isChecked.value = !isChecked.value;
//   }

//   void togglePasswordVisibility() {
//     isPasswordVisible.value = !isPasswordVisible.value;
//   }

//   Future<bool> signUpwithEmailandPassword(
//       {required String email,
//       required String password,
//       required String collectionName,
//       required String fullName,
//       required String phoneNumber,
//       required String gender,
//       required String goal,
//       required String fitnessLevel,
//       required String age,
//       required String cm,
//       required String feet,
//       required String inches,
//       required String lbs,
//       required String kg}) async {
//     try {
//       isLoadingSignup.value = true;
//       password.isEmpty
//           ? await fireStore.collection(collectionName).doc(uId.value).set({
//               'fullName': fullName,
//               'email': email,
//               'password': password,
//               'phoneNumber': phoneNumber,
//               "gender": gender,
//               "goal": goal,
//               "fitnessLevel": fitnessLevel,
//               "age": age,
//               "cm": cm,
//               "feet": feet,
//               "inches": inches,
//               "lbs": lbs,
//               "kg": kg,
//               'userCreated': DateTime.now(),
//               'userId': firebaseInstance.currentUser!.uid
//             }).then(
//               (value) {
//                 return showSuccessSnackbar("Signed up Sucessfully");
//               },
//             )
//           : await firebaseInstance
//               .createUserWithEmailAndPassword(email: email, password: password)
//               .then((value) async {
//               await fireStore
//                   .collection(collectionName)
//                   .doc(firebaseInstance.currentUser!.uid)
//                   .set({
//                 'fullName': fullName,
//                 'email': email,
//                 'password': password,
//                 'phoneNumber': phoneNumber,
//                 "gender": gender,
//                 "goal": goal,
//                 "fitnessLevel": fitnessLevel,
//                 "age": age,
//                 "cm": cm,
//                 "feet": feet,
//                 "inches": inches,
//                 "lbs": lbs,
//                 "kg": kg,
//                 'userCreated': DateTime.now(),
//                 'userId': firebaseInstance.currentUser!.uid
//               }).then(
//                 (value) {
//                   return showSuccessSnackbar("Signed up Sucessfully");
//                 },
//               );
//             });
//       isLoadingSignup.value = false;
//       return true;
//     } catch (e) {
//       showErrorSnackbar(e.toString());
//       print(e);
//       isLoadingSignup.value = false;
//       return false;
//     }
//   }

//   Future<bool> signInWithEmailAndPassword({
//     required String email,
//     required String password,
//   }) async {
//     try {
//       isLoadingLogin.value = true;
//       await firebaseInstance
//           .signInWithEmailAndPassword(email: email, password: password)
//           .then(
//         (value) {
//           return showSuccessSnackbar("Logged in Sucessfully");
//         },
//       );
//       isLoadingLogin.value = false;
//       return true;
//     } catch (e) {
//       print(e);
//       showErrorSnackbar(e.toString());
//       isLoadingLogin.value = false;
//       return false;
//     }
//   }

//   Future<bool> resetPassword({
//     required String email,
//   }) async {
//     try {
//       isLoadingResetPassword.value = true;
//       await firebaseInstance
//           .sendPasswordResetEmail(
//         email: email,
//       )
//           .then(
//         (value) {
//           return showSuccessSnackbar("Email sent sucessfully");
//         },
//       );
//       isLoadingResetPassword.value = false;
//       return true;
//     } catch (e) {
//       print(e);
//       showErrorSnackbar(e.toString());
//       isLoadingResetPassword.value = false;
//       return false;
//     }
//   }

//   Future<String> signInWithGoogle() async {
//     try {
//       final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
//       if (googleUser == null) return ''; // User canceled sign-in

//       final GoogleSignInAuthentication googleAuth =
//           await googleUser.authentication;

//       final AuthCredential googleCredential = GoogleAuthProvider.credential(
//         accessToken: googleAuth.accessToken,
//         idToken: googleAuth.idToken,
//       );

//       final UserCredential userCredential =
//           await FirebaseAuth.instance.signInWithCredential(googleCredential);

//       final User? user = userCredential.user;
//       if (user == null) return '';

//       // Check if the email already exists in Firestore
//       fullName.value = user.displayName!;
//       email.value = user.email!;
//       uId.value = user.uid;
//       bool userExists = await checkUserExistsByEmail(user.email!);
//       Get.snackbar("Success", "Signed in as ${user.displayName}");

//       if (!userExists) {
//         return 'not';
//       } else {
//         return 'yes';
//       }
//     } catch (e) {
//       Get.snackbar("Error", e.toString());
//       print(e.toString());
//       return '';
//     }
//   }

//   Future<void> signOut() async {
//     await firebaseInstance.signOut();
//     await GoogleSignIn().signOut();
//     Get.snackbar("Success", "Signed out successfully");
//   }

//   Future<bool> checkUserExistsByEmail(String email) async {
//     final QuerySnapshot query = await FirebaseFirestore.instance
//         .collection('users')
//         .where('email', isEqualTo: email)
//         .limit(1)
//         .get();

//     return query.docs.isNotEmpty; // Returns true if user exists
//   }
// }

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:funfit_app/controllers/utils/baseurl_constants.dart';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;

class AuthControllers extends GetxController {
  RxBool isLoadingSignup = false.obs;
  var isLoadingLogin = false.obs;
  var isPasswordVisible = false.obs;
  var isConfirmPasswordVisible = false.obs;
  RxBool isLoadingResetPassword = false.obs;

  // var dbConnectionStringLogin = 'http://127.0.0.1:8000/api/login';
  var dbConnectionStringLogin = ApiConstants.loginUrl;
  // var dbConnectionStringRegister = 'http://127.0.0.1:8000/api/register';
  var dbConnectionStringRegister = ApiConstants.registerUrl;
  var dbConnectionStringSendOtp = ApiConstants.sendOtpUrl;
  var dbConnectionStringUpdatePassword = ApiConstants.updatePasswordUrl;
  var dbConnectionStringValidateOtp = ApiConstants.validateOtpUrl;

// Google Sign-In
  final GoogleSignIn googleSignIn = GoogleSignIn();

  RxString fullName = ''.obs;
  final _storage = GetStorage();

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  Future<bool> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    isLoadingLogin.value = true;

    final url = Uri.parse(dbConnectionStringLogin);

    try {
      final response = await http.post(
        url,
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      isLoadingLogin.value = false;

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data['success'] == true) {
          final token = data['token'];
          final user = data['user'];

          // Store the token and user ID in local storage
          _storage.write('token', token);
          _storage.write('user_id', user['id']);
          _storage.write('name', user['name']);
          _storage.write('user_name', user['user_name']);
          _storage.write('bio', user['bio']);
          _storage.write('profile_image', user['media']);

          print("Login successful. Token: $token");
          print("User: $user");

          return true;
        } else {
          Get.snackbar("Login Failed", data['message'] ?? "Unknown error");
          return false;
        }
      } else {
        final error = jsonDecode(response.body);
        Get.snackbar("Login Error", error['message'] ?? "Something went wrong");
        return false;
      }
    } catch (e) {
      isLoadingLogin.value = false;
      print("Login Exception: $e");
      Get.snackbar("Exception", e.toString());
      return false;
    }
  }

  Future<bool> registerUser({
    required String fullName,
    required String email,
    required String phone,
    required String password,
    required BuildContext context,
    required String gender,
    required String goal,
    required String fitnessLevel,
    required String age,
    required String cm,
    required String kg,
    required String lbs,
    required String feet,
    required String inches,
  }) async {
    isLoadingLogin.value = true;
    final url = Uri.parse(dbConnectionStringRegister); // Replace with your API

    try {
      isLoadingSignup.value = true;
      final response = await http.post(
        url,
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'name': fullName,
          'email': email,
          'phone': phone,
          'password': password,
          'password_confirmation': password,
          'height': feet,
          'weight': kg,
          'fitness_level': fitnessLevel,
          'goal': goal,
          'date_of_birth': '1998-10-12',
          'gender': gender,
          'country': 'Pakistan',
          'fcm_token': 'DHHCwhdcbxjkcbEWUICBcbadsuicvyqew',
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        print('responase is : 200');
        if (data['success'] == true) {
          Get.snackbar("Success", "User registered successfully");
        } else {
          Get.snackbar("Error", data['message'] ?? "Something went wrong");
        }
        isLoadingSignup.value = false;

        return true;
      } else {
        print('responase is : other ${response.statusCode}');

        final error = jsonDecode(response.body);
        Get.snackbar("Register Error", error['message'] ?? "Invalid request");
        isLoadingSignup.value = false;

        return false;
      }
    } catch (e) {
      print('responase is : other ');

      isLoadingLogin.value = false;
      Get.snackbar("Exception", e.toString());
      isLoadingSignup.value = false;
      print(e);

      return false;
    }
  }

  Future<String?> resetPassword({required String email}) async {
    isLoadingResetPassword.value = true;

    // final url = Uri.parse('http://127.0.0.1:8000/api/send_otp');
    final url = Uri.parse(dbConnectionStringSendOtp);

    try {
      final response = await http.post(
        url,
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({'email': email}),
      );

      isLoadingResetPassword.value = false;

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        Get.snackbar("Success", data['message'] ?? "OTP sent");
        return data['token']; // return the token
      } else {
        final error = jsonDecode(response.body);
        Get.snackbar("Error", error['message'] ?? "Failed to send OTP");
        return null;
      }
    } catch (e) {
      isLoadingResetPassword.value = false;
      Get.snackbar("Exception", e.toString());
      return null;
    }
  }

  Future<bool> verifyOtp({
    required String email,
    required String otp,
    required String token,
  }) async {
    // final url = Uri.parse('http://127.0.0.1:8000/api/validate_otp');
    final url = Uri.parse(dbConnectionStringValidateOtp);

    try {
      final response = await http.post(
        url,
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'email': email,
          'otp': otp,
          'token': token,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        Get.snackbar("Success", data['message'] ?? "OTP verified");
        return true;
      } else {
        final error = jsonDecode(response.body);
        Get.snackbar("Error", error['message'] ?? "Invalid OTP");
        return false;
      }
    } catch (e) {
      Get.snackbar("Exception", e.toString());
      return false;
    }
  }

  Future<bool> setNewPassword({
    required String email,
    required String token,
    required String newPassword,
  }) async {
    isLoadingResetPassword.value = true;
    // final url = Uri.parse('http://127.0.0.1:8000/api/update_password');
    final url = Uri.parse(dbConnectionStringUpdatePassword);

    try {
      final response = await http.post(
        url,
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'email': email,
          'token': token,
          'password': newPassword,
        }),
      );

      isLoadingResetPassword.value = false;

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        Get.snackbar("Success", data['message'] ?? "Password reset successful");
        return true;
      } else {
        final error = jsonDecode(response.body);
        Get.snackbar("Error", error['message'] ?? "Failed to reset password");
        return false;
      }
    } catch (e) {
      isLoadingResetPassword.value = false;
      Get.snackbar("Exception", e.toString());
      return false;
    }
  }

  // Soclal Media Login

  Future<void> loginWithGoogle() async {
    final GoogleSignIn googleSignIn = GoogleSignIn(
      clientId:
          '24986264902-2upfiu7dhgbqqotmnhpcmmeo8d6pvoja.apps.googleusercontent.com',
      scopes: ['email'],
    );

    try {
      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

      if (googleUser == null) {
        print('Google login aborted');
        return;
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final idToken = googleAuth.idToken;

      final response = await http.post(
        Uri.parse('http:/// 192.168.1.5:8000/auth/google'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'token': idToken}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final user = data['user'];
        final token = data['token'];

        _storage.write('token', token);
        _storage.write('user_id', user['id']);
        _storage.write('name', user['name']);
        _storage.write('user_name', user['user_name']);
        _storage.write('bio', user['bio']);
        _storage.write('profile_image', user['media']);

        print('Google login successful');
        Get.snackbar("Success", "Logged in via Google");
      } else {
        print('Google login failed');
        final error = jsonDecode(response.body);
        Get.snackbar("Login Error", error['message'] ?? "Google login failed");
      }
    } catch (e) {
      print('Google Login Exception: $e');
      Get.snackbar("Exception", e.toString());
    }
  }

  // Future<void> signInWithGoogle() async {
  //   try {
  //     final account = await googleSignIn.signIn();
  //     final auth = await account?.authentication;

  //     final idToken = auth?.idToken;

  //     if (idToken != null) {
  //       final response = await http.post(
  //         Uri.parse('https://192.168.18.179:8000/auth/google'),
  //         body: {
  //           'provider': 'google',
  //           'id_token': idToken,
  //         },
  //       );
  //       if (response.statusCode == 200) {
  //         final data = jsonDecode(response.body);
  //         final user = data['user'];
  //         final token = data['token'];

  //         _storage.write('token', token);
  //         _storage.write('user_id', user['id']);
  //         _storage.write('name', user['name']);
  //         _storage.write('user_name', user['user_name']);
  //         _storage.write('bio', user['bio']);
  //         _storage.write('profile_image', user['media']);

  //         print("Google Sign-In successful. Token: $token");
  //         Get.snackbar("Success", "Logged in via Google");
  //       } else {
  //         print(
  //             "Google Sign-In failed with status code: ${response.statusCode}");
  //         Get.snackbar("Login Error", "Failed to log in with Google");
  //       }
  //       print("API response: ${response.body}");
  //     }
  //   } catch (e) {
  //     print("Google Sign-In failed: $e");
  //   }
  // }

  Future<void> loginWithFacebook() async {
    try {
      final result = await FacebookAuth.instance.login();

      if (result.status == LoginStatus.success) {
        final accessToken = result.accessToken!.tokenString;

        final response = await http.post(
          Uri.parse(
              'http://192.168.18.179:8000/api/auth/facebook'), // Replace with your actual Facebook auth endpoint
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'token': accessToken}),
        );

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          final user = data['user'];
          final token = data['token'];

          _storage.write('token', token);
          _storage.write('user_id', user['id']);
          _storage.write('name', user['name']);
          _storage.write('user_name', user['user_name']);
          _storage.write('bio', user['bio']);
          _storage.write('profile_image', user['media']);

          print('Facebook login successful');
          Get.snackbar("Success", "Logged in via Facebook");
        } else {
          print('Facebook login failed');
          final error = jsonDecode(response.body);
          Get.snackbar(
              "Login Error", error['message'] ?? "Facebook login failed");
        }
      } else {
        print('Login canceled or error: ${result.message}');
      }
    } catch (e) {
      print('Facebook Login Exception: $e');
      Get.snackbar("Exception", e.toString());
    }
  }
}
