import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/dsa_controller.dart';
import '../../domain/entities/rating_history_entity.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/widgets/ocean_card.dart';

class RatingGraphWidget extends GetView<DSAController> {
  const RatingGraphWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return OceanCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Rating History',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: OceanColors.navy,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Obx(() => DropdownButton<String>(
                value: controller.selectedPlatform,
                items: controller.platforms.map((platform) {
                  return DropdownMenuItem(
                    value: platform,
                    child: Text(platform),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) controller.setSelectedPlatform(value);
                },
                underline: Container(),
              )),
            ],
          ),
          
          const SizedBox(height: AppSpacing.lg),
          
          Obx(() {
            final ratingHistory = controller.getRatingHistoryForPlatform(
              controller.selectedPlatform,
            );
            
            if (ratingHistory == null || ratingHistory.history.isEmpty) {
              return _buildEmptyState();
            }
            
            return _buildRatingGraph(ratingHistory.history);
          }),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return SizedBox(
      width: double.infinity,
      height: 200,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.show_chart,
            size: 48,
            color: OceanColors.teal.withOpacity(0.5),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'No rating history',
            style: Theme.of(Get.context!).textTheme.bodyLarge?.copyWith(
              color: OceanColors.navy,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Participate in contests to see your rating graph!',
            style: Theme.of(Get.context!).textTheme.bodyMedium?.copyWith(
              color: OceanColors.oceanBlue,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildRatingGraph(List<RatingPoint> history) {
    // Sort history by date
    final sortedHistory = List<RatingPoint>.from(history);
    sortedHistory.sort((a, b) => a.date.compareTo(b.date));
    
    if (sortedHistory.isEmpty) return _buildEmptyState();
    
    // Find min and max ratings for scaling
    final ratings = sortedHistory.map((point) => point.rating).toList();
    final minRating = ratings.reduce((a, b) => a < b ? a : b);
    final maxRating = ratings.reduce((a, b) => a > b ? a : b);
    final ratingRange = maxRating - minRating;
    
    return SizedBox(
      height: 200,
      width: double.infinity,
      child: CustomPaint(
        painter: RatingGraphPainter(
          history: sortedHistory,
          minRating: minRating,
          maxRating: maxRating,
          ratingRange: ratingRange,
        ),
        child: Container(),
      ),
    );
  }
}

class RatingGraphPainter extends CustomPainter {
  final List<RatingPoint> history;
  final int minRating;
  final int maxRating;
  final int ratingRange;

  RatingGraphPainter({
    required this.history,
    required this.minRating,
    required this.maxRating,
    required this.ratingRange,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (history.isEmpty) return;

    final paint = Paint()
      ..color = OceanColors.teal
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke;

    final pointPaint = Paint()
      ..color = OceanColors.teal
      ..style = PaintingStyle.fill;

    final gridPaint = Paint()
      ..color = OceanColors.seafoam.withOpacity(0.3)
      ..strokeWidth = 1.0;

    // Draw grid lines
    for (int i = 0; i <= 4; i++) {
      final y = size.height * i / 4;
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        gridPaint,
      );
    }

    // Calculate points
    final points = <Offset>[];
    for (int i = 0; i < history.length; i++) {
      final x = size.width * i / (history.length - 1);
      final normalizedRating = ratingRange > 0 
          ? (history[i].rating - minRating) / ratingRange
          : 0.5;
      final y = size.height * (1 - normalizedRating);
      points.add(Offset(x, y));
    }

    // Draw line
    if (points.length > 1) {
      final path = Path();
      path.moveTo(points[0].dx, points[0].dy);
      
      for (int i = 1; i < points.length; i++) {
        path.lineTo(points[i].dx, points[i].dy);
      }
      
      canvas.drawPath(path, paint);
    }

    // Draw points
    for (final point in points) {
      canvas.drawCircle(point, 4.0, pointPaint);
    }

    // Draw rating labels
    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
    );

    // Draw min and max rating labels
    textPainter.text = TextSpan(
      text: maxRating.toString(),
      style: const TextStyle(
        color: OceanColors.oceanBlue,
        fontSize: 12,
      ),
    );
    textPainter.layout();
    textPainter.paint(canvas, const Offset(5, 5));

    textPainter.text = TextSpan(
      text: minRating.toString(),
      style: const TextStyle(
        color: OceanColors.oceanBlue,
        fontSize: 12,
      ),
    );
    textPainter.layout();
    textPainter.paint(canvas, Offset(5, size.height - 20));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}