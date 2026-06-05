import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class WavePainter extends CustomPainter {
  final Color color;

  WavePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    Path path = Path();
    path.moveTo(size.width * 0.1, 0);
    path.quadraticBezierTo(
      size.width * 0.2,
      size.height * 0.3,
      size.width * 0.5,
      size.height * 0.25,
    );
    path.quadraticBezierTo(
      size.width * 0.8,
      size.height * 0.2,
      size.width,
      size.height * 0.8,
    );
    path.lineTo(size.width, 0);
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class _HomeScreenState extends State<HomeScreen> {
  bool isNewsSelected = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            spacing: 8,
            children: [
              _buildCategories(),
              _buildSectionTitle("Today's Classes", "Open Schedule"),
              _buildClassesRow(),
              _buildSectionTitle("Today's Submission", "See All"),
              _buildSubmissionsRow(),
              _buildNewsEventsToggle(),
              isNewsSelected ? _buildNewsCard() : _buildEventsCard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        const CircleAvatar(
          radius: 25,
          backgroundImage: AssetImage('Asset/images/user.png'),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Welcome back,",
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
            Text(
              "Hassan Farooq Siddiqi",
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.notifications_none_rounded,
            color: Colors.black,
          ),
        ),
      ],
    );
  }

  Widget _buildCategories() {
    final List<Map<String, String>> catData = [
      {"title": "Computer Science", "img": "Asset/images/cs.png"},
      {"title": "IT", "img": "Asset/images/hs.png"},
      {"title": "Software Engineering", "img": "Asset/images/math.png"},
      {"title": "Cyber Security", "img": "Asset/images/bio.png"},
    ];

    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: catData.length,
        itemBuilder: (context, index) {
          return Container(
            width: 125,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              image: DecorationImage(
                image: AssetImage(catData[index]["img"]!),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.25),
                  BlendMode.darken,
                ),
              ),
            ),
            padding: const EdgeInsets.all(10),
            alignment: Alignment.bottomLeft,
            child: Text(
              catData[index]["title"]!,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildClassesRow() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      // clipBehavior ko none rakha hai taake shadow na katsaky
      clipBehavior: Clip.none,
      child: Row(
        children: [
          _classCard(
            "1",
            "Computer Networks",
            const Color(0xFF8A2373),
            "12:00 - 2:00",
          ),
          const SizedBox(width: 15),
          _classCard("2", "Operating Systems", Colors.orange, "02:00 - 04:00"),
          const SizedBox(width: 15),
          _classCard("3", "Data Structures", Colors.blue, "04:30 - 06:30"),
          // Teesra card add ho gaya
        ],
      ),
    );
  }

  // Fixed Width wala Card
  Widget _classCard(String num, String title, Color themeColor, String time) {
    return Container(
      width: 190, // Yahan se aap card ki width mazeed barha sakte hain
      height: 140,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: themeColor.withOpacity(0.18),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(painter: WavePainter(themeColor)),
            ),
            Positioned(
              top: 15,
              right: 15,
              left: 55, // Padding barha di taake number ke upar text na aaye
              child: Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    num,
                    style: TextStyle(
                      fontSize: 35,
                      // Size thora barhaya hai look ke liye
                      height: 1,
                      fontWeight: FontWeight.w900,
                      color: themeColor,
                      shadows: [
                        Shadow(
                          color: Colors.black.withOpacity(0.1),
                          offset: const Offset(2, 2),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  _classDetailItem(Icons.access_time_rounded, time),
                  _classDetailItem(Icons.location_on_outlined, "Room No 25"),
                  _classDetailItem(Icons.person_outline_rounded, "Sir Ali"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _classDetailItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Icon(icon, size: 16, color: const Color(0xFF8A2373)),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF667085),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // ADDED: Missing method fix
  Widget _buildSubmissionsRow() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _submitCard("Computer Networks", const Color(0xFF8A2373)),
          _submitCard("Operating System", Colors.lightGreen),
          _submitCard("Mathematics", Colors.orange),
        ],
      ),
    );
  }

  Widget _submitCard(String title, Color themeColor) {
    return Container(
      width: 155,
      margin: const EdgeInsets.only(right: 15, bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: themeColor.withOpacity(0.15),
            blurRadius: 15,
            offset: const Offset(0, 8),
            spreadRadius: -2,
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
            decoration: BoxDecoration(
              color: themeColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                _submissionDetailItem(
                  Icons.copy_rounded,
                  "Assignment #08",
                  themeColor,
                ),
                const SizedBox(height: 8),
                _submissionDetailItem(
                  Icons.person_outline_rounded,
                  "Sir Ali",
                  themeColor,
                ),
                const SizedBox(height: 8),
                _submissionDetailItem(
                  Icons.timer_outlined,
                  "12 Hours Left",
                  themeColor,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _submissionDetailItem(IconData icon, String text, Color color) {
    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF1D2939),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNewsEventsToggle() {
    return Row(
      children: [
        _toggleBtn(
          "News",
          isNewsSelected,
          () => setState(() => isNewsSelected = true),
        ),
        const SizedBox(width: 10),
        _toggleBtn(
          "Events",
          !isNewsSelected,
          () => setState(() => isNewsSelected = false),
        ),
        const Spacer(),
        const Text(
          "See All",
          style: TextStyle(
            color: Color(0xFF8A2373),
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _toggleBtn(String text, bool active, VoidCallback tap) {
    return GestureDetector(
      onTap: tap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
        decoration: BoxDecoration(
          color: active ? const Color(0xFF8A2373) : Colors.grey[100],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: active ? Colors.white : Colors.black,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildNewsCard() {
    return _baseNewsEventCard(
      "IDP Study Abroad Expo",
      "Asset/images/news_img.png",
    );
  }

  Widget _buildEventsCard() {
    return _baseNewsEventCard(
      "Annual Sports Day 2026",
      "Asset/images/event_img.png",
    );
  }

  Widget _baseNewsEventCard(String title, String imgPath) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFDF4FB),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 6,
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF8A2373),
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    "Stay updated with the latest happenings in your campus and abroad.",
                    style: TextStyle(fontSize: 10, color: Colors.grey),
                  ),
                  const SizedBox(height: 10),
                  _iconText(Icons.location_on, "Islamabad"),
                  _iconText(Icons.calendar_today, "23 Mar, 2026"),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 4,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              child: Image.asset(
                imgPath,
                height: 130,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.image, size: 50, color: Colors.grey),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, String action) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        Row(
          children: [
            Text(
              action,
              style: const TextStyle(
                color: Color(0xFF8A2373),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              size: 10,
              color: Color(0xFF8A2373),
            ),
          ],
        ),
      ],
    );
  }

  Widget _iconText(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Icon(icon, size: 13, color: Colors.grey[600]),
          const SizedBox(width: 6),
          Text(text, style: TextStyle(fontSize: 10, color: Colors.grey[600])),
        ],
      ),
    );
  }
}
