import 'package:flutter/material.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Color gold = const Color(0xFFC8A96A);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F1EB),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,

        title: const Text(
          "My Profile",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // PROFILE CARD
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),

              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),

                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),

              child: Column(
                children: [
                  // PROFILE IMAGE
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: gold,

                    child: const CircleAvatar(
                      radius: 47,
                      backgroundImage: AssetImage(
                        'assets/images/profile_pic.jpg',
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // NAME
                  const Text(
                    "Fathima Sahara",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  // EMAIL
                  const Text(
                    "saaraniyas2003@gmail.com",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 15,
                    ),
                  ),

                  const SizedBox(height: 15),

                  // EDIT BUTTON
                  SizedBox(
                    width: 150,
                    height: 45,

                    child: ElevatedButton(
                      onPressed: () {},

                      style: ElevatedButton.styleFrom(
                        backgroundColor: gold,

                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(30),
                        ),
                      ),

                      child: const Text(
                        "Edit Profile",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // ACCOUNT SECTION
            _buildSectionTitle("Account"),

            _buildProfileTile(
              icon: Icons.shopping_bag_outlined,
              title: "My Orders",
              subtitle: "Track your orders",
              onTap: () {},
            ),

            _buildProfileTile(
              icon: Icons.favorite_border,
              title: "Wishlist",
              subtitle: "Your favorite products",
              onTap: () {},
            ),

            _buildProfileTile(
              icon: Icons.location_on_outlined,
              title: "Shipping Address",
              subtitle: "Manage delivery address",
              onTap: () {},
            ),

            _buildProfileTile(
              icon: Icons.payment_outlined,
              title: "Payment Methods",
              subtitle: "Manage cards & payments",
              onTap: () {},
            ),

            const SizedBox(height: 15),

            // SETTINGS SECTION
            _buildSectionTitle("Settings"),

            _buildProfileTile(
              icon: Icons.notifications_none,
              title: "Notifications",
              subtitle: "Offers & updates",
              onTap: () {},
            ),

            _buildProfileTile(
              icon: Icons.lock_outline,
              title: "Privacy & Security",
              subtitle: "Password and account security",
              onTap: () {},
            ),

            _buildProfileTile(
              icon: Icons.help_outline,
              title: "Help Center",
              subtitle: "Customer support",
              onTap: () {},
            ),

            _buildProfileTile(
              icon: Icons.info_outline,
              title: "About App",
              subtitle: "Trend Lab Version 1.0",
              onTap: () {},
            ),

            const SizedBox(height: 20),

            // LOGOUT BUTTON
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16),

              child: SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const LoginScreen(),
                      ),
                      (route) => false,
                    );
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,

                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(15),
                    ),
                  ),

                  icon: const Icon(
                    Icons.logout,
                    color: Colors.white,
                  ),

                  label: const Text(
                    "Logout",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 10,
      ),

      child: Align(
        alignment: Alignment.centerLeft,

        child: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildProfileTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 6,
      ),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),

        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.08),
            blurRadius: 6,
            spreadRadius: 1,
          ),
        ],
      ),

      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
              const Color(0xFFC8A96A).withOpacity(0.15),

          child: Icon(
            icon,
            color: const Color(0xFFC8A96A),
          ),
        ),

        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Text(subtitle),

        trailing: const Icon(Icons.arrow_forward_ios,
            size: 16),

        onTap: onTap,
      ),
    );
  }
}