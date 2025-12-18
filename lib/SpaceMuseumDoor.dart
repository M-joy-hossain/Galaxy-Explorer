import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:galaxy_explorer/AlphabetPage.dart'; // আপনার কাঙ্ক্ষিত ফাইল ইম্পোর্ট করুন

// --- 1. LEVEL DATA MODEL (Updated) ---
class LevelData {
  final String title;
  final String interiorEmoji;
  final String leftDoorDecoration;
  final String rightDoorDecoration;
  final List<Color> interiorColors;
  final Widget gamePage; // <--- নতুন: কোন পেইজ ওপেন হবে তা এখানে থাকবে

  LevelData({
    required this.title,
    required this.interiorEmoji,
    required this.leftDoorDecoration,
    required this.rightDoorDecoration,
    required this.interiorColors,
    required this.gamePage, // <--- কনস্ট্রাকটরে যোগ করা হলো
  });
}


// --- 2. YOUR TARGET PAGES (Example Files) ---
// অন্য দরজার জন্য আরেকটি স্যাম্পল পেইজ
class MarsMissionPage extends StatelessWidget {
  const MarsMissionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red[100],
      appBar: AppBar(title: const Text("Mars Mission Game")),
      body: const Center(
        child: Text("Mars Rover Game Loading...", style: TextStyle(fontSize: 24)),
      ),
    );
  }
}
// --- 3. MAIN SCREEN GRID ---
class SpaceMuseumGrid extends StatelessWidget {
  const SpaceMuseumGrid({super.key});

  @override
  Widget build(BuildContext context) {
    // এখানে আমরা বলে দিচ্ছি কোন দরজায় কোন ফাইল/পেইজ ওপেন হবে
    final List<LevelData> levels = [
      // Level 1: SOLAR SYSTEM -> যাবে AlphabetPage() এ
      LevelData(
        title: "SOLAR SYSTEM",
        interiorEmoji: "☀️",
        leftDoorDecoration: "🪐",
        rightDoorDecoration: "🌑",
        interiorColors: [const Color(0xFF240b36), const Color(0xFF000000)],
        gamePage: const AlphabetPage(), // <--- এই দরজা AlphabetPage এ নিয়ে যাবে
      ),
      // Level 2: MARS MISSION -> যাবে MarsMissionPage() এ
      LevelData(
        title: "MARS MISSION",
        interiorEmoji: "🚀",
        leftDoorDecoration: "🔴",
        rightDoorDecoration: "🤖",
        interiorColors: [const Color(0xFF8B0000), Colors.black],
        gamePage: const MarsMissionPage(), // <--- এই দরজা অন্য পেইজে নিয়ে যাবে
      ),
      // বাকিগুলোর জন্য আপাতত AlphabetPage বা অন্য কিছু দিয়ে রাখতে পারেন
      LevelData(
        title: "BLACK HOLE",
        interiorEmoji: "🕳️",
        leftDoorDecoration: "✨",
        rightDoorDecoration: "🌌",
        interiorColors: [const Color(0xFF000000), const Color(0xFF434343)],
        gamePage: const AlphabetPage(), 
      ),
      LevelData(
        title: "ALIEN BASE",
        interiorEmoji: "👽",
        leftDoorDecoration: "🛸",
        rightDoorDecoration: "👾",
        interiorColors: [const Color(0xFF0F9D58), Colors.black],
        gamePage: const AlphabetPage(),
      ),
      LevelData(
        title: "MOON WALK",
        interiorEmoji: "🌕",
        leftDoorDecoration: "🛰️",
        rightDoorDecoration: "👨‍🚀",
        interiorColors: [const Color(0xFF37474F), Colors.black],
        gamePage: const AlphabetPage(),
      ),
      LevelData(
        title: "DEEP SPACE",
        interiorEmoji: "🔭",
        leftDoorDecoration: "⭐",
        rightDoorDecoration: "☄️",
        interiorColors: [const Color(0xFF1A237E), Colors.black],
        gamePage: const AlphabetPage(),
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFf0f4f8),
      appBar: AppBar(
        title: const Text("Space Adventure"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: const TextStyle(
            color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 24),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: levels.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.55,
            crossAxisSpacing: 15,
            mainAxisSpacing: 25,
          ),
          itemBuilder: (context, index) {
            return SpaceMuseumDoor(data: levels[index]);
          },
        ),
      ),
    );
  }
}

// --- 4. ANIMATED DOOR WIDGET ---
class SpaceMuseumDoor extends StatefulWidget {
  final LevelData data;
  const SpaceMuseumDoor({super.key, required this.data});

  @override
  State<SpaceMuseumDoor> createState() => _SpaceMuseumDoorState();
}

class _SpaceMuseumDoorState extends State<SpaceMuseumDoor>
    with TickerProviderStateMixin {
  late AnimationController _doorController;
  late Animation<double> _leftDoorAnim;
  late Animation<double> _rightDoorAnim;

  bool _isOpen = false;
  final List<int> _astronauts = [];

  @override
  void initState() {
    super.initState();
    _doorController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _leftDoorAnim = Tween<double>(begin: 0, end: -110 * (math.pi / 180)).animate(
      CurvedAnimation(parent: _doorController, curve: Curves.easeInOutBack),
    );

    _rightDoorAnim = Tween<double>(begin: 0, end: 110 * (math.pi / 180)).animate(
      CurvedAnimation(parent: _doorController, curve: Curves.easeInOutBack),
    );
  }

  @override
  void dispose() {
    _doorController.dispose();
    super.dispose();
  }

  void _handleTap() async {
    if (_isOpen) return;

    setState(() {
      _isOpen = true;
    });
    _doorController.forward();

    for (int i = 0; i < 3; i++) {
      await Future.delayed(const Duration(milliseconds: 200));
      if (mounted) {
        setState(() {
          _astronauts.add(i);
        });
      }
    }

    await Future.delayed(const Duration(milliseconds: 1200));

    if (!mounted) return;

    // Navigate to the Intermediate Level Page
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GameLevelPage(data: widget.data),
      ),
    ).then((_) {
      if (mounted) {
        setState(() {
          _isOpen = false;
          _astronauts.clear();
        });
        _doorController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _handleTap,
      child: FittedBox(
        fit: BoxFit.contain,
        child: SizedBox(
          width: 240,
          height: 380,
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              // Frame Background
              Positioned(
                top: 20,
                child: Container(
                  width: 230,
                  height: 360,
                  decoration: const BoxDecoration(
                    color: Color(0xFF3E2723),
                    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                    boxShadow: [
                      BoxShadow(color: Color(0x4D000000), blurRadius: 10, offset: Offset(0, 5)) 
                    ],
                  ),
                ),
              ),
              // Interior
              _buildInteriorScreen(),
              // Astronauts
              ..._astronauts.map((id) => _FloatingAstronaut(key: ValueKey(id))),
              // Left Door
              Positioned(
                left: 7,
                bottom: 0,
                child: AnimatedBuilder(
                  animation: _leftDoorAnim,
                  builder: (context, child) {
                    return Transform(
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.001)
                        ..rotateY(_leftDoorAnim.value),
                      alignment: Alignment.centerLeft,
                      child: _buildDoorLeaf(
                          isLeft: true, decoration: widget.data.leftDoorDecoration),
                    );
                  },
                ),
              ),
              // Right Door
              Positioned(
                right: 7,
                bottom: 0,
                child: AnimatedBuilder(
                  animation: _rightDoorAnim,
                  builder: (context, child) {
                    return Transform(
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.001)
                        ..rotateY(_rightDoorAnim.value),
                      alignment: Alignment.centerRight,
                      child: _buildDoorLeaf(
                          isLeft: false, decoration: widget.data.rightDoorDecoration),
                    );
                  },
                ),
              ),
              // Signboard
              Positioned(
                top: 5,
                child: _buildSignboard(),
              ),
              // Tap Hint
              if (!_isOpen)
                Positioned(
                  bottom: -15,
                  child: _BouncingHand(),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInteriorScreen() {
    return Positioned(
      top: 40,
      bottom: 20,
      child: Container(
        width: 210,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(4),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFFF6D00), width: 3),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(9),
            child: Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: widget.data.interiorColors,
                  center: Alignment.center,
                  radius: 0.8,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(color: Color(0x99FF9800), blurRadius: 40, spreadRadius: 5)
                      ],
                    ),
                    child: Text(widget.data.interiorEmoji,
                        style: const TextStyle(fontSize: 70)),
                  ),
                  Text(
                    widget.data.title.replaceAll(" ", "\n"),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'Fredoka One',
                      fontSize: 24,
                      height: 1.1,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFFFFAB40),
                      shadows: [
                        Shadow(color: Color(0xCCFF5252), blurRadius: 20),
                        Shadow(color: Colors.black, blurRadius: 2),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDoorLeaf({required bool isLeft, required String decoration}) {
    const doorColor = Color(0xFF4E342E); 

    return Container(
      width: 113,
      height: 360,
      decoration: BoxDecoration(
        color: doorColor,
        borderRadius: isLeft
            ? const BorderRadius.only(topLeft: Radius.circular(20))
            : const BorderRadius.only(topRight: Radius.circular(20)),
        border: Border.all(color: const Color(0xFF3E2723), width: 2),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: GridPainter(),
            ),
          ),
          Positioned(
            top: 120,
            left: isLeft ? 25 : null,
            right: isLeft ? null : 25,
            child: Text(decoration, style: const TextStyle(fontSize: 32)),
          ),
          Positioned(
            top: 180,
            right: isLeft ? 10 : null,
            left: isLeft ? null : 10,
            child: Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: const Color(0xFFB0BEC5),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.grey[700]!, width: 1),
                boxShadow: const [
                  BoxShadow(color: Color(0x42000000), blurRadius: 2, offset: Offset(0, 1))
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSignboard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFE65100),
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: const [
          BoxShadow(color: Color(0x42000000), blurRadius: 4, offset: Offset(0, 3))
        ],
      ),
      child: Text(
        widget.data.title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w900,
          fontFamily: 'Fredoka One',
        ),
      ),
    );
  }
}

class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0x40000000)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    const double gridSize = 30.0;

    for (double x = 0; x <= size.width; x += gridSize) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y <= size.height; y += gridSize) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
    canvas.drawRect(Rect.fromLTWH(0,0,size.width, size.height), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _FloatingAstronaut extends StatefulWidget {
  const _FloatingAstronaut({super.key});

  @override
  State<_FloatingAstronaut> createState() => _FloatingAstronautState();
}

class _FloatingAstronautState extends State<_FloatingAstronaut>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offsetAnim;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1500));
    _offsetAnim = Tween<Offset>(
            begin: const Offset(0, 60), end: const Offset(0, -80))
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _scaleAnim = Tween<double>(begin: 0.8, end: 0.2).animate(_controller);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Positioned(
          bottom: 50,
          child: Transform.translate(
            offset: _offsetAnim.value,
            child: Transform.scale(
              scale: _scaleAnim.value,
              child: const Text("👨‍🚀", style: TextStyle(fontSize: 50)),
            ),
          ),
        );
      },
    );
  }
}

class _BouncingHand extends StatefulWidget {
  @override
  State<_BouncingHand> createState() => _BouncingHandState();
}

class _BouncingHandState extends State<_BouncingHand>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(seconds: 1))
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, -5 * _controller.value),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(color: Color(0x42000000), blurRadius: 4)
                ]),
            child: const Text("👆 TAP",
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          ),
        );
      },
    );
  }
}

// --- 5. INTERMEDIATE PAGE (Destination Page) ---
class GameLevelPage extends StatelessWidget {
  final LevelData data;
  const GameLevelPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: data.interiorColors.first, // Use the level's color
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(data.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(data.interiorEmoji, style: const TextStyle(fontSize: 100)),
            const SizedBox(height: 20),
            Text(
              "Welcome to ${data.title}",
              style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            
            // --- START GAME BUTTON ---
            // এই বাটনে ক্লিক করলে আপনার কাঙ্ক্ষিত AlphabetPage বা অন্য ফাইলে যাবে
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context, 
                  MaterialPageRoute(builder: (context) => data.gamePage) // <--- Opens specific file
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: const Text("START GAME"),
            )
          ],
        ),
      ),
    );
  }
}