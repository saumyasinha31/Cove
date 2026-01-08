import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/ocean_colors.dart';
import '../theme/ocean_gradients.dart';
import '../theme/app_spacing.dart';
import '../theme/animation_constants.dart';
import '../theme/app_text_styles.dart';

/// Ocean-themed progress indicator with various display options
class OceanProgressIndicator extends StatefulWidget {
  /// Progress value between 0.0 and 1.0
  final double progress;
  
  /// Type of progress indicator
  final ProgressIndicatorType type;
  
  /// Size of the indicator
  final ProgressIndicatorSize size;
  
  /// Whether to show the progress label
  final bool showLabel;
  
  /// Custom label text (overrides percentage)
  final String? customLabel;
  
  /// Label position relative to indicator
  final LabelPosition labelPosition;
  
  /// Custom colors
  final Color? backgroundColor;
  final Color? progressColor;
  
  /// Whether to use gradient
  final bool useGradient;
  
  /// Custom gradient
  final Gradient? customGradient;
  
  /// Animation duration
  final Duration animationDuration;
  
  /// Whether to animate on first build
  final bool animateOnInit;
  
  const OceanProgressIndicator({
    super.key,
    required this.progress,
    this.type = ProgressIndicatorType.linear,
    this.size = ProgressIndicatorSize.medium,
    this.showLabel = true,
    this.customLabel,
    this.labelPosition = LabelPosition.right,
    this.backgroundColor,
    this.progressColor,
    this.useGradient = true,
    this.customGradient,
    this.animationDuration = AnimationConstants.progressAnimation,
    this.animateOnInit = true,
  }) : assert(progress >= 0.0 && progress <= 1.0, 'Progress must be between 0.0 and 1.0');

  @override
  State<OceanProgressIndicator> createState() => _OceanProgressIndicatorState();
}

class _OceanProgressIndicatorState extends State<OceanProgressIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _progressAnimation;

  @override
  void initState() {
    super.initState();
    
    _animationController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    
    _progressAnimation = Tween<double>(
      begin: widget.animateOnInit ? 0.0 : widget.progress,
      end: widget.progress,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: AnimationConstants.easeOut,
    ));
    
    if (widget.animateOnInit) {
      _animationController.forward();
    }
  }

  @override
  void didUpdateWidget(OceanProgressIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    
    if (oldWidget.progress != widget.progress) {
      _progressAnimation = Tween<double>(
        begin: _progressAnimation.value,
        end: widget.progress,
      ).animate(CurvedAnimation(
        parent: _animationController,
        curve: AnimationConstants.easeOut,
      ));
      
      _animationController.reset();
      _animationController.forward();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _progressAnimation,
      builder: (context, child) {
        return _buildProgressIndicator();
      },
    );
  }

  Widget _buildProgressIndicator() {
    switch (widget.type) {
      case ProgressIndicatorType.linear:
        return _buildLinearIndicator();
      case ProgressIndicatorType.circular:
        return _buildCircularIndicator();
      case ProgressIndicatorType.ring:
        return _buildRingIndicator();
      case ProgressIndicatorType.wave:
        return _buildWaveIndicator();
    }
  }

  Widget _buildLinearIndicator() {
    final indicator = Container(
      height: _getLinearHeight(),
      decoration: BoxDecoration(
        color: widget.backgroundColor ?? OceanColors.lightGrey,
        borderRadius: BorderRadius.circular(_getLinearHeight() / 2),
      ),
      child: Stack(
        children: [
          FractionallySizedBox(
            widthFactor: _progressAnimation.value,
            child: Container(
              decoration: BoxDecoration(
                gradient: _getGradient(),
                color: _getProgressColor(),
                borderRadius: BorderRadius.circular(_getLinearHeight() / 2),
                boxShadow: [
                  BoxShadow(
                    color: (_getProgressColor() ?? OceanColors.aqua).withOpacity(0.3),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );

    if (!widget.showLabel) return indicator;

    return _wrapWithLabel(indicator);
  }

  Widget _buildCircularIndicator() {
    final size = _getCircularSize();
    final strokeWidth = _getStrokeWidth();
    
    final indicator = SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background circle
          CircularProgressIndicator(
            value: 1.0,
            strokeWidth: strokeWidth,
            backgroundColor: widget.backgroundColor ?? OceanColors.lightGrey,
            valueColor: AlwaysStoppedAnimation<Color>(
              widget.backgroundColor ?? OceanColors.lightGrey,
            ),
          ),
          // Progress circle
          CircularProgressIndicator(
            value: _progressAnimation.value,
            strokeWidth: strokeWidth,
            backgroundColor: Colors.transparent,
            valueColor: AlwaysStoppedAnimation<Color>(
              _getProgressColor() ?? OceanColors.aqua,
            ),
          ),
          // Center label
          if (widget.showLabel && widget.labelPosition == LabelPosition.center)
            _buildLabel(),
        ],
      ),
    );

    if (!widget.showLabel || widget.labelPosition == LabelPosition.center) {
      return indicator;
    }

    return _wrapWithLabel(indicator);
  }

  Widget _buildRingIndicator() {
    final size = _getCircularSize();
    final strokeWidth = _getStrokeWidth() * 1.5;
    
    return CustomPaint(
      size: Size(size, size),
      painter: RingProgressPainter(
        progress: _progressAnimation.value,
        backgroundColor: widget.backgroundColor ?? OceanColors.lightGrey,
        progressColor: _getProgressColor() ?? OceanColors.aqua,
        strokeWidth: strokeWidth,
        useGradient: widget.useGradient,
        gradient: _getGradient(),
      ),
      child: widget.showLabel && widget.labelPosition == LabelPosition.center
          ? SizedBox(
              width: size,
              height: size,
              child: Center(child: _buildLabel()),
            )
          : null,
    );
  }

  Widget _buildWaveIndicator() {
    final size = _getCircularSize();
    
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: WaveProgressPainter(
          progress: _progressAnimation.value,
          backgroundColor: widget.backgroundColor ?? OceanColors.lightGrey,
          progressColor: _getProgressColor() ?? OceanColors.aqua,
          useGradient: widget.useGradient,
          gradient: _getGradient(),
        ),
        child: widget.showLabel && widget.labelPosition == LabelPosition.center
            ? Center(child: _buildLabel())
            : null,
      ),
    );
  }

  Widget _wrapWithLabel(Widget indicator) {
    final label = _buildLabel();
    
    switch (widget.labelPosition) {
      case LabelPosition.top:
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [label, const SizedBox(height: AppSpacing.xs), indicator],
        );
      case LabelPosition.bottom:
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [indicator, const SizedBox(height: AppSpacing.xs), label],
        );
      case LabelPosition.left:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [label, const SizedBox(width: AppSpacing.sm), indicator],
        );
      case LabelPosition.right:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [indicator, const SizedBox(width: AppSpacing.sm), label],
        );
      case LabelPosition.center:
        return indicator; // Label is already centered
    }
  }

  Widget _buildLabel() {
    final text = widget.customLabel ?? '${(_progressAnimation.value * 100).round()}%';
    
    return Text(
      text,
      style: _getLabelStyle(),
    );
  }

  double _getLinearHeight() {
    switch (widget.size) {
      case ProgressIndicatorSize.small:
        return 4.0;
      case ProgressIndicatorSize.medium:
        return 8.0;
      case ProgressIndicatorSize.large:
        return 12.0;
    }
  }

  double _getCircularSize() {
    switch (widget.size) {
      case ProgressIndicatorSize.small:
        return 40.0;
      case ProgressIndicatorSize.medium:
        return 60.0;
      case ProgressIndicatorSize.large:
        return 80.0;
    }
  }

  double _getStrokeWidth() {
    switch (widget.size) {
      case ProgressIndicatorSize.small:
        return 3.0;
      case ProgressIndicatorSize.medium:
        return 4.0;
      case ProgressIndicatorSize.large:
        return 6.0;
    }
  }

  TextStyle _getLabelStyle() {
    switch (widget.size) {
      case ProgressIndicatorSize.small:
        return AppTextStyles.labelSmall.copyWith(color: OceanColors.oceanBlue);
      case ProgressIndicatorSize.medium:
        return AppTextStyles.labelMedium.copyWith(color: OceanColors.oceanBlue);
      case ProgressIndicatorSize.large:
        return AppTextStyles.labelLarge.copyWith(color: OceanColors.oceanBlue);
    }
  }

  Gradient? _getGradient() {
    if (widget.customGradient != null) return widget.customGradient;
    if (widget.useGradient) return OceanGradients.progressGradient;
    return null;
  }

  Color? _getProgressColor() {
    if (widget.useGradient || widget.customGradient != null) return null;
    return widget.progressColor ?? OceanColors.aqua;
  }
}

/// Custom painter for ring progress indicator
class RingProgressPainter extends CustomPainter {
  final double progress;
  final Color backgroundColor;
  final Color progressColor;
  final double strokeWidth;
  final bool useGradient;
  final Gradient? gradient;

  RingProgressPainter({
    required this.progress,
    required this.backgroundColor,
    required this.progressColor,
    required this.strokeWidth,
    required this.useGradient,
    this.gradient,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    // Background ring
    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Progress ring
    final progressPaint = Paint()
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    if (useGradient && gradient != null) {
      progressPaint.shader = gradient!.createShader(
        Rect.fromCircle(center: center, radius: radius),
      );
    } else {
      progressPaint.color = progressColor;
    }

    final sweepAngle = 2 * 3.14159 * progress;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -3.14159 / 2, // Start from top
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

/// Custom painter for wave progress indicator
class WaveProgressPainter extends CustomPainter {
  final double progress;
  final Color backgroundColor;
  final Color progressColor;
  final bool useGradient;
  final Gradient? gradient;

  WaveProgressPainter({
    required this.progress,
    required this.backgroundColor,
    required this.progressColor,
    required this.useGradient,
    this.gradient,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Background circle
    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Wave progress
    final progressPaint = Paint()
      ..style = PaintingStyle.fill;

    if (useGradient && gradient != null) {
      progressPaint.shader = gradient!.createShader(
        Rect.fromCircle(center: center, radius: radius),
      );
    } else {
      progressPaint.color = progressColor;
    }

    // Create wave path
    final path = Path();
    final waveHeight = size.height * (1 - progress);
    
    path.moveTo(0, waveHeight);
    
    // Create wave effect
    for (double x = 0; x <= size.width; x += 1) {
      final waveOffset = 10 * math.sin((x / size.width) * 4 * 3.14159);
      path.lineTo(x, waveHeight + waveOffset);
    }
    
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    // Clip to circle
    canvas.clipPath(Path()..addOval(Rect.fromCircle(center: center, radius: radius)));
    canvas.drawPath(path, progressPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

/// Progress indicator type enum
enum ProgressIndicatorType {
  linear,
  circular,
  ring,
  wave,
}

/// Progress indicator size enum
enum ProgressIndicatorSize {
  small,
  medium,
  large,
}

/// Label position enum
enum LabelPosition {
  top,
  bottom,
  left,
  right,
  center,
}

