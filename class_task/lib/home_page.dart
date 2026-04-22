import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  // Student Information
  final String studentName = "Bipro Kumar Das";
  final String studentId = "0182410012101113";
  final String department = "C.S.E";
  final String batch = "63";
  final String section = "C";
  final String phone = "01827682081";
  final String email = "bipro.kumar@university.edu";
  final String dob = "15 March 2000";

  void showStudentDetails() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(studentName),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("ID: $studentId"),
              SizedBox(height: 5),
              Text("Department: $department"),
              SizedBox(height: 5),
              Text("Batch: $batch | Section: $section"),
              SizedBox(height: 5),
              Text("Phone: $phone"),
              SizedBox(height: 5),
              Text("Email: $email"),
              SizedBox(height: 5),
              Text("DOB: $dob"),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Close"),
            ),
          ],
        );
      },
    );
  }

  void showCardDetails(String title, String details) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(title),
          content: Text(details),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Close"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "University Portal",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.notifications)),
          IconButton(onPressed: () {}, icon: Icon(Icons.search)),
        ],
      ),

      body: IndexedStack(
        index: _selectedIndex,
        children: [
          // Home Page
          _buildHomePage(),

          // Profile Page
          _buildProfilePage(),

          // Courses Page
          _buildCoursesPage(),

          // Settings Page
          _buildSettingsPage(),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: "Courses"),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
    );
  }

  Widget _buildHomePage() {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Profile Header (Clickable)
          GestureDetector(
            onTap: showStudentDetails,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.deepPurple, Colors.deepPurple.shade300],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 46,
                      backgroundImage: NetworkImage(
                        "https://cdn-icons-png.flaticon.com/512/3135/3135715.png",
                      ),
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    studentName,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "$department | Batch $batch | Section $section",
                    style: TextStyle(fontSize: 14, color: Colors.white70),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "ID: $studentId",
                    style: TextStyle(fontSize: 12, color: Colors.white60),
                  ),
                  SizedBox(height: 10),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "Tap to view full profile",
                      style: TextStyle(fontSize: 12, color: Colors.white70),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 20),

          // Statistics Cards Row
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    "CGPA",
                    "3.75",
                    Icons.star,
                    Colors.amber,
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: _buildStatCard(
                    "Credits",
                    "112",
                    Icons.credit_card,
                    Colors.blue,
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: _buildStatCard(
                    "Attendance",
                    "89%",
                    Icons.percent,
                    Colors.green,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 20),

          // Information Cards
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Quick Information",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
                SizedBox(height: 10),

                // Card 1 - Contact Info
                GestureDetector(
                  onTap: () => showCardDetails(
                    "Contact Information",
                    "Phone: $phone\nEmail: $email",
                  ),
                  child: _buildInfoCard(
                    Icons.contact_phone,
                    "Contact Information",
                    "Phone & Email",
                    Colors.blue,
                  ),
                ),

                SizedBox(height: 10),

                // Card 2 - Academic Info
                GestureDetector(
                  onTap: () => showCardDetails(
                    "Academic Information",
                    "Department: $department\nBatch: $batch\nSection: $section\nID: $studentId",
                  ),
                  child: _buildInfoCard(
                    Icons.school,
                    "Academic Information",
                    "Department & Batch Details",
                    Colors.green,
                  ),
                ),

                SizedBox(height: 10),

                // Card 3 - University Info
                GestureDetector(
                  onTap: () => showCardDetails(
                    "University Information",
                    "Leading University\nSylhet, Bangladesh\nFaculty of Science & Engineering",
                  ),
                  child: _buildInfoCard(
                    Icons.business,
                    "University Information",
                    "Leading University, Sylhet",
                    Colors.orange,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 20),

          // Notice Board
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Notice Board",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
                SizedBox(height: 10),
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Container(
                    padding: EdgeInsets.all(15),
                    child: Column(
                      children: [
                        _buildNoticeItem(
                          "📢 Mid-Term Exam Schedule - March 2026",
                        ),
                        Divider(),
                        _buildNoticeItem(
                          "🎓 University Foundation Day - March 20",
                        ),
                        Divider(),
                        _buildNoticeItem(
                          "💰 Scholarship Application Deadline - March 25",
                        ),
                        Divider(),
                        _buildNoticeItem("📚 Guest Lecture on AI - March 28"),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 4),
            Text(title, style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(
    IconData icon,
    String title,
    String subtitle,
    Color color,
  ) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        padding: EdgeInsets.all(15),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildNoticeItem(String notice) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(child: Text(notice, style: TextStyle(fontSize: 13))),
        ],
      ),
    );
  }

  Widget _buildProfilePage() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 60,
              backgroundColor: Colors.deepPurple,
              child: CircleAvatar(
                radius: 56,
                backgroundImage: NetworkImage(
                  "https://cdn-icons-png.flaticon.com/512/3135/3135715.png",
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              studentName,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "ID: $studentId",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            SizedBox(height: 4),
            Text(
              "$department | Batch $batch | Section $section",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            SizedBox(height: 4),
            Text("Phone: $phone", style: TextStyle(fontSize: 14)),
            SizedBox(height: 4),
            Text("Email: $email", style: TextStyle(fontSize: 14)),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: showStudentDetails,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 12),
              ),
              child: Text("View Full Details"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCoursesPage() {
    final List<Map<String, dynamic>> courses = [
      {"name": "Data Structures", "code": "CSE 201", "credit": 3, "grade": "A"},
      {"name": "Algorithms", "code": "CSE 202", "credit": 3, "grade": "A-"},
      {
        "name": "Database Management",
        "code": "CSE 203",
        "credit": 3,
        "grade": "B+",
      },
      {"name": "Web Development", "code": "CSE 204", "credit": 3, "grade": "A"},
      {
        "name": "Software Engineering",
        "code": "CSE 205",
        "credit": 3,
        "grade": "A-",
      },
    ];

    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: courses.length,
      itemBuilder: (context, index) {
        final course = courses[index];
        return GestureDetector(
          onTap: () => showCardDetails(
            course["name"],
            "Course Code: ${course["code"]}\nCredits: ${course["credit"]}\nGrade: ${course["grade"]}",
          ),
          child: Card(
            margin: EdgeInsets.only(bottom: 12),
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.deepPurple,
                child: Text("${index + 1}"),
              ),
              title: Text(course["name"]),
              subtitle: Text(course["code"]),
              trailing: Chip(
                label: Text(course["grade"]),
                backgroundColor: Colors.green.shade100,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSettingsPage() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.settings, size: 80, color: Colors.grey),
            SizedBox(height: 20),
            Text(
              "Settings",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text("Notification Preferences"),
            Text("Privacy Settings"),
            Text("Language"),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () =>
                  showCardDetails("Settings", "More settings coming soon!"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
              ),
              child: Text("Open Settings"),
            ),
          ],
        ),
      ),
    );
  }
}
