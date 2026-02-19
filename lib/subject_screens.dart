import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class SubjectsScreen extends StatelessWidget {
  SubjectsScreen({super.key});

  final List<Map<String, dynamic>> subjects = [
    {
      'name': 'Flutter',
      'level': 'Beginner',
      'videos': 10,
      'description': 'Mobile app development using Flutter.',
    },
    {
      'name': 'Dart',
      'level': 'Beginner',
      'videos': 8,
      'description': 'Programming language used by Flutter.',
    },
    {
      'name': 'Java',
      'level': 'Intermediate',
      'videos': 12,
      'description': 'OOP language for Android & backend.',
    },
    {
      'name': 'Python',
      'level': 'Beginner',
      'videos': 15,
      'description': 'Easy language for data & scripts.',
    },
    {
      'name': 'PHP',
      'level': 'Intermediate',
      'videos': 7,
      'description': 'Web backend development.',
    },
    {
      'name': 'C / C++',
      'level': 'Intermediate',
      'videos': 9,
      'description': 'Base of programming & DSA.',
    },
    {
      'name': 'MongoDB',
      'level': 'Beginner',
      'videos': 6,
      'description': 'NoSQL database for modern apps.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Subjects'), centerTitle: true),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: subjects.length,
        itemBuilder: (context, index) {
          final subject = subjects[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: CircleAvatar(
                child: Text(
                  subject['name'][0], // first letter
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              title: Text(subject['name']),
              subtitle: Text(
                '${subject['level']} • ${subject['videos']} videos\n${subject['description']}',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              isThreeLine: true,
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        ChapterListScreen(subjectName: subject['name']),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

/// ----------------------
///  CHAPTER LIST SCREEN
/// ----------------------
class ChapterListScreen extends StatelessWidget {
  final String subjectName;

  ChapterListScreen({super.key, required this.subjectName});

  // Subject ke hisaab se chapters
  final Map<String, List<String>> chaptersBySubject = {
    'Flutter': [
      'Introduction to Flutter',
      'Widgets Basics',
      'Layouts & Rows/Columns',
      'Stateful vs Stateless',
      'Navigation & Routes',
    ],
    'Dart': [
      'Dart Basics',
      'Variables & Data Types',
      'Functions',
      'Classes & Objects',
    ],
    'Java': ['Intro to Java', 'OOP Concepts', 'Collections Framework'],
    'Python': ['Intro to Python', 'Data Types & List', 'Loops & Functions'],
    'PHP': ['Intro to PHP', 'Forms & GET/POST'],
    'C / C++': ['Intro to C / C++', 'Pointers Basics'],
    'MongoDB': ['Intro to MongoDB', 'CRUD Operations'],
  };

  @override
  Widget build(BuildContext context) {
    final chapters = chaptersBySubject[subjectName] ?? [];

    return Scaffold(
      appBar: AppBar(title: Text(subjectName)),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: chapters.length,
        itemBuilder: (context, index) {
          final chapter = chapters[index];
          return Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 6),
            child: ListTile(
              title: Text(chapter),
              trailing: const Icon(Icons.playlist_play),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => VideoListScreen(
                      subjectName: subjectName,
                      chapterName: chapter,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

/// ----------------------
///  VIDEO LIST SCREEN
/// ----------------------
class VideoListScreen extends StatelessWidget {
  final String subjectName;
  final String chapterName;

  VideoListScreen({
    super.key,
    required this.subjectName,
    required this.chapterName,
  });

  // Yaha apne YouTube videos add karna
  // Key ka format: 'Subject_Chapter'
  final Map<String, List<Map<String, String>>> videosByChapter = {
    'Flutter_Introduction to Flutter': [
      {
        'title': 'What is Flutter? Full Overview',
        'url': 'https://www.youtube.com/watch?v=N9zFcs4Gidw',
      },
      {
        'title': 'Setup Flutter & First App',
        'url': 'https://www.youtube.com/watch?v=1ukSR1GRtMU',
      },
    ],
    'Flutter_Widgets Basics': [
      {
        'title': 'Flutter Basic Widgets Explained',
        'url': 'https://www.youtube.com/watch?v=Kc0O2LcFZ5I',
      },
    ],
    'Dart_Dart Basics': [
      {
        'title': 'Dart for Beginners',
        'url': 'https://www.youtube.com/watch?v=5rtujDjt50o',
      },
    ],
    // ---- yaha ap apne hisaab se aur add kar sakti ho ----
  };

  @override
  Widget build(BuildContext context) {
    final key = '${subjectName}_$chapterName';
    final videos = videosByChapter[key] ?? [];

    return Scaffold(
      appBar: AppBar(title: Text(chapterName)),
      body: videos.isEmpty
          ? const Center(
              child: Text(
                'Abhi is chapter ke videos add nahi kiye gaye.\nPlease map me add karo.',
                textAlign: TextAlign.center,
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: videos.length,
              itemBuilder: (context, index) {
                final video = videos[index];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: ListTile(
                    leading: const Icon(Icons.play_circle_outline),
                    title: Text(video['title']!),
                    subtitle: Text(video['url']!),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => VideoPlayerScreen(
                            videoTitle: video['title']!,
                            videoUrl: video['url']!,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}

/// ----------------------
///  YOUTUBE PLAYER SCREEN
/// ----------------------
class VideoPlayerScreen extends StatefulWidget {
  final String videoTitle;
  final String videoUrl;

  const VideoPlayerScreen({
    super.key,
    required this.videoTitle,
    required this.videoUrl,
  });

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  YoutubePlayerController? _controller;

  @override
  void initState() {
    super.initState();
    final videoId = YoutubePlayer.convertUrlToId(widget.videoUrl);
    _controller = YoutubePlayerController(
      initialVideoId: videoId ?? '',
      flags: const YoutubePlayerFlags(autoPlay: false),
    );
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_controller == null || _controller!.initialVideoId.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.videoTitle)),
        body: const Center(child: Text('Invalid YouTube URL')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(widget.videoTitle)),
      body: Column(
        children: [
          YoutubePlayer(
            controller: _controller!,
            showVideoProgressIndicator: true,
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(
              widget.videoTitle,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
