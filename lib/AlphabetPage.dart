import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class AlphabetPage extends StatefulWidget {
  const AlphabetPage({super.key});
  @override
  State<AlphabetPage> createState() => _AlphabetPageState();
}

class _AlphabetPageState extends State<AlphabetPage> {
  final _audioPlayer = AudioPlayer();

  Future<void> _playSound(String soundPath) async {
    // String audioPath = 'b_sound.mp3';
    // await _audioPlayer.play(AssetSource(audioPath));
    //  await _audioPlayer.stop();
    //  String sound = soundPath;
    // await _audioPlayer.play(AssetSource(sound));

    await _audioPlayer.stop();
    await _audioPlayer.setReleaseMode(ReleaseMode.stop); // do not mix sounds
    await Future.delayed(const Duration(milliseconds: 80));

    await _audioPlayer.play(AssetSource(soundPath));
  }

  Widget _buildAlphabetImage(String assetPath, String soundPath) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.zero,
        backgroundColor: const Color.fromARGB(0, 250, 250, 250),
        elevation: 0, // Remove shadow
      ),
      onPressed: () {
        _playSound(soundPath);
      },

      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.0),
        child: Container(
          child: Image.asset(
            assetPath,
            width: 150,
            height: 150,

            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade800,
        title: const Text(
          'Alphabet Learning',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              SingleChildScrollView(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    _buildAlphabetImage('assets/A.jpg', 'a_sound.mp3'),
                    _buildAlphabetImage('assets/B.jpg', 'b_sound.mp3'),
                    _buildAlphabetImage('assets/C.jpg', 'c_sound.mp3'),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              SingleChildScrollView(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    _buildAlphabetImage('assets/D.jpg', 'd_sound.mp3'),
                    _buildAlphabetImage('assets/E.jpg', 'e_sound.mp3'),
                    _buildAlphabetImage('assets/F.jpg', 'f_sound.mp3'),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              SingleChildScrollView(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    _buildAlphabetImage('assets/G.jpg', 'g_sound.mp3'),
                    _buildAlphabetImage('assets/H.jpg', 'h_sound.mp3'),
                    _buildAlphabetImage('assets/I.jpg', 'i_sound.mp3'),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              SingleChildScrollView(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    _buildAlphabetImage('assets/J.jpg', 'j_sound.mp3'),
                    _buildAlphabetImage('assets/K.jpg', 'k_sound.mp3'),
                    _buildAlphabetImage('assets/L.jpg', 'l_sound.mp3'),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              SingleChildScrollView(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    _buildAlphabetImage('assets/M.jpg', 'm_sound.mp3'),
                    _buildAlphabetImage('assets/N.jpg', 'n_sound.mp3'),
                    _buildAlphabetImage('assets/O.jpg', 'o_sound.mp3'),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              SingleChildScrollView(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    _buildAlphabetImage('assets/P.jpg', 'p_sound.mp3'),
                    _buildAlphabetImage('assets/Q.jpg', 'q_sound.mp3'),
                    _buildAlphabetImage('assets/R.jpg', 'r_sound.mp3'),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              SingleChildScrollView(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    _buildAlphabetImage('assets/S.jpg', 's_sound.mp3'),
                    _buildAlphabetImage('assets/T.jpg', 't_sound.mp3'),
                    _buildAlphabetImage('assets/U.jpg', 'u_sound.mp3'),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              SingleChildScrollView(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    _buildAlphabetImage('assets/V.jpg', 'v_sound.mp3'),
                    _buildAlphabetImage('assets/W.jpg', 'w_sound.mp3'),
                    _buildAlphabetImage('assets/X.jpg', 'x_sound.mp3'),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              SingleChildScrollView(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    _buildAlphabetImage('assets/Y.jpg', 'y_sound.mp3'),
                    _buildAlphabetImage('assets/Z.jpg', 'z_sound.mp3'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
