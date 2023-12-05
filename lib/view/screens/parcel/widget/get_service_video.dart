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
    //_controller.cueVideoByUrl(mediaContentUrl: url);

    _controller = YoutubePlayerController.fromVideoId(
      videoId: url,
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
    /*String url = widget.videoUrl;
    _controller = YoutubePlayerController(params: const YoutubePlayerParams(
      enableCaption: false, showControls: true, showVideoAnnotations: false, showFullscreenButton: false, loop: false, autoPlay: false,
    ))..onInit = () {
      _controller.loadVideo(url);
    };*/

    return ClipRRect(
      borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
      child: YoutubePlayer(
        controller: _controller,
        backgroundColor: Colors.transparent,
      ),
    );
  }
}

/*_controller.value.isInitialized ? ClipRRect(
        borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
        child: AspectRatio(
          aspectRatio: _controller.value.aspectRatio,
          child: Stack(children: [
            VideoPlayer(_controller),
            Align(
              alignment: Alignment.center,
              child: FloatingActionButton(
                  backgroundColor: Theme.of(context).cardColor,
                  onPressed: () {
                    setState(() {
                      _controller.value.isPlaying ? _controller.pause() : _controller.play();
                    });
                  },
                  child: Icon(
                    _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
                    color: Theme.of(context).primaryColor,
                  ),
              ),
            ),
          ]),
        )) : const SizedBox();*/


/*
ClipRRect(
borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
child: Stack(
children: [
YoutubePlayer(
controller: _controller,
backgroundColor: Colors.transparent,
),

Align(
alignment: Alignment.center,
child: FloatingActionButton(
backgroundColor: Theme.of(context).cardColor,
onPressed: () {
setState(() {
_controller.value.playerState == PlayerState.playing ? _controller.pauseVideo() : _controller.playVideo();
});
},
child: Icon(
_controller.value.playerState == PlayerState.playing ? Icons.pause : Icons.play_arrow,
color: Theme.of(context).primaryColor,
),
),
),
],
),
);*/
