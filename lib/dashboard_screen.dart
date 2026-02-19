import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class DashBoardScreen extends StatefulWidget {
  DashBoardScreen({super.key});

  @override
  State<DashBoardScreen> createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends State<DashBoardScreen> {
  final List dashboardData = const [
    {
      'id': 1,
      'title': 'Videos',
      'icon': Icons.play_arrow,
      'background_color': Colors.deepOrange,
    },
    {
      'id': 2,
      'title': 'Subjects',
      'icon': Icons.book,
      'background_color': Colors.pink,
    },
    {
      'id': 3,
      'title': 'Chat',
      'icon': Icons.chat,
      'background_color': Colors.purple,
    },
    {
      'id': 4,
      'title': 'Settings',
      'icon': Icons.settings,
      'background_color': Colors.blue,
    },
    {
      'id': 5,
      'title': 'Notes',
      'icon': Icons.note,
      'background_color': Colors.green,
    },
    {
      'id': 6,
      'title': 'Profile',
      'icon': Icons.person,
      'background_color': Colors.orange,
    },
  ];

  void openScreen(int id) {
    Widget page;

    if (id == 1) {
      page = const VideoScreens();
    } else if (id == 2) {
      page = SubjectPage();
    } else if (id == 3) {
      page = ChatPage();
    } else if (id == 4) {
      page = SettingDetailPage();
    } else if (id == 5) {
      page = NotesPage();
    } else {
      page = ProfilePage();
    }

    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/time.jpg"),
                  fit: BoxFit.cover,
                ),
              ),
              child: null,
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Home"),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Profile"),
            ),
          ],
        ),
      ),

      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: Colors.teal,
        centerTitle: true,
        title: const Text("Dashboard", style: TextStyle(color: Colors.white)),
      ),

      body: ListView(
        children: [
          // Header UI
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.teal,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Muskan Sharma',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Welcome back 😊',
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
                CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage("assets/images/hair.jpg"),
                ),
              ],
            ),
          ),

          // Grid Items
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            padding: const EdgeInsets.all(20),
            children: [
              ...dashboardData.map(
                (data) => InkWell(
                  onTap: () {
                    openScreen(data['id']);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.teal.withOpacity(.2),
                          offset: const Offset(0, 5),
                          blurRadius: 6,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: data['background_color'],
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            data['icon'],
                            color: Colors.white,
                            size: 28,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          data['title'],
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class VideoScreens extends StatefulWidget {
  const VideoScreens({super.key});

  @override
  State<VideoScreens> createState() => _VideoScreensState();
}

class _VideoScreensState extends State<VideoScreens> {
  String videoUrl = 'https://www.youtube.com/watch?v=N9zFcs4Gidw';
  YoutubePlayerController? _controller;

  final List<Map<String, String>> videoList = [
    {
      "title": "Flutter Full Course in Hindi",
      "url": "https://www.youtube.com/watch?v=VPvVD8t02U8",
      "views": "5.2M views • 1 year ago",
    },
    {
      "title": "Dart Tutorial for Beginners",
      "url": "https://www.youtube.com/watch?v=Ej_Pcr4uC2Q",
      "views": "2.1M views • 8 months ago",
    },
    {
      "title": "Java Full Course",
      "url": "https://www.youtube.com/watch?v=eIrMbAQSU34",
      "views": "10M views • 2 years ago",
    },
    {
      "title": "Python Full Course",
      "url": "https://www.youtube.com/watch?v=_uQrJ0TkZlc",
      "views": "9.3M views • 1 year ago",
    },
    {
      "title": "C Programming Full Course",
      "url": "https://www.youtube.com/watch?v=KJgsSFOSQv0",
      "views": "3.4M views • 3 years ago",
    },
    {
      "title": "C++ Full Course",
      "url": "https://www.youtube.com/watch?v=vLnPwxZdW4Y",
      "views": "4.8M views • 2 years ago",
    },
    {
      "title": "PHP Full Course",
      "url": "https://www.youtube.com/watch?v=OK_JCtrrv-c",
      "views": "2.9M views • 1 year ago",
    },
    {
      "title": "MongoDB Full Tutorial",
      "url": "https://www.youtube.com/watch?v=ofme2o29ngU",
      "views": "1.2M views • 10 months ago",
    },
  ];

  @override
  void initState() {
    final id = YoutubePlayer.convertUrlToId(videoUrl);
    _controller = YoutubePlayerController(
      initialVideoId: id!,
      flags: const YoutubePlayerFlags(autoPlay: false, mute: false),
    );
    super.initState();
  }

  void playNewVideo(String newUrl) {
    final newId = YoutubePlayer.convertUrlToId(newUrl);
    _controller!.load(newId!);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Video Player")),

      body: Column(
        children: [
          YoutubePlayer(controller: _controller!),

          const SizedBox(height: 10),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              "Recommended Videos",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: ListView.builder(
              itemCount: videoList.length,
              itemBuilder: (context, index) {
                String id = YoutubePlayer.convertUrlToId(
                  videoList[index]["url"]!,
                )!;

                return InkWell(
                  onTap: () => playNewVideo(videoList[index]["url"]!),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    child: Row(
                      children: [
                        // Thumbnail
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            "https://img.youtube.com/vi/$id/0.jpg",
                            width: 140,
                            height: 85,
                            fit: BoxFit.cover,
                          ),
                        ),

                        const SizedBox(width: 12),

                        // Title + views
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                videoList[index]["title"]!,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 5),
                              Text(
                                videoList[index]["views"]!,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class SubjectPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) =>
      Scaffold(appBar: AppBar(title: Text("Subjects")));
}

class ChatPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) =>
      Scaffold(appBar: AppBar(title: Text("Chat")));
}

class SettingDetailPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) =>
      Scaffold(appBar: AppBar(title: Text("Settings")));
}

class NotesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) =>
      Scaffold(appBar: AppBar(title: Text("Notes")));
}

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) =>
      Scaffold(appBar: AppBar(title: Text("Profile")));
}
