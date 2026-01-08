import 'package:flutter/material.dart';
import '../theme/ocean_colors.dart';
import '../theme/ocean_gradients.dart';
import '../theme/app_spacing.dart';
import '../theme/animation_constants.dart';

/// Ocean-themed card widget with smooth animations and elevation
class OceanCard extends StatefulWidget {
  /// The child widget to display inside the card
  final Widget child;
  
  /// Callback function when card is tapped
  final VoidCallback? onTap;
  
  /// Card variant - elevated, gradient, or flat
  final OceanCardVariant variant;
  
  /// Custom padding inside the card
  final EdgeInsets? padding;
  
  /// Custom margin around the card
  final EdgeInsets? margin;
  
  /// Custom border radius
  final double? borderRadius;
  
  /// Whether the card should have hover effects
  final bool enableHover;
  
  /// Custom background color (overrides variant color)
  final Color? backgroundColor;
  
  /// Custom elevation (overrides variant elevation)
  final double? elevation;
  
  const OceanCard({
    super.key,
    required this.child,
    this.onTap,
    this.variant = OceanCardVariant.elevated,
    this.padding,
    this.margin,
    this.borderRadius,
    this.enableHover = true,
    this.backgroundColor,
    this.elevation,
  });
  
  /// Factory constructor for elevated card
  factory OceanCard.elevated({
    Key? key,
    required Widget child,
    VoidCallback? onTap,
    EdgeInsets? padding,
    EdgeInsets? margin,
    double? borderRadius,
    bool enableHover = true,
    Color? backgroundColor,
    double? elevation,
  }) {
    return OceanCard(
      key: key,
      child: child,
      onTap: onTap,
      variant: OceanCardVariant.elevated,
      padding: padding,
      margin: margin,
      borderRadius: borderRadius,
      enableHover: enableHover,
      backgroundColor: backgroundColor,
      elevation: elevation,
    );
  }
  
  /// Factory constructor for gradient card
  factory OceanCard.gradient({
    Key? key,
    required Widget child,
    VoidCallback? onTap,
    EdgeInsets? padding,
    EdgeInsets? margin,
    double? borderRadius,
    bool enableHover = true,
  }) {
    return OceanCard(
      key: key,
      child: child,
      onTap: onTap,
      variant: OceanCardVariant.gradient,
      padding: padding,
      margin: margin,
      borderRadius: borderRadius,
      enableHover: enableHover,
    );
  }
  
  /// Factory constructor for flat card
  factory OceanCard.flat({
    Key? key,
    required Widget child,
    VoidCallback? onTap,
    EdgeInsets? padding,
    EdgeInsets? margin,
    double? borderRadius,
    bool enableHover = true,
    Color? backgroundColor,
  }) {
    return OceanCard(
      key: key,
      child: child,
      onTap: onTap,
      variant: OceanCardVariant.flat,
      padding: padding,
      margin: margin,
      borderRadius: borderRadius,
      enableHover: enableHover,
      backgroundColor: backgroundColor,
    );
  }

  @override
  State<OceanCard> createState() => _OceanCardState();
}

class _OceanCardState extends State<OceanCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _elevationAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: AnimationConstants.fast,
      vsync: this,
    );
    
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: AnimationConstants.cardHoverScale,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: AnimationConstants.easeOut,
    ));
    
    _elevationAnimation = Tween<double>(
      begin: _getBaseElevation(),
      end: _getBaseElevation() + 4.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: AnimationConstants.easeOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleHoverEnter() {
    if (widget.enableHover && widget.onTap != null) {
      _animationController.forward();
    }
  }

  void _handleHoverExit() {
    if (widget.enableHover) {
      _animationController.reverse();
    }
  }

  double _getBaseElevation() {
    if (widget.elevation != null) return widget.elevation!;
    
    switch (widget.variant) {
      case OceanCardVariant.elevated:
        return AnimationConstants.cardElevation;
      case OceanCardVariant.gradient:
        return AnimationConstants.cardElevation;
      case OceanCardVariant.flat:
        return 0.0;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Container(
          margin: widget.margin ?? const EdgeInsets.all(AppSpacing.sm),
          child: Transform.scale(
            scale: _scaleAnimation.value,
            child: MouseRegion(
              onEnter: (_) => _handleHoverEnter(),
              onExit: (_) => _handleHoverExit(),
              child: Material(
                elevation: _elevationAnimation.value,
                borderRadius: BorderRadius.circular(
                  widget.borderRadius ?? AppSpacing.radiusMD,
                ),
                color: Colors.transparent,
                child: Container(
                  decoration: _getCardDecoration(),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(
                      widget.borderRadius ?? AppSpacing.radiusMD,
                    ),
                    onTap: widget.onTap,
                    child: Container(
                      padding: widget.padding ?? 
                          const EdgeInsets.all(AppSpacing.md),
                      child: widget.child,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  BoxDecoration _getCardDecoration() {
    final borderRadius = BorderRadius.circular(
      widget.borderRadius ?? AppSpacing.radiusMD,
    );
    
    switch (widget.variant) {
      case OceanCardVariant.elevated:
        return BoxDecoration(
          color: widget.backgroundColor ?? OceanColors.white,
          borderRadius: borderRadius,
          boxShadow: [
            BoxShadow(
              color: OceanColors.navy.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        );
      case OceanCardVariant.gradient:
        return BoxDecoration(
          gradient: OceanGradients.cardGradient,
          borderRadius: borderRadius,
          boxShadow: [
            BoxShadow(
              color: OceanColors.teal.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        );
      case OceanCardVariant.flat:
        return BoxDecoration(
          color: widget.backgroundColor ?? OceanColors.pearl,
          borderRadius: borderRadius,
          border: Border.all(
            color: OceanColors.seafoam,
            width: 1,
          ),
        );
    }
  }
}

/// Card variant enum
enum OceanCardVariant {
  elevated,
  gradient,
  flat,
}