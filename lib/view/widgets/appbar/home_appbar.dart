import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

// ignore: must_be_immutable
class HomeAppbar extends StatefulWidget {
  const HomeAppbar({super.key});

  @override
  State<HomeAppbar> createState() => _HomeAppbarState();
}

class _HomeAppbarState extends State<HomeAppbar> {
  final storage = GetStorage();
  RxString? profileImage = ''.obs;

  @override
  void initState() {
    super.initState();
    profileImage?.value = storage.read("profile_image") ?? '';
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height * 0.1;

    // Determine the current theme mode (light or dark)

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.06,
        vertical: height * 0.1,
      ),
      width: width,
      height: height,
      color: Colors.black,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Welcome to",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: width * 0.04,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Fitness",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: width * 0.05,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Row(
            children: [
              CircleAvatar(
                radius: width * 0.05,
                backgroundColor: Colors.grey[200],
                backgroundImage: NetworkImage(profileImage!.value),
                child: profileImage!.value.isEmpty
                    ? Icon(
                        Icons.person,
                        size: width * 0.1,
                        color: Colors.grey,
                      )
                    : null,
              ),
              SizedBox(width: width * 0.03),
              Stack(
                children: [
                  Icon(
                    Icons.notifications_none,
                    color: Colors.white, // Icon color based on theme
                    size: width * 0.08,
                  ),
                  Positioned(
                    right: 5,
                    top: 3,
                    child: Container(
                      width: width * 0.025,
                      height: width * 0.02,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
