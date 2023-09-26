import 'package:flutter/material.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:video_player/video_player.dart';

class GetServiceVideo extends StatefulWidget {
  final String videoUrl;
  const GetServiceVideo({Key? key, required this.videoUrl}) : super(key: key);

  @override
  State<GetServiceVideo> createState() => _GetServiceVideoState();
}

class _GetServiceVideoState extends State<GetServiceVideo> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    print('--dsf--${widget.videoUrl}');
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
      ..initialize().then((_) {setState(() {});
      });
  }

  @override
  Widget build(BuildContext context) {
    return _controller.value.isInitialized ? ClipRRect(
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
                  )
              ),
            ),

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
