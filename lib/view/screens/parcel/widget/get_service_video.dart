import 'package:flutter/material.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:video_player/video_player.dart';

class GetServiceVideo extends StatefulWidget {
  const GetServiceVideo({Key? key}) : super(key: key);

  @override
  State<GetServiceVideo> createState() => _GetServiceVideoState();
}

class _GetServiceVideoState extends State<GetServiceVideo> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(
        'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4'))
      ..initialize().then((_) {
        // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
        setState(() {});
      });
  }

  @override
  Widget build(BuildContext context) {
    return _controller.value.isInitialized ? ClipRRect(
        borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
        child: AspectRatio(
          aspectRatio: _controller.value.aspectRatio,
          child: Stack(children: [
            // Align(
            //   alignment: Alignment.center,
            //   child: Container(
            //     color: Colors.black,
            //     child: FloatingActionButton(
            //         onPressed: () {
            //           setState(() {
            //             _controller.value.isPlaying ? _controller.pause() : _controller.play();
            //           });
            //         },
            //         child: Icon(
            //           _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
            //         )
            //     ),
            //   ),
            // ),
            VideoPlayer(_controller),
          ],
          ),
        )) : const SizedBox();
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }
}
