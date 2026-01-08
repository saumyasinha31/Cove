import 'package:flutter/material.dart';
import '../theme/ocean_colors.dart';
import '../theme/ocean_gradients.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_spacing.dart';
import '../theme/animation_constants.dart';

/// Ocean-themed button widget with smooth animations and micro-interactions
class OceanButton extends StatefulWidget {
  /// The text to display on the button
  final String text;
  
  /// Callback function when button is pressed
  final VoidCallback? onPressed;
  
  /// Button variant - primary, secondary, or outline
  final OceanButtonVariant variant;
  
  /// Button size - small, medium, or large
  final OceanButtonSize size;
  
  /// Whether the button should take full width
  final bool fullWidth;
  
  /// Custom icon to display before text
  final IconData? icon;
  
  /// Whether the button is in loading state
  final bool isLoading;
  
  const OceanButton({
    super.key,
    required this.text,
    this.onPressed,
    this.variant = OceanButtonVariant.primary,
    this.size = OceanButtonSize.medium,
    this.fullWidth = false,
    this.icon,
    this.isLoading = false,
  });
  
  /// Factory constructor for primary button
  factory OceanButton.primary({
    Key? key,
    required String text,
    VoidCallback? onPressed,
    OceanButtonSize size = OceanButtonSize.medium,
    bool fullWidth = false,
    IconData? icon,
    bool isLoading = false,
  }) {
    return OceanButton(
      key: key,
      text: text,
      onPressed: onPressed,
      variant: OceanButtonVariant.primary,
      size: size,
      fullWidth: fullWidth,
      icon: icon,
      isLoading: isLoading,
    );
  }
  
  /// Factory constructor for secondary button
  factory OceanButton.secondary({
    Key? key,
    required String text,
    VoidCallback? onPressed,
    OceanButtonSize size = OceanButtonSize.medium,
    bool fullWidth = false,
    IconData? icon,
    bool isLoading = false,
  }) {
    return OceanButton(
      key: key,
      text: text,
      onPressed: onPressed,
      variant: OceanButtonVariant.secondary,
      size: size,
      fullWidth: fullWidth,
      icon: icon,
      isLoading: isLoading,
    );
  }
  
  /// Factory constructor for outline button
  factory OceanButton.outline({
    Key? key,
    required String text,
    VoidCallback? onPressed,
    OceanButtonSize size = OceanButtonSize.medium,
    bool fullWidth = false,
    IconData? icon,
    bool isLoading = false,
  }) {
    return OceanButton(
      key: key,
      text: text,
      onPressed: onPressed,
      variant: OceanButtonVariant.outline,
      size: size,
      fullWidth: fullWidth,
      icon: icon,
      isLoading: isLoading,
    );
  }

  @override
  State<OceanButton> createState() => _OceanButtonState();
}

class _OceanButtonState extends State<OceanButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: AnimationConstants.buttonPress,
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: AnimationConstants.buttonPressScale,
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

  void _handleTapDown(TapDownDetails details) {
    if (widget.onPressed != null && !widget.isLoading) {
      setState(() => _isPressed = true);
      _animationController.forward();
    }
  }

  void _handleTapUp(TapUpDetails details) {
    _resetAnimation();
  }

  void _handleTapCancel() {
    _resetAnimation();
  }

  void _resetAnimation() {
    setState(() => _isPressed = false);
    _animationController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final isEnabled = widget.onPressed != null && !widget.isLoading;
    
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: GestureDetector(
            onTapDown: _handleTapDown,
            onTapUp: _handleTapUp,
            onTapCancel: _handleTapCancel,
            onTap: widget.onPressed,
            child: AnimatedOpacity(
              duration: AnimationConstants.fast,
              opacity: isEnabled ? 1.0 : AnimationConstants.disabledOpacity,
              child: Container(
                width: widget.fullWidth ? double.infinity : null,
                height: _getButtonHeight(),
                decoration: _getButtonDecoration(isEnabled),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
                    onTap: isEnabled ? widget.onPressed : null,
                    child: Container(
                      padding: _getButtonPadding(),
                      child: Row(
                        mainAxisSize: widget.fullWidth ? MainAxisSize.max : MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (widget.isLoading) ...[
                            SizedBox(
                              width: _getIconSize(),
                              height: _getIconSize(),
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  _getTextColor(isEnabled),
                                ),
                              ),
                            ),
                            SizedBox(width: AppSpacing.sm),
                          ] else if (widget.icon != null) ...[
                            Icon(
                              widget.icon,
                              size: _getIconSize(),
                              color: _getTextColor(isEnabled),
                            ),
                            SizedBox(width: AppSpacing.sm),
                          ],
                          Text(
                            widget.text,
                            style: _getTextStyle(isEnabled),
                          ),
                        ],
                      ),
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

  double _getButtonHeight() {
    switch (widget.size) {
      case OceanButtonSize.small:
        return 36.0;
      case OceanButtonSize.medium:
        return 44.0;
      case OceanButtonSize.large:
        return 52.0;
    }
  }

  EdgeInsets _getButtonPadding() {
    switch (widget.size) {
      case OceanButtonSize.small:
        return const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        );
      case OceanButtonSize.medium:
        return const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        );
      case OceanButtonSize.large:
        return const EdgeInsets.symmetric(
          horizontal: AppSpacing.xl,
          vertical: AppSpacing.lg,
        );
    }
  }

  double _getIconSize() {
    switch (widget.size) {
      case OceanButtonSize.small:
        return AppSpacing.iconSM;
      case OceanButtonSize.medium:
        return AppSpacing.iconMD;
      case OceanButtonSize.large:
        return AppSpacing.iconLG;
    }
  }

  BoxDecoration _getButtonDecoration(bool isEnabled) {
    switch (widget.variant) {
      case OceanButtonVariant.primary:
        return BoxDecoration(
          gradient: isEnabled ? OceanGradients.buttonGradient : null,
          color: isEnabled ? null : OceanColors.grey,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
          boxShadow: isEnabled && !_isPressed
              ? [
                  BoxShadow(
                    color: OceanColors.oceanBlue.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        );
      case OceanButtonVariant.secondary:
        return BoxDecoration(
          color: isEnabled ? OceanColors.seafoam : OceanColors.lightGrey,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
          boxShadow: isEnabled && !_isPressed
              ? [
                  BoxShadow(
                    color: OceanColors.teal.withOpacity(0.2),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        );
      case OceanButtonVariant.outline:
        return BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
          border: Border.all(
            color: isEnabled ? OceanColors.teal : OceanColors.grey,
            width: 2,
          ),
        );
    }
  }

  Color _getTextColor(bool isEnabled) {
    if (!isEnabled) return OceanColors.grey;
    
    switch (widget.variant) {
      case OceanButtonVariant.primary:
        return OceanColors.white;
      case OceanButtonVariant.secondary:
        return OceanColors.teal;
      case OceanButtonVariant.outline:
        return OceanColors.teal;
    }
  }

  TextStyle _getTextStyle(bool isEnabled) {
    final baseStyle = widget.variant == OceanButtonVariant.primary
        ? AppTextStyles.buttonText
        : AppTextStyles.buttonTextSecondary;
    
    final fontSize = switch (widget.size) {
      OceanButtonSize.small => 12.0,
      OceanButtonSize.medium => 14.0,
      OceanButtonSize.large => 16.0,
    };
    
    return baseStyle.copyWith(
      fontSize: fontSize,
      color: _getTextColor(isEnabled),
    );
  }
}

/// Button variant enum
enum OceanButtonVariant {
  primary,
  secondary,
  outline,
}

/// Button size enum
enum OceanButtonSize {
  small,
  medium,
  large,
}