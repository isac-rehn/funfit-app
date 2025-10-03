import 'package:funfit_app/controllers/utils/models/post_data_model.dart';

List<Post> dummyPosts = [
  // Post with comments
  Post(
    id: "1",
    username: "Maude Hall",
    profileImage: "assets/images/profile.png",
    time: "14 min",
    content:
        "Hey! My body weight is increasing. I'm gaining weight and want some suggestions.",
    comments: [
      Comment(
        id: "1",
        username: "Dianne Russell",
        profileImage: "assets/images/profile_2.png",
        time: "24 min",
        content:
            "Sure! First, can you tell me about your daily routine and eating habits? That will help me suggest something suitable.",
      ),
      Comment(
        id: "2",
        username: "Esther Howard",
        profileImage: "assets/images/profile.png",
        time: "26 min",
        content:
            "I mostly sit all day due to work, and my diet includes a lot of carbs and snacks.",
      ),
      Comment(
        id: "3",
        username: "Esther Howard",
        profileImage: "assets/images/profile.png",
        time: "26 min",
        content:
            "I mostly sit all day due to work, and my diet includes a lot of carbs and snacks.",
      ),
      Comment(
        id: "4",
        username: "Esther Howard",
        profileImage: "assets/images/profile.png",
        time: "26 min",
        content:
            "I mostly sit all day due to work, and my diet includes a lot of carbs and snacks.",
      ),
      Comment(
        id: "5",
        username: "Esther Howard",
        profileImage: "assets/images/profile.png",
        time: "26 min",
        content:
            "I mostly sit all day due to work, and my diet includes a lot of carbs and snacks.",
      ),
    ],
  ),

  // Another post with comments
  Post(
    id: "2",
    username: "Maude Hall",
    profileImage: "assets/images/profile.png",
    time: "14 min",
    content:
        "Hey! My body weight is increasing. I'm gaining weight and want some suggestions.",
    comments: [
      Comment(
        id: "1",
        username: "Dianne Russell",
        profileImage: "assets/images/profile_2.png",
        time: "24 min",
        content:
            "Sure! First, can you tell me about your daily routine and eating habits? That will help me suggest something suitable.",
      ),
      Comment(
        id: "2",
        username: "Dianne Russell",
        profileImage: "assets/images/profile_2.png",
        time: "24 min",
        content:
            "Sure! First, can you tell me about your daily routine and eating habits? That will help me suggest something suitable.",
      ),
      Comment(
        id: "3",
        username: "Dianne Russell",
        profileImage: "assets/images/profile_2.png",
        time: "24 min",
        content:
            "Sure! First, can you tell me about your daily routine and eating habits? That will help me suggest something suitable.",
      ),
      Comment(
        id: "4",
        username: "Dianne Russell",
        profileImage: "assets/images/profile_2.png",
        time: "24 min",
        content:
            "Sure! First, can you tell me about your daily routine and eating habits? That will help me suggest something suitable.",
      ),
      Comment(
        id: "5",
        username: "Dianne Russell",
        profileImage: "assets/images/profile_2.png",
        time: "24 min",
        content:
            "Sure! First, can you tell me about your daily routine and eating habits? That will help me suggest something suitable.",
      ),
    ],
  ),

  // Post without comments
  Post(
    id: "3",
    username: "John Doe",
    profileImage: "assets/images/profile.png",
    time: "10 min",
    content: "Just completed my first 5K run! Feeling great! 🎉",
    comments: [], // Empty list for posts without comments
  ),
];
