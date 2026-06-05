import 'package:flutter/material.dart';

class CourseScreen extends StatefulWidget {
  const CourseScreen({super.key});

  @override
  State<CourseScreen> createState() => _CourseScreenState();
}

class _CourseScreenState extends State<CourseScreen> {
  bool isGridView = false;

  // Courses ki list (Aap is mein jitne marzi add karein, ab scroll hoga)
  final List<Map<String, dynamic>> courses = [
    {"code": "CS-RC0103", "color": const Color(0xFF4C4D56), "img": "Asset/images/cs.png"},
    {"code": "EE-RC0110", "color": const Color(0xFFC04E2D), "img": "Asset/images/cs.png"},
    {"code": "MT-RC0120", "color": const Color(0xFF7A813E), "img": "Asset/images/cs.png"},
    {"code": "HU-RC0130", "color": const Color(0xFFB06F23), "img": "Asset/images/cs.png"},
    {"code": "PH-RC0140", "color": const Color(0xFF8A2373), "img": "Asset/images/cs.png"},
    {"code": "CH-RC0150", "color": const Color(0xFF2D6A4F), "img": "Asset/images/cs.png"},
    {"code": "CS-AD9900", "color": const Color(0xFF2D3250), "img": "Asset/images/cs.png"},
    {"code": "EE-XT1122", "color": const Color(0xFF7077A1), "img": "Asset/images/cs.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F2F7),
      body: SafeArea(
        // Bottom: false taake content bottom bar ke peeche tak jaye (Professional look)
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            children: [
              const SizedBox(height: 20),
              _buildHeader(),
              const SizedBox(height: 20),
              _buildSearchRow(),
              const SizedBox(height: 15),
              Expanded(
                // IndexedStack ya Simple condition for switching
                child: isGridView ? _buildGridView() : _buildListView(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text("Available Courses", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Stack(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
              child: const Icon(Icons.notifications_none_rounded, size: 24),
            ),
            Positioned(
              right: 0, top: 0,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                child: const Text("3", style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold)),
              ),
            )
          ],
        )
      ],
    );
  }

  Widget _buildSearchRow() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
            child: const TextField(
              decoration: InputDecoration(
                icon: Icon(Icons.search, color: Colors.grey, size: 22),
                hintText: "Search your Course Here",
                border: InputBorder.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: () => setState(() => isGridView = !isGridView),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFFDF4FB), borderRadius: BorderRadius.circular(15)),
            child: Icon(isGridView ? Icons.view_headline_rounded : Icons.grid_view_rounded, color: const Color(0xFF8A2373)),
          ),
        ),
      ],
    );
  }

  Widget _buildListView() {
    return ListView.builder(
      // Padding bottom 120 taake last item bottom bar ke peeche na chupe
      padding: const EdgeInsets.only(top: 10, bottom: 120),
      physics: const BouncingScrollPhysics(), // Smooth scrolling effect
      itemCount: courses.length,
      itemBuilder: (context, index) => _courseCard(courses[index], false),
    );
  }

  Widget _buildGridView() {
    return GridView.builder(
      // Same padding logic for Grid
      padding: const EdgeInsets.only(top: 10, bottom: 120),
      physics: const BouncingScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.1,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: courses.length,
      itemBuilder: (context, index) => _courseCard(courses[index], true),
    );
  }

  Widget _courseCard(Map<String, dynamic> course, bool isGrid) {
    return Container(
      margin: EdgeInsets.only(bottom: isGrid ? 0 : 15),
      height: isGrid ? null : 100,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
      ),
      child: isGrid
          ? Column(children: [
        _buildImage(course, true),
        Expanded(child: _buildInfo(course, true))
      ])
          : Row(children: [
        _buildImage(course, false),
        Expanded(child: _buildInfo(course, false))
      ]),
    );
  }

  Widget _buildImage(Map<String, dynamic> course, bool isGrid) {
    return ClipRRect(
      borderRadius: isGrid
          ? const BorderRadius.vertical(top: Radius.circular(20))
          : const BorderRadius.only(topLeft: Radius.circular(20), bottomLeft: Radius.circular(20)),
      child: Image.asset(
        course['img'],
        width: isGrid ? double.infinity : 90,
        height: isGrid ? 85 : double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }

  Widget _buildInfo(Map<String, dynamic> course, bool isGrid) {
    return Container(
      padding: EdgeInsets.all(isGrid ? 8 : 10),
      decoration: BoxDecoration(
        color: course['color'],
        borderRadius: isGrid
            ? const BorderRadius.vertical(bottom: Radius.circular(20))
            : const BorderRadius.only(topRight: Radius.circular(20), bottomRight: Radius.circular(20)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("${course['code']}-S24-PB-DCL1",
              maxLines: 1,
              style: TextStyle(color: Colors.white, fontSize: isGrid ? 7 : 9, fontWeight: FontWeight.bold)),
          const Text("PROGRAMMING FUNDAMENTALS (LAB)",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w600)),
          const SizedBox(height: 2),
          const Text("Instructor: Hafiz Anas Ali",
              style: TextStyle(color: Colors.white70, fontSize: 8)),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(isGrid ? "Cr: 3" : "Credit Hour: 3",
                  style: const TextStyle(color: Colors.white70, fontSize: 8)),
              const Icon(Icons.favorite_border, color: Colors.white, size: 14),
            ],
          )
        ],
      ),
    );
  }
}