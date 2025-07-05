import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import '../../controllers/viedo_player_controller.dart';

class VideoScreen extends StatelessWidget {
  final VideoController controller = Get.put(VideoController());

  VideoScreen({super.key}) {
    controller.fetchVideosWithThumbnails();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text(
          'Video Manager',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [

          // Show progress indicator when uploading
          Obx(() => controller.uploadProgress.value > 0
              ? LinearProgressIndicator(value: controller.uploadProgress.value)
              : const SizedBox.shrink()),

          // Reactive video list
          Expanded(
            child: Obx(() {
              if (controller.videoList.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }
              return ListView.builder(
                itemCount: controller.videoList.length,
                itemBuilder: (context, index) {
                  final video = controller.videoList[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 4,
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(12),
                        title: Text(
                          video['name'] ?? "",
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        trailing: const Icon(
                          Icons.play_arrow,
                          color: Colors.blueAccent,
                        ),
                        onTap: () {
                          Get.to(() => VideoPlayerScreen(
                            videoUrl: video['url'] ?? "",
                            videoName: video['name'] ?? "",
                          ));
                        },
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}

class VideoPlayerScreen extends StatelessWidget {
  final String videoUrl;
  final String videoName;

  const VideoPlayerScreen({
    super.key,
    required this.videoUrl,
    required this.videoName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppBar(
            iconTheme: const IconThemeData(color: Colors.white),
            backgroundColor: Colors.blueAccent,
            title: Text(
              videoName,
              style: const TextStyle(color: Colors.white),
            ),
            centerTitle: true,
          ),
          Expanded(
            child: VideoPlayerWidget(
              videoUrl: videoUrl,
              videoName: videoName,
            ),
          ),
        ],
      ),
    );
  }
}

class VideoPlayerWidget extends StatefulWidget {
  final String videoUrl;
  final String videoName;

  const VideoPlayerWidget({
    super.key,
    required this.videoUrl,
    required this.videoName,
  });

  @override
  VideoPlayerWidgetState createState() => VideoPlayerWidgetState();
}

class VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  late VideoPlayerController _controller;
  final VideoController videoController = Get.find();

  bool isPlaying = false;
  bool isBuffering = true;
  bool isDownloading = false;
  String downloadStatus = "";
  double currentPosition = 0.0;
  double totalDuration = 0.0;
  double volume = 1.0;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.network(widget.videoUrl)
      ..initialize().then((_) {
        setState(() {
          isBuffering = false;
          totalDuration = _controller.value.duration.inMilliseconds.toDouble();
        });
        _controller.play();
        isPlaying = true;
      });

    // Listen to playback position changes
    _controller.addListener(() {
      setState(() {
        currentPosition = _controller.value.position.inMilliseconds.toDouble();
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlayback() {
    setState(() {
      if (_controller.value.isPlaying) {
        _controller.pause();
        isPlaying = false;
      } else {
        _controller.play();
        isPlaying = true;
      }
    });
  }

  void _seekToPosition(double position) {
    final newPosition = Duration(milliseconds: position.toInt());
    _controller.seekTo(newPosition);
  }

  void _handleDownload() {
    setState(() {
      isDownloading = true;
      downloadStatus = "Downloading...";
    });

    videoController.downloadVideo(widget.videoUrl, widget.videoName).then((_) {
      setState(() {
        isDownloading = false;
        downloadStatus = "Downloaded";
      });
    }).catchError((error) {
      setState(() {
        isDownloading = false;
        downloadStatus = "Failed";
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ListView(
          children: [
            Column(
              children: [
                // GestureDetector to toggle playback
                GestureDetector(
                  onTap: _togglePlayback,
                  child: _controller.value.isInitialized
                      ? AspectRatio(
                    aspectRatio: _controller.value.aspectRatio,
                    child: VideoPlayer(_controller),
                  )
                      : const Center(child: CircularProgressIndicator()),
                ),

                // Padding and controls section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        // Seek Bar
                        Slider(
                          value: currentPosition,
                          min: 0,
                          max: totalDuration,
                          onChanged: _seekToPosition,
                          activeColor: Colors.blueAccent,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            // Play/Pause Button
                            CircleAvatar(
                              child: IconButton(
                                icon: Icon(
                                  isPlaying ? Icons.pause : Icons.play_arrow,
                                  color: Colors.blueAccent,
                                ),
                                onPressed: _togglePlayback,
                              ),
                            ),
                            // Download Button
                            CircleAvatar(
                              child: IconButton(
                                icon: const Icon(
                                  Icons.download,
                                  color: Colors.blueAccent,
                                ),
                                onPressed: _handleDownload,
                              ),
                            ),
                          ],
                        ),
                        // Show download status
                        if (isDownloading)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const CircularProgressIndicator(),
                              const SizedBox(width: 10),
                              Text(downloadStatus),
                            ],
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
