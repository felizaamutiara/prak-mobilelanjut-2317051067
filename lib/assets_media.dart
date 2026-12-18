
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class AssetsMedia extends StatefulWidget {
  const AssetsMedia({super.key});

  @override
  State<AssetsMedia> createState() => _AssetsMediaState();
}

class _AssetsMediaState extends State<AssetsMedia> {
  final AudioPlayer audioPlayer = AudioPlayer();

  bool isPlaying = false;
  Duration duration = Duration.zero;
  Duration position = Duration.zero;

  @override
  void initState() {
    super.initState();

    audioPlayer.onDurationChanged.listen((newDuration) {
      setState(() {
        duration = newDuration;
      });
    });

    audioPlayer.onPositionChanged.listen((newPosition) {
      setState(() {
        position = newPosition;
      });
    });

    audioPlayer.onPlayerComplete.listen((event) {
      setState(() {
        isPlaying = false;
        position = Duration.zero;
      });
    });
  }

  Future<void> playAudio() async {
    if (isPlaying) {
      await audioPlayer.pause();
      setState(() {
        isPlaying = false;
      });
    } else {
      await audioPlayer.play(
        AssetSource('audio/music.mp3'),
      );
      setState(() {
        isPlaying = true;
      });
    }
  }

  String formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    return '${twoDigits(duration.inMinutes)}:${twoDigits(duration.inSeconds.remainder(60))}';
  }

  @override
  void dispose() {
    audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Assets dan Media'),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: Image.asset(
                  'assets/images/foto_feliza.jpeg',
                  width: 180,
                  height: 180,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Feliza Mutiara',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                'Ilmu Komputer - Universitas Lampung',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              const Text(
                'Pemutar Musik',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.music_note,
                        size: 50,
                      ),
                      const SizedBox(height: 10),
                      const Text('Musik Instrumental'),
                      Slider(
                        min: 0,
                        max: duration.inSeconds > 0
                            ? duration.inSeconds.toDouble()
                            : 1,
                        value: position.inSeconds
                            .toDouble()
                            .clamp(
                              0,
                              duration.inSeconds > 0
                                  ? duration.inSeconds.toDouble()
                                  : 1,
                            ),
                        onChanged: (value) async {
                          final newPosition =
                              Duration(seconds: value.toInt());
                          await audioPlayer.seek(newPosition);
                        },
                      ),
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          Text(formatDuration(position)),
                          Text(formatDuration(duration)),
                        ],
                      ),
                      IconButton(
                        onPressed: playAudio,
                        icon: Icon(
                          isPlaying
                              ? Icons.pause_circle
                              : Icons.play_circle,
                        ),
                        iconSize: 60,
                      ),
                      const Icon(Icons.volume_up),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
