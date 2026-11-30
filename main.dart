import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Inter'),
      home: ProfileScreen(),
    ),
  );
}

class ProfileScreen extends StatelessWidget {
  final Color textColor = Color(0xFF0F172A);
  final Color greyColor = Color(0xFF64748B);
  final Color bgColor = Color(0xFFF8FAFC);
  final Color blueColor = Color(0xFF0284C7);

  Widget stat(String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          SizedBox(height: 3),
          Text(label, style: TextStyle(fontSize: 10, color: greyColor)),
        ],
      ),
    );
  }

  Widget title(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 7),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.bold,
          color: textColor,
        ),
      ),
    );
  }

  Widget skill(String text, IconData icon, Color background, Color foreground) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: foreground),
          SizedBox(width: 5),
          Text(
            text,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: foreground,
            ),
          ),
        ],
      ),
    );
  }

  Widget project(String name, String subtitle, String image) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.only(right: 5),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Color(0xFFE2E8F0)),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              image,
              height: 86,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 9, color: greyColor),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget contactItem(IconData icon, String text) {
    return ListTile(
      dense: true,
      visualDensity: VisualDensity(vertical: -2),
      contentPadding: EdgeInsets.symmetric(horizontal: 12),
      leading: Icon(icon, size: 18, color: greyColor),
      title: Text(text, style: TextStyle(fontSize: 11, color: textColor)),
      trailing: Icon(Icons.chevron_right, size: 18, color: greyColor),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.fromLTRB(24, 20, 24, 36),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Color(0xFFE2E8F0)),
                  ),
                  child: Icon(Icons.chevron_left, size: 22, color: textColor),
                ),
                Text(
                  'Profile',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Color(0xFFE2E8F0)),
                  ),
                  child: Icon(Icons.share_outlined, size: 17, color: textColor),
                ),
              ],
            ),

            SizedBox(height: 20),

            Column(
              children: [
                Stack(
                  children: [
                    Container(
                      padding: EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Color(0xFFE2E8F0), width: 2),
                      ),
                      child: CircleAvatar(
                        radius: 48,
                        backgroundImage: AssetImage('images/avatar.png'),
                      ),
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: CircleAvatar(
                        radius: 10,
                        backgroundColor: blueColor,
                        child: Icon(Icons.check, color: Colors.white, size: 13),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 8),

                Text(
                  'Alex Rivers',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),

                SizedBox(height: 3),

                Text(
                  'Lead Mobile Engineer',
                  style: TextStyle(fontSize: 12, color: greyColor),
                ),

                SizedBox(height: 7),

                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Color(0xFFEDF2F7),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 13,
                        color: greyColor,
                      ),
                      SizedBox(width: 4),
                      Text(
                        'Tokyo, Japan',
                        style: TextStyle(fontSize: 10, color: greyColor),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 24),

            Container(
              padding: EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x0A000000),
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  stat('148', 'Projects'),
                  stat('9 Yrs', 'Experience'),
                  stat('4.9', 'Rating'),
                ],
              ),
            ),

            SizedBox(height: 24),

            title('About Me'),

            Text(
              'Passionate Lead Mobile Engineer specialized in Flutter, Dart, and building high-performance cross-platform applications. Focused on elegant architecture, intuitive UX, and design systems.',
              style: TextStyle(fontSize: 14, height: 1.5, color: greyColor),
            ),

            SizedBox(height: 24),

            title('Skills & Expertise'),

            Wrap(
              spacing: 7,
              runSpacing: 7,
              children: [
                skill(
                  'Flutter',
                  Icons.flutter_dash,
                  Color(0xFFE0F2FE),
                  Color(0xFF0284C7),
                ),
                skill('Dart', Icons.code, Color(0xFFDCFCE7), Color(0xFF15803D)),
                skill(
                  'Clean Arch',
                  Icons.layers_outlined,
                  Color(0xFFFFE4E6),
                  Color(0xFFE11D48),
                ),
                skill(
                  'UI/UX',
                  Icons.design_services_outlined,
                  Color(0xFFF3E8FF),
                  Color(0xFF9333EA),
                ),
                skill(
                  'Firebase',
                  Icons.local_fire_department_outlined,
                  Color(0xFFFEF3C7),
                  Color(0xFFD97706),
                ),
              ],
            ),

            SizedBox(height: 24),

            title('Featured Projects'),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                project(
                  'E-Shop Flutter',
                  'Mobile App • 2026',
                  'images/project_eshop.png',
                ),
                project(
                  'Crypto Vault',
                  'Finance • Clean Arch',
                  'images/project.png',
                ),
              ],
            ),

            SizedBox(height: 24),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Color(0xFFE2E8F0)),
              ),
              child: Column(
                children: [
                  ListTile(
                    dense: true,
                    leading: Icon(
                      Icons.alternate_email,
                      size: 18,
                      color: greyColor,
                    ),
                    title: Text(
                      'Contact Information',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),
                    trailing: Icon(
                      Icons.chevron_right,
                      size: 18,
                      color: greyColor,
                    ),
                  ),

                  Divider(height: 1, color: Color(0xFFE2E8F0)),

                  contactItem(Icons.mail_outline, 'alex.rivers@email.com'),

                  Divider(height: 1, color: Color(0xFFE2E8F0)),

                  contactItem(Icons.phone_outlined, '+81 (90) 1234-5678'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
