import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideoScreens extends StatefulWidget {
  const VideoScreens({super.key});

  @override
  State<VideoScreens> createState() => _VideoScreensState();
}

class _VideoScreensState extends State<VideoScreens> {
  String videoUrl = 'https://www.youtube.com/watch?v=N9zFcs4Gidw';

  YoutubePlayerController? _controller;

  @override
  void initState() {
    final videoId = YoutubePlayer.convertUrlToId(videoUrl);
    _controller = YoutubePlayerController(
      initialVideoId: videoId!,
      flags: const YoutubePlayerFlags(autoPlay: false),
    );
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(children: [YoutubePlayer(controller: _controller!)]),
    );
  }
}
