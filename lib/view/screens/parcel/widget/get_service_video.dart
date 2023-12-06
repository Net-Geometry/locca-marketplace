import 'package:flutter/material.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class GetServiceVideo extends StatefulWidget {
  final String videoUrl;
  const GetServiceVideo({Key? key, required this.videoUrl}) : super(key: key);

  @override
  State<GetServiceVideo> createState() => _GetServiceVideoState();
}

class _GetServiceVideoState extends State<GetServiceVideo> {

  late YoutubePlayerController _controller;

  @override
  void initState() {

    String url = widget.videoUrl;

    _controller = YoutubePlayerController(params: const YoutubePlayerParams(
      showControls: true,
      mute: false,
      loop: false,
      enableCaption: false, showVideoAnnotations: false, showFullscreenButton: false,
    ));

    _controller.loadVideo(url);

    String? convertedUrl = YoutubePlayerController.convertUrlToId(url);

    _controller = YoutubePlayerController.fromVideoId(
      videoId: convertedUrl!,
      autoPlay: false,
    );

    super.initState();
  }

  @override
  void dispose() {
    _controller.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
      child: YoutubePlayer(
        controller: _controller,
        backgroundColor: Colors.transparent,
      ),
    );
  }
}