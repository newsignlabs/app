
import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:google_fonts/google_fonts.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Profile & Settings'),
        centerTitle: true,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor.withOpacity(0.8),
        elevation: 0,
        flexibleSpace: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              color: Colors.transparent,
            ),
          ),
        ),
        actions: const [
          SizedBox(width: 48) // To balance the title
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 24),
            _buildProfileHeader(),
            const SizedBox(height: 32),
            _buildSection(
              context,
              'Personal Information',
              [
                _buildTextField('Full Name', 'John Appleseed'),
                _buildTextField('Email Address', 'john.appleseed@email.com'),
                _buildTextField('Phone Number', '+1 (555) 123-4567', hasBorder: false),
                 _buildLinkItem('Change Password'),
              ],
            ),
            const SizedBox(height: 32),
            _buildSection(
              context,
              'Saved Information',
              [
                _buildNavigationItem(Icons.home, 'Saved Addresses'),
                _buildNavigationItem(Icons.credit_card, 'Payment Methods', hasBorder: false),
              ],
            ),
             const SizedBox(height: 32),
            _buildSection(
              context,
              'Settings',
              [
                _buildNavigationItem(Icons.notifications, 'Notifications'),
                _buildNavigationItem(Icons.language, 'Language', value: 'English'),
                _buildNavigationItem(Icons.paid, 'Currency', value: 'USD'),
                _buildNavigationItem(Icons.privacy_tip, 'Privacy Settings', hasBorder: false),
              ],
            ),
            const SizedBox(height: 32),
            _buildActionButtons(context),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Column(
      children: [
        const CircleAvatar(
          radius: 48,
          backgroundImage: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuDLz-UWFAKoDoozeXqCFb4UQOHKVl3etyhqDXavqHwoPji6GrRL3k4fSdgBJfruFRidfXVlKrle_LI7tXCTspcQPtrJizjrHqNRl8tA8P4SMY1afCS732-izEKRrXDtYQ7p_JNr_oaL0Yk-lE9RnVG_ob3ZMvmCPjqNy49mlIpzj_76YD4duZ0wNgS6OUEw5RYk-glsVpcTHuOgH8RHFZNxXWoSYMgZ66IFm81gO6fGkUMnXCCvjN8hkoa2lbmEu4SddjoA2TQuRiM'),
        ),
        const SizedBox(height: 16),
        Text(
          'John Appleseed',
          style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          'john.appleseed@email.com',
          style: GoogleFonts.inter(fontSize: 16, color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildSection(BuildContext context, String title, List<Widget> children) {
     final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 16.0, bottom: 8),
          child: Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.grey[500],
              letterSpacing: 0.5,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: isDarkMode ? const Color(0xFF1C2A38) : Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }

  Widget _buildTextField(String label, String value, {bool hasBorder = true}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: hasBorder ? Border(bottom: BorderSide(color: Colors.grey.withOpacity(0.2))) : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.inter(fontSize: 12, color: Colors.grey[600]),
          ),
          const SizedBox(height: 4),
          TextFormField(
            initialValue: value,
            style: GoogleFonts.inter(fontSize: 16),
            decoration: const InputDecoration(
              border: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.zero,
            ),
          ),
        ],
      ),
    );
  }

   Widget _buildLinkItem(String title) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF137FEC),
              ),
            ),
            Icon(Icons.chevron_right, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationItem(IconData icon, String title, {String? value, bool hasBorder = true}) {
    return InkWell(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          border: hasBorder ? Border(bottom: BorderSide(color: Colors.grey.withOpacity(0.2))) : null,
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.grey[500]),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ),
            if (value != null)
              Text(
                value,
                style: GoogleFonts.inter(fontSize: 16, color: Colors.grey[500]),
              ),
            const SizedBox(width: 8),
            Icon(Icons.chevron_right, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 50),
            backgroundColor: const Color(0xFF137FEC),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            textStyle: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          child: const Text('Save Changes'),
        ),
        const SizedBox(height: 12),
        TextButton(
          onPressed: () {},
          style: TextButton.styleFrom(
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: Text(
            'Logout',
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.red[500],
            ),
          ),
        ),
      ],
    );
  }
}
