import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

void main() {
  runApp(MyApp());
}

// ================= APP =================
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Color(0xFF0B1120),
      ),

      home: MainPage(),
    );
  }
}

// ================= MODEL =================
class Pertemuan {
  final String title;
  final String subtitle;
  final IconData icon;

  Pertemuan({
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}

// ================= MAIN PAGE =================
class MainPage extends StatefulWidget {
  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {

  int currentIndex = 0;

  final List<Pertemuan> pertemuan = [

    Pertemuan(
      title: "Pertemuan 1",
      subtitle: "Pengenalan Android",
      icon: Icons.android,
    ),

    Pertemuan(
      title: "Pertemuan 2",
      subtitle: "Widget & Button",
      icon: Icons.smart_button,
    ),

    Pertemuan(
      title: "Pertemuan 3",
      subtitle: "Activity & Intent",
      icon: Icons.open_in_new,
    ),

    Pertemuan(
      title: "Pertemuan 4",
      subtitle: "Toast & AlertDialog",
      icon: Icons.notifications_active,
    ),

    Pertemuan(
      title: "Pertemuan 5",
      subtitle: "ListView",
      icon: Icons.list_alt,
    ),

    Pertemuan(
      title: "Pertemuan 6",
      subtitle: "Checkbox",
      icon: Icons.check_box,
    ),

    Pertemuan(
      title: "Pertemuan 7",
      subtitle: "Radio Button",
      icon: Icons.radio_button_checked,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: currentIndex == 0
          ? buildMateriPage()
          : buildProfilePage(),

      bottomNavigationBar: Container(
        margin: EdgeInsets.all(15),

        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),

          borderRadius: BorderRadius.circular(25),

          border: Border.all(
            color: Colors.white10,
          ),
        ),

        child: SalomonBottomBar(
          currentIndex: currentIndex,

          onTap: (i) {
            setState(() {
              currentIndex = i;
            });
          },

          items: [

            SalomonBottomBarItem(
              icon: Icon(Icons.dashboard),
              title: Text("Materi"),
              selectedColor: Colors.blueAccent,
            ),

            SalomonBottomBarItem(
              icon: Icon(Icons.person),
              title: Text("Profile"),
              selectedColor: Colors.blueAccent,
            ),
          ],
        ),
      ),
    );
  }

  // ================= MATERI PAGE =================
  Widget buildMateriPage() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Text(
              "Flutter Learning",

              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 8),

            Text(
              "Interactive mini challenges",
              style: TextStyle(
                color: Colors.white60,
              ),
            ),

            SizedBox(height: 30),

            Expanded(
              child: ListView.builder(
                itemCount: pertemuan.length,

                itemBuilder: (context, index) {

                  final item = pertemuan[index];

                  return TweenAnimationBuilder(
                    tween: Tween(
                      begin: 0.0,
                      end: 1.0,
                    ),

                    duration: Duration(
                      milliseconds: 500 + (index * 100),
                    ),

                    builder: (context, value, child) {

                      return Transform.translate(
                        offset: Offset(
                          0,
                          50 * (1 - value),
                        ),

                        child: Opacity(
                          opacity: value,
                          child: child,
                        ),
                      );
                    },

                    child: GestureDetector(

                      onTap: () {
                        Navigator.push(
                          context,

                          PageRouteBuilder(
                            transitionDuration:
                            Duration(milliseconds: 500),

                            pageBuilder: (_, __, ___) =>
                                DetailPage(data: item),

                            transitionsBuilder:
                                (_, animation, __, child) {

                              return FadeTransition(
                                opacity: animation,
                                child: child,
                              );
                            },
                          ),
                        );
                      },

                      child: glassCard(

                        child: Row(
                          children: [

                            Container(
                              width: 60,
                              height: 60,

                              decoration: BoxDecoration(
                                color: Colors.blueAccent
                                    .withOpacity(0.15),

                                borderRadius:
                                BorderRadius.circular(18),
                              ),

                              child: Icon(
                                item.icon,
                                color: Colors.blueAccent,
                                size: 30,
                              ),
                            ),

                            SizedBox(width: 18),

                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,

                                children: [

                                  Text(
                                    item.title,

                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),

                                  SizedBox(height: 5),

                                  Text(
                                    item.subtitle,

                                    style: TextStyle(
                                      color: Colors.white60,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.white38,
                              size: 18,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= PROFILE PAGE =================
  Widget buildProfilePage() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [

            SizedBox(height: 25),

            Hero(
              tag: "profile",

              child: Container(
                padding: EdgeInsets.all(4),

                decoration: BoxDecoration(
                  shape: BoxShape.circle,

                  border: Border.all(
                    color: Colors.blueAccent,
                    width: 2,
                  ),
                ),

                child: CircleAvatar(
                  radius: 65,
                  backgroundImage:
                  AssetImage(
                    "assets/mirror karina.jpg",
                  ),
                ),
              ),
            ),

            SizedBox(height: 25),

            Text(
              "Aria Kusuma Dinata",

              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 8),

            Text(
              "Mobile App Developer",

              style: TextStyle(
                color: Colors.white60,
                fontSize: 16,
              ),
            ),

            SizedBox(height: 35),

            glassCard(
              child: Column(
                children: [

                  profileTile(
                    Icons.badge_outlined,
                    "NIM",
                    "241011700317",
                  ),

                  Divider(color: Colors.white10),

                  profileTile(
                    Icons.email_outlined,
                    "Email",
                    "aria@email.com",
                  ),

                  Divider(color: Colors.white10),

                  profileTile(
                    Icons.phone_outlined,
                    "Phone",
                    "08123456789",
                  ),
                ],
              ),
            ),

            SizedBox(height: 15),

            glassCard(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  Text(
                    "About",

                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 15),

                  Text(
                    "Passionate in building modern mobile applications "
                        "with clean UI design and interactive user experience.",

                    style: TextStyle(
                      color: Colors.white70,
                      height: 1.7,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= DETAIL PAGE =================
class DetailPage extends StatelessWidget {

  final Pertemuan data;

  const DetailPage({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            Text(
              data.title,

              style: TextStyle(
                color: Colors.blueAccent,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 8),

            Text(
              data.subtitle,

              style: TextStyle(
                color: Colors.white60,
                fontSize: 17,
              ),
            ),

            SizedBox(height: 30),

            Expanded(
              child: SingleChildScrollView(
                child: buildChallenge(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildChallenge() {

    switch (data.subtitle) {

      case "Pengenalan Android":
        return AndroidChallenge();

      case "Widget & Button":
        return ButtonChallenge();

      case "Activity & Intent":
        return IntentChallenge();

      case "Toast & AlertDialog":
        return ToastChallenge();

      case "ListView":
        return ListChallenge();

      case "Checkbox":
        return CheckboxChallenge();

      case "Radio Button":
        return RadioChallenge();

      default:
        return SizedBox();
    }
  }
}

// ================= GLASS CARD =================
Widget glassCard({
  required Widget child,
}) {
  return Container(
    margin: EdgeInsets.only(bottom: 18),

    child: ClipRRect(
      borderRadius: BorderRadius.circular(28),

      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 15,
          sigmaY: 15,
        ),

        child: Container(
          padding: EdgeInsets.all(20),

          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.06),

            borderRadius: BorderRadius.circular(28),

            border: Border.all(
              color: Colors.white10,
            ),
          ),

          child: child,
        ),
      ),
    ),
  );
}

// ================= PROFILE TILE =================
Widget profileTile(
    IconData icon,
    String title,
    String subtitle,
    ) {
  return Padding(
    padding: const EdgeInsets.symmetric(
      vertical: 12,
    ),

    child: Row(
      children: [

        Container(
          width: 45,
          height: 45,

          decoration: BoxDecoration(
            color:
            Colors.blueAccent.withOpacity(0.12),

            borderRadius:
            BorderRadius.circular(14),
          ),

          child: Icon(
            icon,
            color: Colors.blueAccent,
            size: 22,
          ),
        ),

        SizedBox(width: 16),

        Expanded(
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              Text(
                title,

                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 13,
                ),
              ),

              SizedBox(height: 4),

              Text(
                subtitle,

                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

// ================= PERTEMUAN 1 =================
class AndroidChallenge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return glassCard(
      child: Column(
        children: [

          Container(
            width: 90,
            height: 90,

            decoration: BoxDecoration(
              color: Colors.greenAccent
                  .withOpacity(0.15),

              borderRadius:
              BorderRadius.circular(25),
            ),

            child: Icon(
              Icons.android,
              size: 55,
              color: Colors.greenAccent,
            ),
          ),

          SizedBox(height: 25),

          Text(
            "Pengenalan Android",

            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 15),

          Text(
            "Android adalah sistem operasi mobile "
                "berbasis Linux yang digunakan pada "
                "smartphone dan tablet.",

            textAlign: TextAlign.center,

            style: TextStyle(
              color: Colors.white70,
              height: 1.8,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}

// ================= PERTEMUAN 2 =================
class ButtonChallenge extends StatefulWidget {
  @override
  State<ButtonChallenge> createState() =>
      _ButtonChallengeState();
}

class _ButtonChallengeState
    extends State<ButtonChallenge> {

  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return glassCard(
      child: Column(
        children: [

          Text(
            "Counter App",

            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 25),

          AnimatedContainer(
            duration:
            Duration(milliseconds: 300),

            width: 130,
            height: 130,

            decoration: BoxDecoration(
              shape: BoxShape.circle,

              color: Colors.blueAccent
                  .withOpacity(0.15),
            ),

            child: Center(
              child: Text(
                "$counter",

                style: TextStyle(
                  fontSize: 45,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
            ),
          ),

          SizedBox(height: 30),

          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor:
              Colors.blueAccent,
            ),

            onPressed: () {
              setState(() {
                counter++;
              });
            },

            icon: Icon(Icons.add),
            label: Text("Tambah"),
          ),
        ],
      ),
    );
  }
}

// ================= PERTEMUAN 3 =================
class IntentChallenge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return glassCard(
      child: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => SuccessPage(),
              ),
            );
          },
          child: Text("Pindah Halaman"),
        ),
      ),
    );
  }
}

class SuccessPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          "Berhasil pindah halaman 🚀",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

// ================= PERTEMUAN 4 =================
class ToastChallenge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return glassCard(
      child: Column(
        children: [

          ElevatedButton(
            onPressed: () {

              ScaffoldMessenger.of(context)
                  .showSnackBar(
                SnackBar(
                  content: Text("Toast muncul 👋"),
                ),
              );
            },

            child: Text("Show Toast"),
          ),

          SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {

              showDialog(
                context: context,

                builder: (_) => AlertDialog(
                  backgroundColor:
                  Color(0xFF161B22),

                  title: Text("Alert Dialog"),

                  content: Text(
                    "Apakah kamu yakin?",
                  ),

                  actions: [

                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },

                      child: Text("Batal"),
                    ),

                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },

                      child: Text("OK"),
                    ),
                  ],
                ),
              );
            },

            child: Text("Show Dialog"),
          ),
        ],
      ),
    );
  }
}

// ================= PERTEMUAN 5 =================
class ListChallenge extends StatefulWidget {
  @override
  State<ListChallenge> createState() =>
      _ListChallengeState();
}

class _ListChallengeState
    extends State<ListChallenge> {

  final List<String> anime = [
    "Naruto",
    "One Piece",
    "Attack on Titan",
  ];

  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return glassCard(
      child: Column(
        children: [

          TextField(
            controller: controller,

            decoration: InputDecoration(
              hintText: "Tambah Anime",

              filled: true,
              fillColor: Colors.white10,

              border: OutlineInputBorder(
                borderRadius:
                BorderRadius.circular(18),

                borderSide: BorderSide.none,
              ),
            ),
          ),

          SizedBox(height: 15),

          ElevatedButton(
            onPressed: () {

              if (controller.text.isNotEmpty) {

                setState(() {
                  anime.add(controller.text);
                });

                controller.clear();
              }
            },

            child: Text("Tambah Anime"),
          ),

          SizedBox(height: 25),

          ...anime.map((e) {

            return Container(
              margin: EdgeInsets.only(bottom: 12),
              padding: EdgeInsets.all(16),

              decoration: BoxDecoration(
                color: Colors.white10,

                borderRadius:
                BorderRadius.circular(18),
              ),

              child: Text(e),
            );
          }).toList(),
        ],
      ),
    );
  }
}

// ================= PERTEMUAN 6 =================
class CheckboxChallenge extends StatefulWidget {
  @override
  State<CheckboxChallenge> createState() =>
      _CheckboxChallengeState();
}

class _CheckboxChallengeState
    extends State<CheckboxChallenge> {

  bool flutter = false;
  bool android = false;

  @override
  Widget build(BuildContext context) {
    return glassCard(
      child: Column(
        children: [

          CheckboxListTile(
            activeColor: Colors.blueAccent,

            value: flutter,

            onChanged: (v) {
              setState(() {
                flutter = v!;
              });
            },

            title: Text("Flutter"),
          ),

          CheckboxListTile(
            activeColor: Colors.blueAccent,

            value: android,

            onChanged: (v) {
              setState(() {
                android = v!;
              });
            },

            title: Text("Android"),
          ),
        ],
      ),
    );
  }
}

// ================= PERTEMUAN 7 =================
class RadioChallenge extends StatefulWidget {
  @override
  State<RadioChallenge> createState() =>
      _RadioChallengeState();
}

class _RadioChallengeState
    extends State<RadioChallenge> {

  String pilihan = "Flutter";

  @override
  Widget build(BuildContext context) {
    return glassCard(
      child: Column(
        children: [

          RadioListTile(
            activeColor: Colors.blueAccent,

            value: "Flutter",
            groupValue: pilihan,

            onChanged: (v) {
              setState(() {
                pilihan = v!;
              });
            },

            title: Text("Flutter"),
          ),

          RadioListTile(
            activeColor: Colors.blueAccent,

            value: "Android",
            groupValue: pilihan,

            onChanged: (v) {
              setState(() {
                pilihan = v!;
              });
            },

            title: Text("Android"),
          ),
        ],
      ),
    );
  }
}