import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';
import 'dart:convert';

// ============ MODELS ============

class LeaveApplication {
  final String id;
  final String studentId;
  final String studentName;
  final String rollNumber;
  final String reason;
  final DateTime fromDate;
  final DateTime toDate;
  String status;
  final DateTime appliedDate;
  String? facultyRemarks;
  
  LeaveApplication({
    required this.id,
    required this.studentId,
    required this.studentName,
    required this.rollNumber,
    required this.reason,
    required this.fromDate,
    required this.toDate,
    this.status = 'Pending',
    required this.appliedDate,
    this.facultyRemarks,
  });
  
  int get daysCount => toDate.difference(fromDate).inDays + 1;
  
  Map<String, dynamic> toJson() => {
    'id': id, 'studentId': studentId, 'studentName': studentName,
    'rollNumber': rollNumber, 'reason': reason,
    'fromDate': fromDate.toIso8601String(),
    'toDate': toDate.toIso8601String(),
    'status': status, 'appliedDate': appliedDate.toIso8601String(),
    'facultyRemarks': facultyRemarks,
  };
  
  factory LeaveApplication.fromJson(Map<String, dynamic> json) => LeaveApplication(
    id: json['id'], studentId: json['studentId'], studentName: json['studentName'],
    rollNumber: json['rollNumber'], reason: json['reason'],
    fromDate: DateTime.parse(json['fromDate']),
    toDate: DateTime.parse(json['toDate']),
    status: json['status'], appliedDate: DateTime.parse(json['appliedDate']),
    facultyRemarks: json['facultyRemarks'],
  );
}

class StudentProfile {
  final String id;
  String name;
  String email;
  String phone;
  String rollNumber;
  String department;
  int semester;
  String batch;
  String hostelName;
  int roomNumber;
  int xpPoints;
  int level;
  List<String> skills;
  
  StudentProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.rollNumber,
    required this.department,
    required this.semester,
    required this.batch,
    this.hostelName = '',
    this.roomNumber = 0,
    this.xpPoints = 0,
    this.level = 1,
    this.skills = const [],
  });
  
  Map<String, dynamic> toJson() => {
    'id': id, 'name': name, 'email': email, 'phone': phone,
    'rollNumber': rollNumber, 'department': department,
    'semester': semester, 'batch': batch, 'hostelName': hostelName,
    'roomNumber': roomNumber, 'xpPoints': xpPoints, 'level': level,
    'skills': skills,
  };
  
  factory StudentProfile.fromJson(Map<String, dynamic> json) => StudentProfile(
    id: json['id'], name: json['name'], email: json['email'],
    phone: json['phone'], rollNumber: json['rollNumber'],
    department: json['department'], semester: json['semester'],
    batch: json['batch'], hostelName: json['hostelName'] ?? '',
    roomNumber: json['roomNumber'] ?? 0, xpPoints: json['xpPoints'] ?? 0,
    level: json['level'] ?? 1, skills: List<String>.from(json['skills'] ?? []),
  );
}

class FacultyProfile {
  final String id;
  String name;
  String email;
  String phone;
  String department;
  String designation;
  String cabinNumber;
  double rating;
  int studentsMentored;
  List<String> publications;
  List<String> courses;
  List<String> achievements;
  
  FacultyProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.department,
    required this.designation,
    this.cabinNumber = '',
    this.rating = 0.0,
    this.studentsMentored = 0,
    this.publications = const [],
    this.courses = const [],
    this.achievements = const [],
  });
  
  Map<String, dynamic> toJson() => {
    'id': id, 'name': name, 'email': email, 'phone': phone,
    'department': department, 'designation': designation,
    'cabinNumber': cabinNumber, 'rating': rating,
    'studentsMentored': studentsMentored, 'publications': publications,
    'courses': courses, 'achievements': achievements,
  };
  
  factory FacultyProfile.fromJson(Map<String, dynamic> json) => FacultyProfile(
    id: json['id'], name: json['name'], email: json['email'],
    phone: json['phone'], department: json['department'],
    designation: json['designation'], cabinNumber: json['cabinNumber'] ?? '',
    rating: (json['rating'] ?? 0).toDouble(),
    studentsMentored: json['studentsMentored'] ?? 0,
    publications: List<String>.from(json['publications'] ?? []),
    courses: List<String>.from(json['courses'] ?? []),
    achievements: List<String>.from(json['achievements'] ?? []),
  );
}

class CourseEnrollment {
  final String courseId;
  String courseName;
  String facultyName;
  int attendance;
  int totalClasses;
  double assignmentScore;
  double examScore;
  String grade;
  
  CourseEnrollment({
    required this.courseId,
    required this.courseName,
    required this.facultyName,
    this.attendance = 0,
    this.totalClasses = 0,
    this.assignmentScore = 0,
    this.examScore = 0,
    this.grade = 'N/A',
  });
  
  double get attendancePercentage => totalClasses > 0 ? (attendance / totalClasses) * 100 : 0;
  double get totalScore => (assignmentScore + examScore) / 2;
  
  Map<String, dynamic> toJson() => {
    'courseId': courseId, 'courseName': courseName, 'facultyName': facultyName,
    'attendance': attendance, 'totalClasses': totalClasses,
    'assignmentScore': assignmentScore, 'examScore': examScore, 'grade': grade,
  };
  
  factory CourseEnrollment.fromJson(Map<String, dynamic> json) => CourseEnrollment(
    courseId: json['courseId'], courseName: json['courseName'],
    facultyName: json['facultyName'], attendance: json['attendance'] ?? 0,
    totalClasses: json['totalClasses'] ?? 0, assignmentScore: json['assignmentScore'] ?? 0,
    examScore: json['examScore'] ?? 0, grade: json['grade'] ?? 'N/A',
  );
}

class CampusEvent {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  final String venue;
  final String organizer;
  final String category;
  int participants;
  bool isRegistered;
  
  CampusEvent({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.venue,
    required this.organizer,
    required this.category,
    this.participants = 0,
    this.isRegistered = false,
  });
  
  Map<String, dynamic> toJson() => {
    'id': id, 'title': title, 'description': description,
    'date': date.toIso8601String(), 'venue': venue,
    'organizer': organizer, 'category': category,
    'participants': participants, 'isRegistered': isRegistered,
  };
  
  factory CampusEvent.fromJson(Map<String, dynamic> json) => CampusEvent(
    id: json['id'], title: json['title'], description: json['description'],
    date: DateTime.parse(json['date']), venue: json['venue'],
    organizer: json['organizer'], category: json['category'],
    participants: json['participants'] ?? 0,
    isRegistered: json['isRegistered'] ?? false,
  );
}

class Club {
  final String id;
  final String name;
  final String description;
  final String category;
  int members;
  bool isJoined;
  
  Club({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    this.members = 0,
    this.isJoined = false,
  });
  
  Map<String, dynamic> toJson() => {
    'id': id, 'name': name, 'description': description,
    'category': category, 'members': members,
    'isJoined': isJoined,
  };
  
  factory Club.fromJson(Map<String, dynamic> json) => Club(
    id: json['id'], name: json['name'], description: json['description'],
    category: json['category'], members: json['members'] ?? 0,
    isJoined: json['isJoined'] ?? false,
  );
}

// ============ PROVIDER ============

class CampusProvider extends ChangeNotifier {
  String? _userRole;
  StudentProfile? _currentStudent;
  FacultyProfile? _currentFaculty;
  
  List<StudentProfile> _students = [];
  List<FacultyProfile> _faculty = [];
  List<CourseEnrollment> _enrollments = [];
  List<CampusEvent> _events = [];
  List<Club> _clubs = [];
  List<LeaveApplication> _leaveApplications = [];
  List<Map<String, dynamic>> _notifications = [];
  
  String? get userRole => _userRole;
  StudentProfile? get currentStudent => _currentStudent;
  FacultyProfile? get currentFaculty => _currentFaculty;
  List<StudentProfile> get students => _students;
  List<FacultyProfile> get faculty => _faculty;
  List<CourseEnrollment> get enrollments => _enrollments;
  List<CampusEvent> get events => _events;
  List<Club> get clubs => _clubs;
  List<LeaveApplication> get leaveApplications => _leaveApplications;
  List<Map<String, dynamic>> get notifications => _notifications;
  int get unreadCount => _notifications.where((n) => n['read'] == false).length;
  
  CampusProvider() {
    _initializeData();
  }
  
  void _initializeData() {
    List<Map<String, String>> studentDetails = [
      {'first': 'Aarav', 'last': 'Verma'}, {'first': 'Vihaan', 'last': 'Reddy'},
      {'first': 'Vivaan', 'last': 'Nair'}, {'first': 'Ananya', 'last': 'Joshi'},
      {'first': 'Diya', 'last': 'Kapoor'}, {'first': 'Aadhya', 'last': 'Malhotra'},
      {'first': 'Kabir', 'last': 'Mehta'}, {'first': 'Advik', 'last': 'Khan'},
      {'first': 'Saanvi', 'last': 'Desai'}, {'first': 'Ishaan', 'last': 'Choudhary'},
      {'first': 'Myra', 'last': 'Saxena'}, {'first': 'Reyansh', 'last': 'Thakur'},
    ];
    
    List<String> departments = ['CSE', 'IT', 'ECE', 'Mech', 'Civil', 'EEE', 'Biotech', 'MBA'];
    List<List<String>> skillsList = [
      ['Python', 'Java', 'SQL'], ['React', 'Node.js', 'MongoDB'], ['Data Science', 'ML', 'AI'],
      ['Flutter', 'Firebase', 'UI/UX'], ['C++', 'DSA', 'Algorithms'], ['Cloud Computing', 'AWS', 'DevOps'],
      ['Angular', 'TypeScript', 'RxJS'], ['Django', 'Flask', 'REST API'], ['Swift', 'iOS', 'WatchOS'],
      ['Kotlin', 'Android', 'Jetpack'], ['Unity', 'C#', 'Game Dev'], ['Blockchain', 'Solidity', 'Web3'],
    ];
    
    for (int i = 0; i < 12; i++) {
      _students.add(StudentProfile(
        id: 'S00',
        name: ' ',
        email: '@nova.edu',
        phone: '+91 98765 ',
        rollNumber: 'NOVA2024',
        department: departments[i % departments.length],
        semester: (i % 8) + 1,
        batch: '2024-2028',
        hostelName: i % 2 == 0 ? 'Boys Hostel A' : 'Girls Hostel B',
        roomNumber: 100 + i,
        xpPoints: 500 + (i * 100),
        level: (i ~/ 3) + 1,
        skills: skillsList[i % skillsList.length],
      ));
    }
    
    List<Map<String, String>> facultyDetails = [
      {'first': 'Anil', 'last': 'Sharma'}, {'first': 'Meera', 'last': 'Gupta'},
      {'first': 'Rajesh', 'last': 'Kumar'}, {'first': 'Priya', 'last': 'Singh'},
      {'first': 'Suresh', 'last': 'Reddy'}, {'first': 'Neha', 'last': 'Verma'},
      {'first': 'Vikram', 'last': 'Joshi'}, {'first': 'Divya', 'last': 'Nair'},
    ];
    
    List<String> designations = ['Professor', 'Associate Professor', 'Assistant Professor', 'Senior Professor', 'Head of Department', 'Dean', 'Lecturer', 'Research Guide'];
    
    for (int i = 0; i < 8; i++) {
      _faculty.add(FacultyProfile(
        id: 'F00',
        name: 'Dr.  ',
        email: '@nova.edu',
        phone: '+91 98765 ',
        department: departments[i % departments.length],
        designation: designations[i % designations.length],
        cabinNumber: '-',
        rating: 4.0 + (i * 0.1),
        studentsMentored: 30 + (i * 10),
        publications: ['International Journal of CS Research 2024', 'IEEE Conference Paper 2023'],
        courses: ['Advanced Programming', 'Database Design', 'Web Technologies'],
        achievements: ['Best Faculty Award 2024', 'Research Excellence Award 2023'],
      ));
    }
    
    List<Map<String, dynamic>> courseData = [
      {'name': 'Data Structures', 'faculty': _faculty[0].name, 'att': 42, 'total': 48, 'assign': 85, 'exam': 78},
      {'name': 'Database Systems', 'faculty': _faculty[1].name, 'att': 38, 'total': 48, 'assign': 82, 'exam': 75},
      {'name': 'Operating Systems', 'faculty': _faculty[2].name, 'att': 35, 'total': 42, 'assign': 88, 'exam': 80},
      {'name': 'Computer Networks', 'faculty': _faculty[3].name, 'att': 41, 'total': 45, 'assign': 86, 'exam': 82},
    ];
    
    for (int i = 0; i < courseData.length; i++) {
      var c = courseData[i];
      _enrollments.add(CourseEnrollment(
        courseId: 'C00',
        courseName: c['name'],
        facultyName: c['faculty'],
        attendance: c['att'],
        totalClasses: c['total'],
        assignmentScore: c['assign'],
        examScore: c['exam'],
      ));
    }
    
    _events = [
      CampusEvent(id: 'E001', title: 'AI Summit 2025', description: 'National Conference on Artificial Intelligence', date: DateTime.now().add(const Duration(days: 15)), venue: 'Main Auditorium', organizer: 'CS Department', category: 'Academic', participants: 250),
      CampusEvent(id: 'E002', title: 'Cultural Night', description: 'Annual cultural festival', date: DateTime.now().add(const Duration(days: 25)), venue: 'Open Air Theatre', organizer: 'Cultural Committee', category: 'Cultural', participants: 500),
      CampusEvent(id: 'E003', title: 'Coding Marathon', description: '24-hour hackathon', date: DateTime.now().add(const Duration(days: 8)), venue: 'Computer Labs', organizer: 'Coding Club', category: 'Technical', participants: 150),
      CampusEvent(id: 'E004', title: 'Placement Drive', description: 'Top companies recruitment', date: DateTime.now().add(const Duration(days: 20)), venue: 'Placement Cell', organizer: 'Training & Placement', category: 'Placement', participants: 300),
    ];
    
    _clubs = [
      Club(id: 'C001', name: 'AI/ML Club', description: 'Explore artificial intelligence', category: 'Technical', members: 250),
      Club(id: 'C002', name: 'Drama Club', description: 'Theatre and performing arts', category: 'Cultural', members: 120),
      Club(id: 'C003', name: 'Sports Club', description: 'Cricket, football, basketball', category: 'Sports', members: 300),
      Club(id: 'C004', name: 'Robotics Club', description: 'Build robots and compete', category: 'Technical', members: 95),
      Club(id: 'C005', name: 'Music Club', description: 'Singing and instruments', category: 'Cultural', members: 85),
    ];
    
    _leaveApplications = [
      LeaveApplication(
        id: 'L001',
        studentId: 'S001',
        studentName: 'Aarav Verma',
        rollNumber: 'NOVA2024001',
        reason: 'Family function - Cousin marriage ceremony',
        fromDate: DateTime.now().add(const Duration(days: 5)),
        toDate: DateTime.now().add(const Duration(days: 7)),
        status: 'Pending',
        appliedDate: DateTime.now(),
      ),
    ];
    
    _notifications = [
      {'id': 'N001', 'title': 'Welcome to Nova Campus!', 'body': 'Complete your profile to get started', 'time': DateTime.now(), 'read': false},
      {'id': 'N002', 'title': 'New Assignment Posted', 'body': 'AI/ML Project due next week', 'time': DateTime.now().subtract(const Duration(days: 1)), 'read': true},
    ];
    
    notifyListeners();
  }
  
  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 800));
    if (email == 'faculty@nova.edu' && password == 'faculty123') {
      _userRole = 'faculty';
      _currentFaculty = _faculty.first;
      notifyListeners();
      return true;
    }
    if (email == 'student@nova.edu' && password == 'student123') {
      _userRole = 'student';
      _currentStudent = _students.first;
      notifyListeners();
      return true;
    }
    return false;
  }
  
  void logout() {
    _userRole = null;
    _currentStudent = null;
    _currentFaculty = null;
    notifyListeners();
  }
  
  void applyLeave(String reason, DateTime fromDate, DateTime toDate) {
    if (_currentStudent == null) return;
    
    String id = 'L';
    LeaveApplication leave = LeaveApplication(
      id: id,
      studentId: _currentStudent!.id,
      studentName: _currentStudent!.name,
      rollNumber: _currentStudent!.rollNumber,
      reason: reason,
      fromDate: fromDate,
      toDate: toDate,
      status: 'Pending',
      appliedDate: DateTime.now(),
    );
    
    _leaveApplications.insert(0, leave);
    _addNotification('Leave Application Submitted', 'Your leave request has been sent to faculty', 'leave');
    notifyListeners();
  }
  
  List<LeaveApplication> getStudentLeaves(String studentId) {
    return _leaveApplications.where((l) => l.studentId == studentId).toList();
  }
  
  List<LeaveApplication> getPendingLeaves() {
    return _leaveApplications.where((l) => l.status == 'Pending').toList();
  }
  
  void approveLeave(String leaveId, String remarks) {
    int index = _leaveApplications.indexWhere((l) => l.id == leaveId);
    if (index != -1) {
      _leaveApplications[index].status = 'Approved';
      _leaveApplications[index].facultyRemarks = remarks;
      _addNotification('Leave Approved', 'Your leave request has been approved by faculty', 'leave');
      notifyListeners();
    }
  }
  
  void rejectLeave(String leaveId, String remarks) {
    int index = _leaveApplications.indexWhere((l) => l.id == leaveId);
    if (index != -1) {
      _leaveApplications[index].status = 'Rejected';
      _leaveApplications[index].facultyRemarks = remarks;
      _addNotification('Leave Rejected', 'Your leave request has been rejected. Reason: ', 'leave');
      notifyListeners();
    }
  }
  
  void joinClub(String clubId) {
    int index = _clubs.indexWhere((c) => c.id == clubId);
    if (index != -1 && !_clubs[index].isJoined) {
      _clubs[index].isJoined = true;
      _clubs[index].members++;
      _addNotification('Club Joined', 'You joined !', 'club');
      notifyListeners();
    }
  }
  
  void registerForEvent(String eventId) {
    int index = _events.indexWhere((e) => e.id == eventId);
    if (index != -1 && !_events[index].isRegistered) {
      _events[index].isRegistered = true;
      _events[index].participants++;
      _addNotification('Event Registered', 'You registered for ', 'event');
      notifyListeners();
    }
  }
  
  void _addNotification(String title, String body, String type) {
    _notifications.insert(0, {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'title': title,
      'body': body,
      'time': DateTime.now(),
      'read': false,
      'type': type,
    });
    if (_notifications.length > 20) _notifications.removeLast();
    notifyListeners();
  }
  
  void markNotificationRead(String id) {
    int index = _notifications.indexWhere((n) => n['id'] == id);
    if (index != -1) {
      _notifications[index]['read'] = true;
      notifyListeners();
    }
  }
  
  List<StudentProfile> getTopStudents() {
    var sorted = List<StudentProfile>.from(_students);
    sorted.sort((a, b) => b.xpPoints.compareTo(a.xpPoints));
    return sorted.take(5).toList();
  }
  
  List<FacultyProfile> getTopFaculty() {
    var sorted = List<FacultyProfile>.from(_faculty);
    sorted.sort((a, b) => b.rating.compareTo(a.rating));
    return sorted.take(5).toList();
  }
}

// ============ UI COMPONENTS ============

class GradientBackground extends StatelessWidget {
  final Widget child;
  const GradientBackground({super.key, required this.child});
  
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: const [Color(0xFF1A237E), Color(0xFF0D1B3E)],
        ),
      ),
      child: child,
    );
  }
}

class AnimatedCard extends StatefulWidget {
  final Widget child;
  final int delay;
  const AnimatedCard({super.key, required this.child, this.delay = 0});
  
  @override
  State<AnimatedCard> createState() => _AnimatedCardState();
}

class _AnimatedCardState extends State<AnimatedCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;
  
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _slideAnim = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    Future.delayed(Duration(milliseconds: widget.delay), () => _controller.forward());
  }
  
  @override
  void dispose() { _controller.dispose(); super.dispose(); }
  
  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnim,
      child: SlideTransition(position: _slideAnim, child: widget.child),
    );
  }
}

// ============ SPLASH SCREEN ============
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;
  
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 2000));
    _scaleAnim = Tween<double>(begin: 0.5, end: 1).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));
    _controller.forward();
    Future.delayed(const Duration(seconds: 3), () => Navigator.pushReplacementNamed(context, '/login'));
  }
  
  @override
  void dispose() { _controller.dispose(); super.dispose(); }
  
  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (ctx, child) {
            return Transform.scale(
              scale: _scaleAnim.value,
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Container(
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(60),
                    boxShadow: [BoxShadow(blurRadius: 30, color: Colors.white.withOpacity(0.3))],
                  ),
                  child: const Icon(Icons.auto_awesome, size: 80, color: Color(0xFF1A237E)),
                ),
                const SizedBox(height: 30),
                const Text('NOVA', style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 4)),
                const Text('Campus Connect', style: TextStyle(fontSize: 18, color: Colors.white70, letterSpacing: 2)),
              ]),
            );
          },
        ),
      ),
    );
  }
}

// ============ LOGIN SCREEN ============
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _loading = false;
  bool _showPass = false;
  
  Future<void> _login() async {
    if (_email.text.isEmpty || _password.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please fill all fields'), backgroundColor: Colors.orange));
      return;
    }
    setState(() => _loading = true);
    bool success = await Provider.of<CampusProvider>(context, listen: false).login(_email.text, _password.text);
    setState(() => _loading = false);
    if (success) {
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Invalid credentials'), backgroundColor: Colors.red));
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return GradientBackground(
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(50)),
                child: const Icon(Icons.auto_awesome, size: 60, color: Color(0xFF1A237E)),
              ),
              const SizedBox(height: 30),
              const Text('Welcome Back!', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 40),
              Card(
                elevation: 10,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(children: [
                    TextField(controller: _email, decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email), border: OutlineInputBorder())),
                    const SizedBox(height: 16),
                    TextField(controller: _password, obscureText: !_showPass, decoration: InputDecoration(
                      labelText: 'Password', prefixIcon: const Icon(Icons.lock), border: OutlineInputBorder(),
                      suffixIcon: IconButton(icon: Icon(_showPass ? Icons.visibility : Icons.visibility_off), onPressed: () => setState(() => _showPass = !_showPass)),
                    )),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _loading ? null : _login,
                        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1A237E), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                        child: _loading ? const CircularProgressIndicator() : const Text('LOGIN', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ]),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(15)),
                child: const Column(children: [
                  Text('Demo Access', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('Student: student@nova.edu / student123', style: TextStyle(color: Colors.white, fontSize: 12)),
                  Text('Faculty: faculty@nova.edu / faculty123', style: TextStyle(color: Colors.white, fontSize: 12)),
                ]),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

// ============ STUDENT DASHBOARD ============
class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});
  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  int _selectedIndex = 0;
  
  @override
  Widget build(BuildContext context) {
    final screens = [
      const StudentHomeScreen(),
      const StudentCoursesScreen(),
      const StudentClubsScreen(),
      const StudentEventsScreen(),
      const StudentLeaveScreen(),
      const StudentProfileScreen(),
    ];
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('NOVA Connect', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          Stack(children: [
            IconButton(icon: const Icon(Icons.notifications), onPressed: () => _showNotifications(context)),
            Consumer<CampusProvider>(
              builder: (ctx, provider, _) {
                if (provider.unreadCount > 0) {
                  return Positioned(
                    right: 8, top: 8,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                      child: Text('', style: const TextStyle(color: Colors.white, fontSize: 10)),
                    ),
                  );
                }
                return const SizedBox();
              },
            ),
          ]),
          IconButton(icon: const Icon(Icons.logout), onPressed: () {
            Provider.of<CampusProvider>(context, listen: false).logout();
            Navigator.pushReplacementNamed(context, '/login');
          }),
        ],
      ),
      body: screens[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [BoxShadow(blurRadius: 20, color: Colors.black.withOpacity(0.1))],
        ),
        child: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (i) => setState(() => _selectedIndex = i),
          backgroundColor: Colors.white,
          height: 70,
          destinations: const [
            NavigationDestination(icon: Icon(Icons.dashboard), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.book), label: 'Courses'),
            NavigationDestination(icon: Icon(Icons.people), label: 'Clubs'),
            NavigationDestination(icon: Icon(Icons.event), label: 'Events'),
            NavigationDestination(icon: Icon(Icons.event_note), label: 'Leave'),
            NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
  
  void _showNotifications(BuildContext context) {
    final provider = Provider.of<CampusProvider>(context, listen: false);
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Container(
        height: 400,
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          const Text('Notifications', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: provider.notifications.length,
              itemBuilder: (ctx, i) {
                final n = provider.notifications[i];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: n['read'] ? Colors.grey : const Color(0xFF1A237E),
                    child: Icon(Icons.notifications, color: Colors.white, size: 20),
                  ),
                  title: Text(n['title'], style: TextStyle(fontWeight: n['read'] ? FontWeight.normal : FontWeight.bold)),
                  subtitle: Text(n['body']),
                  trailing: Text(DateFormat('HH:mm').format(n['time']), style: const TextStyle(fontSize: 11)),
                  onTap: () => provider.markNotificationRead(n['id']),
                );
              },
            ),
          ),
        ]),
      ),
    );
  }
}

// ============ STUDENT LEAVE APPLICATION SCREEN ============
class StudentLeaveScreen extends StatefulWidget {
  const StudentLeaveScreen({super.key});
  @override
  State<StudentLeaveScreen> createState() => _StudentLeaveScreenState();
}

class _StudentLeaveScreenState extends State<StudentLeaveScreen> {
  final TextEditingController _reasonController = TextEditingController();
  DateTime? _fromDate;
  DateTime? _toDate;
  bool _submitting = false;
  
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CampusProvider>(context);
    final leaves = provider.getStudentLeaves(provider.currentStudent!.id);
    
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: Column(children: [
          Container(
            padding: const EdgeInsets.all(16),
            child: Column(children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFF1A237E), Color(0xFF283593)]),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(children: [
                  const Text('Apply for Leave', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _reasonController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: 'Reason for leave...',
                      fillColor: Colors.white,
                      filled: true,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(children: [
                    Expanded(
                      child: InkWell(
                        onTap: () async {
                          DateTime? picked = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now().add(const Duration(days: 60)),
                          );
                          if (picked != null) setState(() => _fromDate = picked);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                            Icon(Icons.calendar_today, color: Colors.grey.shade600),
                            const SizedBox(width: 8),
                            Text(_fromDate == null ? 'From Date' : DateFormat('dd/MM/yyyy').format(_fromDate!)),
                          ]),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: InkWell(
                        onTap: () async {
                          DateTime? picked = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now().add(const Duration(days: 1)),
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now().add(const Duration(days: 60)),
                          );
                          if (picked != null) setState(() => _toDate = picked);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                            Icon(Icons.calendar_today, color: Colors.grey.shade600),
                            const SizedBox(width: 8),
                            Text(_toDate == null ? 'To Date' : DateFormat('dd/MM/yyyy').format(_toDate!)),
                          ]),
                        ),
                      ),
                    ),
                  ]),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _submitting ? null : () => _submitLeave(provider),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: _submitting
                          ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                          : const Text('SUBMIT REQUEST', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ]),
              ),
            ]),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              const Text('My Leave History', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text(' requests', style: TextStyle(color: Colors.grey)),
            ]),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: leaves.isEmpty
                ? const Center(child: Text('No leave applications yet'))
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: leaves.length,
                    itemBuilder: (ctx, i) {
                      final l = leaves[i];
                      return AnimatedCard(
                        delay: i * 50,
                        child: Card(
                          elevation: 3,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: l.status == 'Approved' ? Colors.green : (l.status == 'Rejected' ? Colors.red : Colors.orange),
                                width: 2,
                              ),
                            ),
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: l.status == 'Approved' ? Colors.green : (l.status == 'Rejected' ? Colors.red : Colors.orange),
                                child: Icon(
                                  l.status == 'Approved' ? Icons.check : (l.status == 'Rejected' ? Icons.close : Icons.pending),
                                  color: Colors.white,
                                ),
                              ),
                              title: Text(' day(s) leave', style: const TextStyle(fontWeight: FontWeight.bold)),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(' - '),
                                  Text('Reason: ', style: const TextStyle(fontSize: 12)),
                                  if (l.facultyRemarks != null)
                                    Text('Remarks: ', style: TextStyle(fontSize: 12, color: Colors.blue)),
                                ],
                              ),
                              trailing: Chip(
                                label: Text(l.status),
                                backgroundColor: l.status == 'Approved' ? Colors.green.shade100 : (l.status == 'Rejected' ? Colors.red.shade100 : Colors.orange.shade100),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ]),
      ),
    );
  }
  
  void _submitLeave(CampusProvider provider) async {
    if (_reasonController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please enter reason'), backgroundColor: Colors.orange));
      return;
    }
    if (_fromDate == null || _toDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please select dates'), backgroundColor: Colors.orange));
      return;
    }
    if (_toDate!.isBefore(_fromDate!)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('To date must be after from date'), backgroundColor: Colors.red));
      return;
    }
    
    setState(() => _submitting = true);
    await Future.delayed(const Duration(milliseconds: 500));
    provider.applyLeave(_reasonController.text, _fromDate!, _toDate!);
    setState(() {
      _submitting = false;
      _reasonController.clear();
      _fromDate = null;
      _toDate = null;
    });
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Leave application submitted!'), backgroundColor: Colors.green));
  }
}

// ============ STUDENT HOME SCREEN ============
class StudentHomeScreen extends StatelessWidget {
  const StudentHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CampusProvider>(context);
    final student = provider.currentStudent!;
    final topStudents = provider.getTopStudents();
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(children: [
        AnimatedCard(
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF1A237E), Color(0xFF283593)]),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Row(children: [
              const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 45)),
              const SizedBox(width: 16),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Hey, !', style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                Text(student.rollNumber, style: const TextStyle(color: Colors.white70)),
                Text('Level  •  XP', style: const TextStyle(color: Colors.white70)),
              ])),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: Colors.amber.withOpacity(0.2), borderRadius: BorderRadius.circular(12)),
                child: Column(children: [
                  const Text('XP', style: TextStyle(color: Colors.white60, fontSize: 10)),
                  Text('', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ]),
              ),
            ]),
          ),
        ),
        const SizedBox(height: 24),
        AnimatedCard(delay: 100,
          child: Row(children: [
            Expanded(child: _buildStatCard('Courses', '', Icons.book, Colors.blue)),
            Expanded(child: _buildStatCard('CGPA', '8.5', Icons.star, Colors.amber)),
            Expanded(child: _buildStatCard('Clubs', '', Icons.people, Colors.green)),
          ]),
        ),
        const SizedBox(height: 24),
        AnimatedCard(delay: 200,
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Quick Stats', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                LinearProgressIndicator(value: student.xpPoints / 1000, backgroundColor: Colors.grey.shade200, minHeight: 8, borderRadius: BorderRadius.circular(4)),
                const SizedBox(height: 8),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('/1000 XP', style: const TextStyle(fontSize: 12)),
                  Text('Level ', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                ]),
              ]),
            ),
          ),
        ),
        const SizedBox(height: 24),
        AnimatedCard(delay: 300,
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('🏆 Top Performers', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                ...List.generate(topStudents.length > 3 ? 3 : topStudents.length, (index) {
                  final s = topStudents[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(children: [
                      Text('', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(width: 12),
                      Expanded(child: Text(s.name)),
                      Text(' XP', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
                    ]),
                  );
                }),
              ]),
            ),
          ),
        ),
      ]),
    );
  }
  
  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          Icon(icon, size: 32, color: color),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ]),
      ),
    );
  }
}

// ============ STUDENT COURSES SCREEN ============
class StudentCoursesScreen extends StatelessWidget {
  const StudentCoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CampusProvider>(context);
    final enrollments = provider.enrollments;
    
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: enrollments.length,
      itemBuilder: (ctx, i) {
        final c = enrollments[i];
        return AnimatedCard(
          delay: i * 50,
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: ExpansionTile(
              leading: CircleAvatar(
                backgroundColor: c.attendancePercentage >= 75 ? Colors.green : Colors.orange,
                child: Text('%', style: const TextStyle(color: Colors.white, fontSize: 12)),
              ),
              title: Text(c.courseName, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('Faculty: '),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(children: [
                    _buildDetailRow('Attendance', '/ classes (%)'),
                    const Divider(),
                    _buildDetailRow('Assignments', '/100'),
                    const Divider(),
                    _buildDetailRow('Exam Score', '/100'),
                    const Divider(),
                    _buildDetailRow('Overall', '/100'),
                    const Divider(),
                    _buildDetailRow('Grade', c.grade),
                  ]),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
  
  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ]),
    );
  }
}

// ============ STUDENT CLUBS SCREEN ============
class StudentClubsScreen extends StatelessWidget {
  const StudentClubsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CampusProvider>(context);
    
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: provider.clubs.length,
      itemBuilder: (ctx, i) {
        final club = provider.clubs[i];
        return AnimatedCard(
          delay: i * 50,
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: club.isJoined ? Colors.green : const Color(0xFF1A237E),
                child: Icon(club.isJoined ? Icons.check : Icons.add, color: Colors.white),
              ),
              title: Text(club.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(' members • '),
              trailing: club.isJoined
                  ? const Chip(label: Text('Joined'), backgroundColor: Colors.green)
                  : ElevatedButton(
                      onPressed: () => provider.joinClub(club.id),
                      child: const Text('Join'),
                    ),
            ),
          ),
        );
      },
    );
  }
}

// ============ STUDENT EVENTS SCREEN ============
class StudentEventsScreen extends StatelessWidget {
  const StudentEventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CampusProvider>(context);
    
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: provider.events.length,
      itemBuilder: (ctx, i) {
        final event = provider.events[i];
        final daysLeft = event.date.difference(DateTime.now()).inDays;
        return AnimatedCard(
          delay: i * 50,
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: _getCategoryColor(event.category).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(child: Text('', style: TextStyle(color: _getCategoryColor(event.category), fontWeight: FontWeight.bold, fontSize: 18))),
              ),
              title: Text(event.title, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(' •  •  joined'),
              trailing: event.isRegistered
                  ? const Chip(label: Text('Registered'), backgroundColor: Colors.green)
                  : ElevatedButton(
                      onPressed: () => provider.registerForEvent(event.id),
                      child: const Text('Register'),
                    ),
            ),
          ),
        );
      },
    );
  }
  
  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Academic': return Colors.blue;
      case 'Cultural': return Colors.purple;
      case 'Technical': return Colors.orange;
      case 'Placement': return Colors.green;
      default: return Colors.grey;
    }
  }
}

// ============ STUDENT PROFILE SCREEN ============
class StudentProfileScreen extends StatelessWidget {
  const StudentProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CampusProvider>(context);
    final s = provider.currentStudent!;
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(children: [
        AnimatedCard(
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF1A237E), Color(0xFF283593)]),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(children: [
              const CircleAvatar(radius: 50, child: Icon(Icons.person, size: 55)),
              const SizedBox(height: 16),
              Text(s.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
              Text(s.rollNumber, style: const TextStyle(color: Colors.white70)),
              Text(' • Semester ', style: const TextStyle(color: Colors.white70)),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _buildBadge('Level ', Icons.emoji_events, Colors.amber),
                  _buildBadge(' XP', Icons.star, Colors.blue),
                  _buildBadge('Hostel', Icons.home, Colors.green),
                ],
              ),
            ]),
          ),
        ),
        const SizedBox(height: 20),
        AnimatedCard(delay: 100,
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(children: [
                _buildProfileDetail('Email', s.email),
                _buildProfileDetail('Phone', s.phone),
                _buildProfileDetail('Hostel', s.hostelName),
                _buildProfileDetail('Room No', ''),
                _buildProfileDetail('Skills', s.skills.join(', ')),
              ]),
            ),
          ),
        ),
      ]),
    );
  }
  
  Widget _buildBadge(String text, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(color: color.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
      child: Row(children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 4),
        Text(text, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
      ]),
    );
  }
  
  Widget _buildProfileDetail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SizedBox(width: 100, child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold))),
        Expanded(child: Text(value)),
      ]),
    );
  }
}

// ============ FACULTY DASHBOARD ============
class FacultyDashboard extends StatefulWidget {
  const FacultyDashboard({super.key});
  @override
  State<FacultyDashboard> createState() => _FacultyDashboardState();
}

class _FacultyDashboardState extends State<FacultyDashboard> {
  int _selectedIndex = 0;
  
  @override
  Widget build(BuildContext context) {
    final screens = [
      const FacultyHomeScreen(),
      const FacultyStudentsScreen(),
      const FacultyLeaveRequestsScreen(),
      const FacultyProfileScreen(),
    ];
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Faculty Portal', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
        actions: [
          IconButton(icon: const Icon(Icons.logout), onPressed: () {
            Provider.of<CampusProvider>(context, listen: false).logout();
            Navigator.pushReplacementNamed(context, '/login');
          }),
        ],
      ),
      body: screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (i) => setState(() => _selectedIndex = i),
        backgroundColor: Colors.white,
        height: 70,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.people), label: 'Students'),
          NavigationDestination(icon: Icon(Icons.event_note), label: 'Leaves'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

// ============ FACULTY LEAVE REQUESTS SCREEN ============
class FacultyLeaveRequestsScreen extends StatelessWidget {
  const FacultyLeaveRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CampusProvider>(context);
    final pendingLeaves = provider.getPendingLeaves();
    
    return Scaffold(
      body: pendingLeaves.isEmpty
          ? const Center(child: Text('No pending leave requests'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: pendingLeaves.length,
              itemBuilder: (ctx, i) {
                final l = pendingLeaves[i];
                final student = provider.students.firstWhere((s) => s.id == l.studentId);
                final TextEditingController remarksCtrl = TextEditingController();
                
                return AnimatedCard(
                  delay: i * 50,
                  child: Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(children: [
                          CircleAvatar(
                            backgroundColor: Colors.orange,
                            child: Text(student.name[0], style: const TextStyle(color: Colors.white)),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(student.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                              Text(student.rollNumber, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                            ]),
                          ),
                          Chip(
                            label: Text(l.status),
                            backgroundColor: Colors.orange.shade100,
                          ),
                        ]),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text('Reason: ', style: const TextStyle(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            Text('From: '),
                            Text('To: '),
                            Text('Days:  day(s)'),
                          ]),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: remarksCtrl,
                          decoration: InputDecoration(
                            hintText: 'Add remarks...',
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                _showConfirmDialog(context, provider, l.id, remarksCtrl.text, 'approve');
                              },
                              style: ElevatedButton.styleFrom(backgroundColor: Colors.green, padding: const EdgeInsets.symmetric(vertical: 12)),
                              child: const Text('APPROVE', style: TextStyle(color: Colors.white)),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                _showConfirmDialog(context, provider, l.id, remarksCtrl.text, 'reject');
                              },
                              style: ElevatedButton.styleFrom(backgroundColor: Colors.red, padding: const EdgeInsets.symmetric(vertical: 12)),
                              child: const Text('REJECT', style: TextStyle(color: Colors.white)),
                            ),
                          ),
                        ]),
                      ]),
                    ),
                  ),
                );
              },
            ),
    );
  }
  
  void _showConfirmDialog(BuildContext context, CampusProvider provider, String leaveId, String remarks, String action) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(action == 'approve' ? 'Approve Leave' : 'Reject Leave'),
        content: Text('Are you sure you want to  this leave request?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if (action == 'approve') {
                provider.approveLeave(leaveId, remarks.isEmpty ? 'Approved' : remarks);
              } else {
                provider.rejectLeave(leaveId, remarks.isEmpty ? 'Rejected' : remarks);
              }
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Leave d successfully'), backgroundColor: action == 'approve' ? Colors.green : Colors.red),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: action == 'approve' ? Colors.green : Colors.red),
            child: Text(action.toUpperCase()),
          ),
        ],
      ),
    );
  }
}

// ============ FACULTY HOME SCREEN ============
class FacultyHomeScreen extends StatelessWidget {
  const FacultyHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CampusProvider>(context);
    final faculty = provider.currentFaculty!;
    final topFaculty = provider.getTopFaculty();
    final pendingLeaves = provider.getPendingLeaves();
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(children: [
        AnimatedCard(
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF1A237E), Color(0xFF283593)]),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Row(children: [
              const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 45)),
              const SizedBox(width: 16),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Welcome, !', style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                Text(faculty.designation, style: const TextStyle(color: Colors.white70)),
                Text(faculty.department, style: const TextStyle(color: Colors.white70)),
              ])),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: Colors.amber.withOpacity(0.2), borderRadius: BorderRadius.circular(12)),
                child: Column(children: [
                  const Text('Rating', style: TextStyle(color: Colors.white60, fontSize: 10)),
                  Text('', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ]),
              ),
            ]),
          ),
        ),
        const SizedBox(height: 24),
        AnimatedCard(delay: 100,
          child: Row(children: [
            Expanded(child: _buildStatCard('Students', '', Icons.people, Colors.blue)),
            Expanded(child: _buildStatCard('Courses', '4', Icons.book, Colors.green)),
            Expanded(child: _buildStatCard('Mentored', '', Icons.school, Colors.orange)),
          ]),
        ),
        const SizedBox(height: 24),
        AnimatedCard(delay: 200,
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: InkWell(
              onTap: () {},
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.orange.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.event_note, color: Colors.orange, size: 30),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      const Text('Pending Leave Requests', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      Text(' leave requests awaiting your approval', style: const TextStyle(color: Colors.grey)),
                    ]),
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text('', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ]),
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        AnimatedCard(delay: 300,
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('🏆 Top Faculty', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                ...List.generate(topFaculty.length > 3 ? 3 : topFaculty.length, (index) {
                  final f = topFaculty[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(children: [
                      Text('', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(width: 12),
                      Expanded(child: Text(f.name)),
                      const Icon(Icons.star, size: 16, color: Colors.amber),
                      Text(' ', style: const TextStyle(fontWeight: FontWeight.bold)),
                    ]),
                  );
                }),
              ]),
            ),
          ),
        ),
      ]),
    );
  }
  
  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          Icon(icon, size: 32, color: color),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ]),
      ),
    );
  }
}

// ============ FACULTY STUDENTS SCREEN ============
class FacultyStudentsScreen extends StatelessWidget {
  const FacultyStudentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CampusProvider>(context);
    
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: provider.students.length,
      itemBuilder: (ctx, i) {
        final s = provider.students[i];
        return AnimatedCard(
          delay: i * 50,
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: const Color(0xFF1A237E),
                child: Text(s.name[0], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              title: Text(s.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(' •  • Sem '),
              trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                Chip(label: Text('Level '), backgroundColor: Colors.blue.shade100),
                const SizedBox(width: 8),
                Chip(label: Text(' XP'), backgroundColor: Colors.amber.shade100),
              ]),
              onTap: () => _showStudentDetails(context, s),
            ),
          ),
        );
      },
    );
  }
  
  void _showStudentDetails(BuildContext context, StudentProfile s) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Center(child: Text('Student Details', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
            const SizedBox(height: 20),
            _detailRow('Name', s.name),
            _detailRow('Roll Number', s.rollNumber),
            _detailRow('Department', s.department),
            _detailRow('Semester', ''),
            _detailRow('Hostel', s.hostelName),
            _detailRow('Room', ''),
            _detailRow('Level', ''),
            _detailRow('XP Points', ''),
            _detailRow('Skills', s.skills.join(', ')),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1A237E)),
                child: const Text('Close', style: TextStyle(color: Colors.white)),
              ),
            ),
          ]),
        ),
      ),
    );
  }
  
  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SizedBox(width: 100, child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold))),
        Expanded(child: Text(value)),
      ]),
    );
  }
}

// ============ FACULTY PROFILE SCREEN ============
class FacultyProfileScreen extends StatelessWidget {
  const FacultyProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CampusProvider>(context);
    final f = provider.currentFaculty!;
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(children: [
        AnimatedCard(
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF1A237E), Color(0xFF283593)]),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(children: [
              const CircleAvatar(radius: 50, child: Icon(Icons.person, size: 55)),
              const SizedBox(height: 16),
              Text(f.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
              Text(f.designation, style: const TextStyle(color: Colors.white70)),
              Text(f.department, style: const TextStyle(color: Colors.white70)),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _buildBadge(' ★', Icons.star, Colors.amber),
                  _buildBadge(' Students', Icons.people, Colors.blue),
                ],
              ),
            ]),
          ),
        ),
        const SizedBox(height: 20),
        AnimatedCard(delay: 100,
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(children: [
                _buildDetail('Email', f.email),
                _buildDetail('Phone', f.phone),
                _buildDetail('Cabin', f.cabinNumber),
                _buildDetail('Publications', f.publications.join('\n')),
                _buildDetail('Courses', f.courses.join(', ')),
                _buildDetail('Achievements', f.achievements.join('\n')),
              ]),
            ),
          ),
        ),
      ]),
    );
  }
  
  Widget _buildBadge(String text, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(color: color.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
      child: Row(children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 4),
        Text(text, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
      ]),
    );
  }
  
  Widget _buildDetail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF1A237E))),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontSize: 13)),
        const Divider(),
      ]),
    );
  }
}

// ============ MAIN ============
void main() {
  runApp(ChangeNotifierProvider(create: (_) => CampusProvider(), child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CampusProvider>(
      builder: (ctx, provider, _) => MaterialApp(
        title: 'NOVA Campus Connect',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: GoogleFonts.poppins().fontFamily,
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1A237E)),
          appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF1A237E), foregroundColor: Colors.white, elevation: 0),
        ),
        initialRoute: '/splash',
        routes: {
          '/splash': (context) => const SplashScreen(),
          '/login': (context) => const LoginScreen(),
          '/home': (context) => provider.userRole == 'faculty' ? const FacultyDashboard() : const StudentDashboard(),
        },
      ),
    );
  }
}
