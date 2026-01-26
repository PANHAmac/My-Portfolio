import 'package:flutter/material.dart';

class CVProjectAboutMe extends StatefulWidget {
  const CVProjectAboutMe({super.key});

  @override
  State<CVProjectAboutMe> createState() => _CVProjectAboutMeState();
}

class _CVProjectAboutMeState extends State<CVProjectAboutMe>
    with SingleTickerProviderStateMixin {
  bool isDarkMode = false;

  late AnimationController _controller;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fade = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    _slide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5F6FA),
        primarySwatch: Colors.blueGrey,
      ),
      darkTheme: ThemeData.dark(),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('My CV'),
          actions: [
            IconButton(
              icon: Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode),
              onPressed: () => setState(() => isDarkMode = !isDarkMode),
            ),
          ],
        ),
        body: FadeTransition(
          opacity: _fade,
          child: SlideTransition(
            position: _slide,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // ================= HEADER =================
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 42),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color.fromARGB(255, 231, 121, 220),
                          Color.fromARGB(255, 95, 155, 234),
                        ],
                      ),
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(28),
                      ),
                    ),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 52,
                          backgroundColor: Colors.white,
                          child: const CircleAvatar(
                            radius: 48,
                            backgroundImage:
                                AssetImage('assets/MyprofessionalPhoto.jpg'),
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'YORN SOVANPANHA',
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 1.3,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Telecommunication & Networking Engineer',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Aspiring Cloud & Network Engineer',
                          style: TextStyle(
                            color: Colors.white60,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _section('About Me', Icons.person_outline),
                        _card(
                          "I am a dedicated third-year student at the Institute of Technology of Cambodia, "
                          "pursuing a bachelor's degree in Telecommunications and Network Engineering. "
                          "I am passionate about learning new technologies and solving technical problems.",
                        ),
                        _section('Education', Icons.school_outlined),
                        _info(
                          'Bachelor of Telecommunication & Networking Engineering',
                          'Institute of Technology of Cambodia (ITC)\nExpected Graduation: 2027',
                        ),
                        _section('Technical Skills', Icons.build_outlined),
                        _chips([
                          'Networking Fundamentals',
                          'Router & Switch Configuration',
                          'MATLAB',
                          'Simulink',
                          'Arduino IDE'
                        ]),
                        _section('Soft Skills', Icons.psychology_outlined),
                        _chips([
                          'Communication',
                          'Problem Solving',
                          'Teamwork',
                          'Time Management',
                          'Adaptability',
                        ], soft: true),
                        _section('Projects', Icons.work_outline),
                        _info(
                          'Flutter Mini Projects',
                          'Developed multiple Flutter applications focusing on UI design, animations, and state management.',
                        ),
                        _info(
                          'Network Configuration Labs',
                          'Configured routers and switches, and applied basic network security.',
                        ),
                        _section('Contact', Icons.contact_mail_outlined),
                        _contact(
                            Icons.email_outlined, 'yonsovanpanha093@gmail.com'),
                        _contact(Icons.code_outlined, 'github.com/PANHAmac'),
                        _contact(Icons.phone_outlined, '+855 88 90 36 047'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ================= HELPERS =================

  Widget _section(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Icon(icon, color: const Color.fromARGB(255, 231, 121, 220)),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _card(String text) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(text, textAlign: TextAlign.justify),
      ),
    );
  }

  Widget _info(String title, String subtitle) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
      ),
    );
  }

  ///  FIXED CHIP OPACITY FOR LIGHT & DARK MODE
  Widget _chips(List<String> items, {bool soft = false}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Wrap(
          spacing: 8,
          runSpacing: 8,
          children: items.map((e) {
            return Chip(
              label: Text(
                e,
                style: TextStyle(
                  color: isDark ? Colors.white : Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
              backgroundColor: soft
                  ? const Color.fromARGB(255, 253, 137, 137)
                  : const Color.fromARGB(255, 183, 161, 248),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _contact(IconData icon, String value) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        leading: Icon(icon, color: Colors.blueGrey),
        title: Text(value),
      ),
    );
  }
}
