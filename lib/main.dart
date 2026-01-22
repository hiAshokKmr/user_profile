import 'package:flutter/material.dart';
import 'package:user_profile/user_profile_screens/user_profile_screens.dart';


void main() {
  runApp(const ProfileApp());
}

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFFFF7643),
      ),
      home: const UserProfileScreen(),
    );
  }
}

// /// The main Profile Screen container.
// class UserProfileScreen extends StatelessWidget {
//   const UserProfileScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(vertical: 20),
//           child: Column(
//             children: [
//               const Text(
//                 "Profile",
//                 style: TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.grey,
//                 ),
//               ),
//               const SizedBox(height: 20),
//               const ProfileHeaderWidget(),
//               const SizedBox(height: 20),
//               ProfileMenuItem(
//                 text: "My Account",
//                 icon: Icons.person_outline,
//                 onPress: () {},
//               ),
//               ProfileMenuItem(
//                 text: "Notifications",
//                 icon: Icons.notifications_none,
//                 onPress: () {},
//               ),
//               ProfileMenuItem(
//                 text: "Settings",
//                 icon: Icons.help_outline, // Matching the '?' icon in image
//                 onPress: () {},
//               ),
//               ProfileMenuItem(
//                 text: "Help Center",
//                 icon: Icons.help_outline,
//                 onPress: () {},
//               ),
//               ProfileMenuItem(
//                 text: "Log Out",
//                 icon: Icons.logout,
//                 onPress: () {},
//               ),
//             ],
//           ),
//         ),
//       ),
//       bottomNavigationBar: const CustomBottomNavBar(),
//     );
//   }
// }

// /// Widget for the editable Profile Image.
// class ProfileHeaderWidget extends StatelessWidget {
//   const ProfileHeaderWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final String profileImage="https://img.freepik.com/free-vector/blue-circle-with-white-user_78370-4707.jpg?uid=R230251113&ga=GA1.1.1680938526.1723058520&semt=ais_user_personalization&w=740&q=80";
//     return SizedBox(
//       height: 115,
//       width: 115,
//       child: Stack(
//         fit: StackFit.expand,
//         clipBehavior: Clip.none,
//         children: [
//            CircleAvatar(
//             backgroundImage: NetworkImage(profileImage),
//             backgroundColor: Color(0xFFF5F6F9),
//           ),
//           Positioned(
//             right: -16,
//             bottom: 0,
//             child: SizedBox(
//               height: 46,
//               width: 46,
//               child: TextButton(
//                 style: TextButton.styleFrom(
//                   foregroundColor: Colors.grey,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(50),
//                     side: const BorderSide(color: Colors.white, width: 2),
//                   ),
//                   backgroundColor: const Color(0xFFF5F6F9),
//                 ),
//                 onPressed: () {},
//                 child: const Icon(Icons.camera_alt_outlined, size: 20),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// /// Reusable List Item for the profile menu.
// class ProfileMenuItem extends StatelessWidget {
//   const ProfileMenuItem({
//     super.key,
//     required this.text,
//     required this.icon,
//     this.onPress,
//   });

//   final String text;
//   final IconData icon;
//   final VoidCallback? onPress;

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//       child: TextButton(
//         style: TextButton.styleFrom(
//           padding: const EdgeInsets.all(20),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(15),
//           ),
//           backgroundColor: const Color(0xFFF5F6F9),
//         ),
//         onPressed: onPress,
//         child: Row(
//           children: [
//             Icon(icon, color: const Color(0xFFFF7643), size: 22),
//             const SizedBox(width: 20),
//             Expanded(
//               child: Text(
//                 text,
//                 style: const TextStyle(color: Color(0xFF757575), fontSize: 16),
//               ),
//             ),
//             const Icon(Icons.arrow_forward_ios, color: Colors.black, size: 16),
//           ],
//         ),
//       ),
//     );
//   }
// }

// /// Simulated Navigation Bar based on the UI.
// class CustomBottomNavBar extends StatelessWidget {
//   const CustomBottomNavBar({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 14),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: const BorderRadius.only(
//           topLeft: Radius.circular(40),
//           topRight: Radius.circular(40),
//         ),
//         boxShadow: [
//           BoxShadow(
//             offset: const Offset(0, -15),
//             blurRadius: 20,
//             color: const Color(0xFFDADADA).withAlpha(15),
//           ),
//         ],
//       ),
//       child: const Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: [
//           Icon(Icons.storefront_outlined, color: Colors.grey),
//           Icon(Icons.favorite_border, color: Colors.grey),
//           Icon(Icons.chat_bubble_outline, color: Colors.grey),
//           Icon(Icons.person_outline, color: Color(0xFFFF7643)),
//         ],
//       ),
//     );
//   }
// }


