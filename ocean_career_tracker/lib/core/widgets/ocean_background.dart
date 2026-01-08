import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../theme/ocean_colors.dart';

class OceanBackground extends StatefulWidget {
  final Widget child;
  final bool showBubbles;
  final bool showSeaCreatures;
  final bool showRipples;

  const OceanBackground({
    super.key,
    required this.child,
    this.showBubbles = true,
    this.showSeaCreatures = true,
    this.showRipples = true,
  });

  @override
  State<OceanBackground> createState() => _OceanBackgroundState();
}

class _OceanBackgroundState extends State<OceanBackground>
    with TickerProviderStateMixin {
  late AnimationController _bubblesController;
  late AnimationController _rippleController;
  late AnimationController _seaCreatureController;
  
  final List<Bubble> _bubbles = [];
  final List<SeaCreature> _seaCreatures = [];
  final List<Ripple> _ripples = [];

  @override
  void initState() {
    super.initState();
    
    _bubblesController = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    )..repeat();
    
    _rippleController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();
    
    _seaCreatureController = AnimationController(
      duration: const Duration(seconds: 30),
      vsync: this,
    )..repeat();

    _initializeBubbles();
    _initializeSeaCreatures();
    _initializeRipples();
  }

  void _initializeBubbles() {
    for (int i = 0; i < 15; i++) {
      _bubbles.add(Bubble(
        x: math.Random().nextDouble(),
        y: math.Random().nextDouble(),
        size: math.Random().nextDouble() * 20 + 5,
        speed: math.Random().nextDouble() * 0.5 + 0.2,
        opacity: math.Random().nextDouble() * 0.6 + 0.2,
      ));
    }
  }

  void _initializeSeaCreatures() {
    for (int i = 0; i < 3; i++) {
      _seaCreatures.add(SeaCreature(
        x: math.Random().nextDouble(),
        y: math.Random().nextDouble() * 0.6 + 0.2,
        type: SeaCreatureType.values[math.Random().nextInt(SeaCreatureType.values.length)],
        speed: math.Random().nextDouble() * 0.3 + 0.1,
        direction: math.Random().nextBool() ? 1 : -1,
      ));
    }
  }

  void _initializeRipples() {
    for (int i = 0; i < 5; i++) {
      _ripples.add(Ripple(
        x: math.Random().nextDouble(),
        y: math.Random().nextDouble() * 0.3,
        maxRadius: math.Random().nextDouble() * 100 + 50,
        speed: math.Random().nextDouble() * 0.5 + 0.3,
      ));
    }
  }

  @override
  void dispose() {
    _bubblesController.dispose();
    _rippleController.dispose();
    _seaCreatureController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            OceanColors.navy.withOpacity(0.9),
            OceanColors.deepBlue.withOpacity(0.8),
            OceanColors.oceanBlue.withOpacity(0.7),
            OceanColors.teal.withOpacity(0.6),
          ],
          stops: const [0.0, 0.3, 0.7, 1.0],
        ),
      ),
      child: Stack(
        children: [
          // Ripples
          if (widget.showRipples)
            AnimatedBuilder(
              animation: _rippleController,
              builder: (context, child) {
                return CustomPaint(
                  painter: RipplePainter(_ripples, _rippleController.value),
                  size: Size.infinite,
                );
              },
            ),
          
          // Bubbles
          if (widget.showBubbles)
            AnimatedBuilder(
              animation: _bubblesController,
              builder: (context, child) {
                return CustomPaint(
                  painter: BubblePainter(_bubbles, _bubblesController.value),
                  size: Size.infinite,
                );
              },
            ),
          
          // Sea Creatures
          if (widget.showSeaCreatures)
            AnimatedBuilder(
              animation: _seaCreatureController,
              builder: (context, child) {
                return CustomPaint(
                  painter: SeaCreaturePainter(_seaCreatures, _seaCreatureController.value),
                  size: Size.infinite,
                );
              },
            ),
          
          // Main content
          widget.child,
        ],
      ),
    );
  }
}

class Bubble {
  double x;
  double y;
  final double size;
  final double speed;
  final double opacity;

  Bubble({
    required this.x,
    required this.y,
    required this.size,
    required this.speed,
    required this.opacity,
  });
}

class BubblePainter extends CustomPainter {
  final List<Bubble> bubbles;
  final double animationValue;

  BubblePainter(this.bubbles, this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill
      ..color = Colors.white.withOpacity(0.1);

    for (final bubble in bubbles) {
      // Update bubble position
      bubble.y = (bubble.y - bubble.speed * 0.01) % 1.2;
      if (bubble.y < -0.2) bubble.y = 1.2;

      final center = Offset(
        bubble.x * size.width,
        bubble.y * size.height,
      );

      paint.color = Colors.white.withOpacity(bubble.opacity * 0.3);
      canvas.drawCircle(center, bubble.size, paint);

      // Add shimmer effect
      paint.color = Colors.white.withOpacity(bubble.opacity * 0.1);
      canvas.drawCircle(center, bubble.size * 0.6, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

enum SeaCreatureType { fish, jellyfish, seahorse }

class SeaCreature {
  double x;
  double y;
  final SeaCreatureType type;
  final double speed;
  final int direction;

  SeaCreature({
    required this.x,
    required this.y,
    required this.type,
    required this.speed,
    required this.direction,
  });
}

class SeaCreaturePainter extends CustomPainter {
  final List<SeaCreature> seaCreatures;
  final double animationValue;

  SeaCreaturePainter(this.seaCreatures, this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    for (final creature in seaCreatures) {
      // Update creature position
      creature.x = (creature.x + creature.speed * creature.direction * 0.01) % 1.2;
      if (creature.x < -0.2) creature.x = 1.2;
      if (creature.x > 1.2) creature.x = -0.2;

      final center = Offset(
        creature.x * size.width,
        creature.y * size.height,
      );

      _drawSeaCreature(canvas, center, creature.type);
    }
  }

  void _drawSeaCreature(Canvas canvas, Offset center, SeaCreatureType type) {
    final paint = Paint()
      ..style = PaintingStyle.fill
      ..color = OceanColors.aqua.withOpacity(0.3);

    switch (type) {
      case SeaCreatureType.fish:
        _drawFish(canvas, center, paint);
        break;
      case SeaCreatureType.jellyfish:
        _drawJellyfish(canvas, center, paint);
        break;
      case SeaCreatureType.seahorse:
        _drawSeahorse(canvas, center, paint);
        break;
    }
  }

  void _drawFish(Canvas canvas, Offset center, Paint paint) {
    final path = Path();
    path.moveTo(center.dx - 15, center.dy);
    path.quadraticBezierTo(center.dx - 5, center.dy - 8, center.dx + 10, center.dy);
    path.quadraticBezierTo(center.dx - 5, center.dy + 8, center.dx - 15, center.dy);
    
    // Tail
    path.moveTo(center.dx - 15, center.dy);
    path.lineTo(center.dx - 25, center.dy - 5);
    path.lineTo(center.dx - 25, center.dy + 5);
    path.close();
    
    canvas.drawPath(path, paint);
  }

  void _drawJellyfish(Canvas canvas, Offset center, Paint paint) {
    // Bell
    canvas.drawOval(
      Rect.fromCenter(center: center, width: 20, height: 15),
      paint,
    );
    
    // Tentacles
    final tentaclePaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = paint.color
      ..strokeWidth = 1;
    
    for (int i = 0; i < 4; i++) {
      final startX = center.dx - 8 + (i * 4);
      canvas.drawLine(
        Offset(startX, center.dy + 7),
        Offset(startX + math.sin(animationValue * 2 * math.pi + i) * 3, center.dy + 20),
        tentaclePaint,
      );
    }
  }

  void _drawSeahorse(Canvas canvas, Offset center, Paint paint) {
    final path = Path();
    // Body curve
    path.moveTo(center.dx, center.dy - 15);
    path.quadraticBezierTo(center.dx + 5, center.dy - 5, center.dx, center.dy + 5);
    path.quadraticBezierTo(center.dx - 3, center.dy + 15, center.dx + 2, center.dy + 20);
    
    final strokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = paint.color
      ..strokeWidth = 2;
    
    canvas.drawPath(path, strokePaint);
    
    // Head
    canvas.drawCircle(Offset(center.dx, center.dy - 15), 4, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class Ripple {
  double x;
  double y;
  final double maxRadius;
  final double speed;
  double currentRadius = 0;

  Ripple({
    required this.x,
    required this.y,
    required this.maxRadius,
    required this.speed,
  });
}

class RipplePainter extends CustomPainter {
  final List<Ripple> ripples;
  final double animationValue;

  RipplePainter(this.ripples, this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (final ripple in ripples) {
      ripple.currentRadius = (ripple.currentRadius + ripple.speed) % ripple.maxRadius;
      
      final center = Offset(
        ripple.x * size.width,
        ripple.y * size.height,
      );

      final opacity = 1 - (ripple.currentRadius / ripple.maxRadius);
      paint.color = Colors.white.withOpacity(opacity * 0.2);
      
      canvas.drawCircle(center, ripple.currentRadius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}