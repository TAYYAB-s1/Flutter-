// lib/widgets/mission_video_panel.dart
import 'package:flutter/material.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

/// Shows one YouTube video with a thick black border and a hard shadow.
/// Each part of a project can play its own slice of the same video:
/// pass [startSeconds] and [endSeconds] and the player cues that slice.
class MissionVideoPanel extends StatefulWidget {
  const MissionVideoPanel({
    super.key,
    required this.videoId,
    this.startSeconds,
    this.endSeconds,
    this.shadowColor = const Color(0xFFFFD500),
  });

  final String videoId;
  final double? startSeconds;
  final double? endSeconds;
  final Color shadowColor;

  @override
  State<MissionVideoPanel> createState() => _MissionVideoPanelState();
}

class _MissionVideoPanelState extends State<MissionVideoPanel> {
  late final YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController.fromVideoId(
      videoId: widget.videoId,
      autoPlay: false,
      startSeconds: widget.startSeconds,
      endSeconds: widget.endSeconds,
      params: const YoutubePlayerParams(
        showControls: true,
        showFullscreenButton: true,
      ),
    );
  }

  @override
  void didUpdateWidget(covariant MissionVideoPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    final changed = oldWidget.videoId != widget.videoId ||
        oldWidget.startSeconds != widget.startSeconds ||
        oldWidget.endSeconds != widget.endSeconds;
    if (changed) {
      _controller.cueVideoById(
        videoId: widget.videoId,
        startSeconds: widget.startSeconds,
        endSeconds: widget.endSeconds,
      );
    }
  }

  @override
  void dispose() {
    _controller.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black,
        border: Border.all(color: Colors.black, width: 3),
        boxShadow: [
          BoxShadow(
            color: widget.shadowColor,
            offset: const Offset(6, 6),
            blurRadius: 0,
          ),
        ],
      ),
      child: YoutubePlayer(
        controller: _controller,
        aspectRatio: 16 / 9,
      ),
    );
  }
}
