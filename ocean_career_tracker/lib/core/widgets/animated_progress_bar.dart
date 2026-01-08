import 'package:flutter/material.dart';
import '../theme/ocean_colors.dart';
import '../theme/ocean_gradients.dart';
import '../theme/app_spacing.dart';
import '../theme/animation_constants.dart';
import '../theme/app_text_styles.dart';

/// Animated progress bar with ocean theme and smooth transitions
class AnimatedProgressBar extends StatefulWidget {
  /// Progress value between 0.0 and 1.0
  final double progress;
  
  /// Height of the progress bar
  final double height;
  
  /// Background color of the progress bar
  final Color? backgroundColor;
  
  /// Progress color or gradient
  final Color? progressColor;
  
  /// Whether to use gradient for progress
  final bool useGradient;
  
  /// Custom gradient for progress (overrides useGradient)
  final Gradient? progressGradient;
  
  /// Border radius of the progress bar
  final double? borderRadius;
  
  /// Whether to show percentage text
  final bool showPercentage;
  
  /// Text style for percentage
  final TextStyle? percentageStyle;
  
  /// Animation duration for progress changes
  final Duration animationDuration;
  
  /// Animation curve for progress changes
  final Curve animationCurve;
  
  /// Whether to show a subtle glow effect
  final bool showGlow;
  
  const AnimatedProgressBar({
    super.key,
    required this.progress,
    this.height = 8.0,
    this.backgroundColor,
    this.progressColor,
    this.useGradient = true,
    this.progressGradient,
    this.borderRadius,
    this.showPercentage = false,
    this.percentageStyle,
    this.animationDuration = AnimationConstants.progressAnimation,
    this.animationCurve = AnimationConstants.easeOut,
    this.showGlow = false,
  }) : assert(progress >= 0.0 && progress <= 1.0, 'Progress must be between 0.0 and 1.0');

  @override
  State<AnimatedProgressBar> createState() => _AnimatedProgressBarState();
}

class _AnimatedProgressBarState extends State<AnimatedProgressBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _progressAnimation;
  double _currentProgress = 0.0;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    
    _progressAnimation = Tween<double>(
      begin: 0.0,
      end: widget.progress,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: widget.animationCurve,
    ));
    
    // Start animation
    _animationController.forward();
  }

  @override
  void didUpdateWidget(AnimatedProgressBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    
    if (oldWidget.progress != widget.progress) {
      _animateToNewProgress(widget.progress);
    }
    
    if (oldWidget.animationDuration != widget.animationDuration) {
      _animationController.duration = widget.animationDuration;
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _animateToNewProgress(double newProgress) {
    _progressAnimation = Tween<double>(
      begin: _currentProgress,
      end: newProgress,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: widget.animationCurve,
    ));
    
    _animationController.reset();
    _animationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _progressAnimation,
      builder: (context, child) {
        _currentProgress = _progressAnimation.value;
        
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: widget.height,
              decoration: BoxDecoration(
                color: widget.backgroundColor ?? OceanColors.lightGrey,
                borderRadius: BorderRadius.circular(
                  widget.borderRadius ?? widget.height / 2,
                ),
              ),
              child: Stack(
                children: [
                  // Progress fill
                  FractionallySizedBox(
                    widthFactor: _currentProgress,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: _getProgressGradient(),
                        color: _getProgressColor(),
                        borderRadius: BorderRadius.circular(
                          widget.borderRadius ?? widget.height / 2,
                        ),
                        boxShadow: widget.showGlow && _currentProgress > 0
                            ? [
                                BoxShadow(
                                  color: (widget.progressColor ?? OceanColors.aqua)
                                      .withOpacity(0.4),
                                  blurRadius: 8,
                                  spreadRadius: 1,
                                ),
                              ]
                            : null,
                      ),
                    ),
                  ),
                  // Shimmer effect for active progress
                  if (_currentProgress > 0)
                    FractionallySizedBox(
                      widthFactor: _currentProgress,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            widget.borderRadius ?? widget.height / 2,
                          ),
                        ),
                        child: _buildShimmerEffect(),
                      ),
                    ),
                ],
              ),
            ),
            if (widget.showPercentage) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(
                '${(_currentProgress * 100).round()}%',
                style: widget.percentageStyle ?? 
                    AppTextStyles.labelMedium.copyWith(
                      color: OceanColors.oceanBlue,
                    ),
              ),
            ],
          ],
        );
      },
    );
  }

  Gradient? _getProgressGradient() {
    if (widget.progressGradient != null) {
      return widget.progressGradient;
    }
    
    if (widget.useGradient) {
      return OceanGradients.progressGradient;
    }
    
    return null;
  }

  Color? _getProgressColor() {
    if (widget.useGradient || widget.progressGradient != null) {
      return null;
    }
    
    return widget.progressColor ?? OceanColors.aqua;
  }

  Widget _buildShimmerEffect() {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(
              widget.borderRadius ?? widget.height / 2,
            ),
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                Colors.transparent,
                Colors.white.withOpacity(0.3),
                Colors.transparent,
              ],
              stops: [
                0.0,
                _animationController.value,
                1.0,
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Circular animated progress indicator with ocean theme
class AnimatedCircularProgressBar extends StatefulWidget {
  /// Progress value between 0.0 and 1.0
  final double progress;
  
  /// Size of the circular progress indicator
  final double size;
  
  /// Stroke width of the progress ring
  final double strokeWidth;
  
  /// Background color of the progress ring
  final Color? backgroundColor;
  
  /// Progress color
  final Color? progressColor;
  
  /// Whether to use gradient for progress
  final bool useGradient;
  
  /// Whether to show percentage text in center
  final bool showPercentage;
  
  /// Text style for percentage
  final TextStyle? percentageStyle;
  
  /// Animation duration for progress changes
  final Duration animationDuration;
  
  /// Animation curve for progress changes
  final Curve animationCurve;
  
  const AnimatedCircularProgressBar({
    super.key,
    required this.progress,
    this.size = 60.0,
    this.strokeWidth = 6.0,
    this.backgroundColor,
    this.progressColor,
    this.useGradient = true,
    this.showPercentage = true,
    this.percentageStyle,
    this.animationDuration = AnimationConstants.progressAnimation,
    this.animationCurve = AnimationConstants.easeOut,
  }) : assert(progress >= 0.0 && progress <= 1.0, 'Progress must be between 0.0 and 1.0');

  @override
  State<AnimatedCircularProgressBar> createState() => _AnimatedCircularProgressBarState();
}

class _AnimatedCircularProgressBarState extends State<AnimatedCircularProgressBar>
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
      begin: 0.0,
      end: widget.progress,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: widget.animationCurve,
    ));
    
    _animationController.forward();
  }

  @override
  void didUpdateWidget(AnimatedCircularProgressBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    
    if (oldWidget.progress != widget.progress) {
      _progressAnimation = Tween<double>(
        begin: _progressAnimation.value,
        end: widget.progress,
      ).animate(CurvedAnimation(
        parent: _animationController,
        curve: widget.animationCurve,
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
        return SizedBox(
          width: widget.size,
          height: widget.size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Background circle
              CircularProgressIndicator(
                value: 1.0,
                strokeWidth: widget.strokeWidth,
                backgroundColor: widget.backgroundColor ?? OceanColors.lightGrey,
                valueColor: AlwaysStoppedAnimation<Color>(
                  widget.backgroundColor ?? OceanColors.lightGrey,
                ),
              ),
              // Progress circle
              CircularProgressIndicator(
                value: _progressAnimation.value,
                strokeWidth: widget.strokeWidth,
                backgroundColor: Colors.transparent,
                valueColor: AlwaysStoppedAnimation<Color>(
                  widget.progressColor ?? OceanColors.aqua,
                ),
              ),
              // Percentage text
              if (widget.showPercentage)
                Text(
                  '${(_progressAnimation.value * 100).round()}%',
                  style: widget.percentageStyle ?? 
                      AppTextStyles.labelLarge.copyWith(
                        color: OceanColors.navy,
                        fontWeight: FontWeight.bold,
                      ),
                ),
            ],
          ),
        );
      },
    );
  }
}