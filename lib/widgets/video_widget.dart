import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../../models/video_model.dart';

class VideoWidget extends StatefulWidget {
  final VideoModel model;
  const VideoWidget({super.key, required this.model});

  @override
  State<VideoWidget> createState() => _VideoWidgetState();
}

class _VideoWidgetState extends State<VideoWidget> {
  VideoPlayerController? controller;
  bool initialized = false;

  @override
  void initState() {
    super.initState();
    controller = VideoPlayerController.network(widget.model.url)
      ..setLooping(widget.model.loop)
      ..initialize().then((_) {
        setState(() => initialized = true);
        if (widget.model.autoPlay) controller?.play();
      });
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!initialized) {
      return SizedBox(
        height: widget.model.height,
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    return Padding(
      padding: EdgeInsets.all(widget.model.padding),
      child: SizedBox(
        height: widget.model.height,
        child: Stack(
          alignment: Alignment.center,
          children: [
            AspectRatio(
              aspectRatio: controller!.value.aspectRatio,
              child: VideoPlayer(controller!),
            ),
            IconButton(
              icon: Icon(
                controller!.value.isPlaying
                    ? Icons.pause_circle_filled
                    : Icons.play_circle_fill,
                size: 48,
                color: Colors.white,
              ),
              onPressed: () {
                setState(() {
                  controller!.value.isPlaying
                      ? controller!.pause()
                      : controller!.play();
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
