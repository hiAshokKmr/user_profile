





import 'package:flutter/material.dart';
import 'package:user_profile/user_profile_screens/use_profile_constants.dart';
import 'package:user_profile/user_profile_screens/user_profile_subscreens.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  void _navigateToDetail(BuildContext context, String title) {
    // If it's Logout, show a Dialog instead of a screen
    if (title == "Log Out") {
      _showLogoutDialog(context);
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProfileDetailScreen(
          title: title,
          content: _getDetailContent(title),
        ),
      ),
    );
  }

  Widget _getDetailContent(String title) {
    switch (title) {
      case "My Account":
        return const AccountFormView();
      case "Notifications":
        return const NotificationSettingsView();
      case "Settings":
        return const AppSettingsView();
      case "Help Center":
        return const HelpCenterView();
      default:
        return const Center(child: Text("Coming Soon"));
    }
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Log Out"),
        content: const Text("Are you sure you want to log out?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              "Log Out",
              style: TextStyle(color: ProfileConstants.primaryOrange),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ProfileConstants.scaffoldBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            children: [
              const Text(
                "Profile",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: ProfileConstants.greyText,
                ),
              ),
              const SizedBox(height: 20),
              const ProfileHeaderWidget(),
              const SizedBox(height: 20),
              ProfileMenuItem(
                text: "My Account",
                icon: Icons.person_outline,
                onPress: () => _navigateToDetail(context, "My Account"),
              ),
              ProfileMenuItem(
                text: "Notifications",
                icon: Icons.notifications_none,
                onPress: () => _navigateToDetail(context, "Notifications"),
              ),
              ProfileMenuItem(
                text: "Settings",
                icon: Icons.settings_outlined,
                onPress: () => _navigateToDetail(context, "Settings"),
              ),
              ProfileMenuItem(
                text: "Help Center",
                icon: Icons.help_outline,
                onPress: () => _navigateToDetail(context, "Help Center"),
              ),
              ProfileMenuItem(
                text: "Log Out",
                icon: Icons.logout,
                onPress: () => _navigateToDetail(context, "Log Out"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}




class ProfileHeaderWidget extends StatelessWidget {
  const ProfileHeaderWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: 115,
        width: 115,
        child: Stack(
          fit: StackFit.expand,
          clipBehavior: Clip.none,
          children: [
            const CircleAvatar(
              backgroundImage: NetworkImage(ProfileConstants.profileImageUrl),
            ),
            Positioned(
              right: -16,
              bottom: 0,
              child: Container(
                height: 46,
                width: 46,
                decoration: BoxDecoration(
                  color: ProfileConstants.menuBackground,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: const Icon(
                  Icons.camera_alt_outlined,
                  color: Colors.grey,
                  size: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileMenuItem extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback onPress;
  const ProfileMenuItem({
    super.key,
    required this.text,
    required this.icon,
    required this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: TextButton(
        style: TextButton.styleFrom(
          padding: const EdgeInsets.all(20),
          backgroundColor: ProfileConstants.menuBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        onPressed: onPress,
        child: Row(
          children: [
            Icon(icon, color: ProfileConstants.primaryOrange),
            const SizedBox(width: 20),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(color: ProfileConstants.menuText),
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.black, size: 16),
          ],
        ),
      ),
    );
  }
}


