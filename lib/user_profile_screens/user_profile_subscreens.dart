import 'package:flutter/material.dart';
import 'package:user_profile/user_profile_screens/use_profile_constants.dart';
import 'package:user_profile/user_profile_screens/user_profile_screens.dart';

// ================= REUSABLE DETAIL SCREEN =================

class ProfileDetailScreen extends StatelessWidget {
  final String title;
  final Widget content;

  const ProfileDetailScreen({
    super.key,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ProfileConstants.scaffoldBackground,
      appBar: AppBar(
        title: Text(
          title,
          style: const TextStyle(color: ProfileConstants.greyText),
        ),
        backgroundColor: ProfileConstants.scaffoldBackground,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: content,
    );
  }
}

// ================= REUSABLE DETAIL SCREEN =================

// ================= SUB-SCREEN WIDGETS =================

class AccountFormView extends StatelessWidget {
  const AccountFormView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          const ProfileHeaderWidget(), // Reusing the header!
          const SizedBox(height: 30),
          _buildTextField("Full Name", "John Doe"),
          _buildTextField("Email", "john.doe@example.com"),
          _buildTextField("Phone", "+1 234 567 890"),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: ProfileConstants.primaryOrange,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: () {},
              child: const Text(
                "Save Changes",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(String label, String placeholder) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: TextField(
        decoration: InputDecoration(
          labelText: label,
          hintText: placeholder,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 42,
            vertical: 20,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(28),
            borderSide: const BorderSide(color: ProfileConstants.menuText),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(28),
            borderSide: const BorderSide(color: ProfileConstants.primaryOrange),
          ),
        ),
      ),
    );
  }
}

class NotificationSettingsView extends StatefulWidget {
  const NotificationSettingsView({super.key});

  @override
  State<NotificationSettingsView> createState() =>
      _NotificationSettingsViewState();
}

class _NotificationSettingsViewState extends State<NotificationSettingsView> {
  // Define individual states for each switch
  bool _pushNotifications = true;
  bool _emailNotifications = false;
  bool _smsAlerts = true;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        _buildSwitchTile(
          "Push Notifications",
          _pushNotifications,
          (val) => setState(() => _pushNotifications = val),
        ),
        _buildSwitchTile(
          "Email Notifications",
          _emailNotifications,
          (val) => setState(() => _emailNotifications = val),
        ),
        _buildSwitchTile(
          "Sms Alerts",
          _smsAlerts,
          (val) => setState(() => _smsAlerts = val),
        ),
      ],
    );
  }

  Widget _buildSwitchTile(
    String title,
    bool val,
    ValueChanged<bool> onChanged,
  ) {
    return SwitchListTile.adaptive(
      // Modern Material 3 Styling using WidgetStateProperty
      thumbColor: WidgetStateProperty.resolveWith<Color?>((states) {
        if (states.contains(WidgetState.selected)) {
          return ProfileConstants.primaryOrange;
        }
        return null;
      }),
      trackColor: WidgetStateProperty.resolveWith<Color?>((states) {
        if (states.contains(WidgetState.selected)) {
          return ProfileConstants.primaryOrange.withAlpha(120);
        }
        return null;
      }),
      title: Text(
        title,
        style: const TextStyle(
          color: ProfileConstants.menuText,
          fontWeight: FontWeight.w500,
        ),
      ),
      value: val,
      onChanged: onChanged, // Passes the state change back up
    );
  }
}

class AppSettingsView extends StatelessWidget {
  const AppSettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        ListTile(
          leading: Icon(Icons.language),
          title: Text("Language"),
          trailing: Text("English"),
        ),
        ListTile(
          leading: Icon(Icons.dark_mode_outlined),
          title: Text("Dark Mode"),
          trailing: Icon(Icons.chevron_right),
        ),
        ListTile(
          leading: Icon(Icons.privacy_tip_outlined),
          title: Text("Privacy Policy"),
          trailing: Icon(Icons.chevron_right),
        ),
      ],
    );
  }
}

class HelpCenterView extends StatelessWidget {
  const HelpCenterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const TextField(
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: "Search Help Articles",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(20)),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView(
              children: const [
                ExpansionTile(
                  title: Text("How to change password?"),
                  children: [
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: Text("Go to settings > security..."),
                    ),
                  ],
                ),
                ExpansionTile(
                  title: Text("How to track my order?"),
                  children: [
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: Text(
                        "Click on the 'Orders' icon on the home screen.",
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


// ================= SUB-SCREEN WIDGETS =================