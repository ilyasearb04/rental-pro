
import 'package:flutter/material.dart';
import 'my_listings_screen.dart';

class ProfileScreen extends StatelessWidget {
  final String name;
  final String email;
  final String phone;
  final String role;
  final VoidCallback onLogout;

  const ProfileScreen({
    super.key,
    this.name = 'Ilyass Arbahi',
    this.email = 'ilyass@example.com',
    this.phone = '+212 600 000 000',
    this.role = 'client',
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF2878F0);
    const navy = Color(0xFF142B4A);
    const background = Color(0xFFF5F8FF);

    // Check whether the connected account is an owner.
    final bool isOwner = role.toLowerCase() == 'owner';

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'My Profile',
          style: TextStyle(
            color: navy,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 15),

            // Profile picture
            Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                color: blue.withValues(alpha: 0.12),
                shape: BoxShape.circle,
                border: Border.all(color: blue, width: 3),
              ),
              child: const Icon(
                Icons.person,
                size: 65,
                color: blue,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              name,
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: navy,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              email,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 12),

            // Account type
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: blue.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${isOwner ? 'Owner' : 'Client'} Account',
                style: const TextStyle(
                  color: blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Statistics
            Row(
              children: [
                _statCard('12', 'Viewed'),
                const SizedBox(width: 12),
                _statCard('5', 'Favorites'),
                const SizedBox(width: 12),
                _statCard('2', 'Requests'),
              ],
            ),

            const SizedBox(height: 30),

            _sectionTitle('Personal Information'),

            _infoTile(Icons.person_outline, 'Full Name', name),
            _infoTile(Icons.email_outlined, 'Email Address', email),
            _infoTile(Icons.phone_outlined, 'Phone Number', phone),

            const SizedBox(height: 20),

            _sectionTitle('Account Settings'),

            // My Listings: Owners only
            if (isOwner)
              _menuTile(
                context,
                Icons.home_work_outlined,
                'My Listings',
                'Manage your published properties',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MyListingsScreen(),
                    ),
                  );
                },
              ),

            _menuTile(
              context,
              Icons.edit_outlined,
              'Edit Profile',
              'Update your personal information',
            ),

            _menuTile(
              context,
              Icons.notifications_outlined,
              'Notifications',
              'Manage your notifications',
            ),

            _menuTile(
              context,
              Icons.lock_outline,
              'Change Password',
              'Update your password',
            ),

            _menuTile(
              context,
              Icons.help_outline,
              'Help & Support',
              'Get assistance',
            ),

            const SizedBox(height: 25),

            // Logout
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: onLogout,
                icon: const Icon(Icons.logout),
                label: const Text(
                  'Logout',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade50,
                  foregroundColor: Colors.red,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            Text(
              'RENTAL PRO • Version 1.0.0',
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: 12,
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  static Widget _statCard(String number, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            Text(
              number,
              style: const TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Color(0xFF142B4A),
              ),
            ),
            const SizedBox(height: 5),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Color(0xFF142B4A),
          ),
        ),
      ),
    );
  }

  static Widget _infoTile(
    IconData icon,
    String title,
    String value,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF2878F0)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF142B4A),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _menuTile(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle, {
    VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(
          icon,
          color: const Color(0xFF2878F0),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Color(0xFF142B4A),
          ),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 15,
          color: Colors.grey,
        ),
      ),
    );
  }
}
