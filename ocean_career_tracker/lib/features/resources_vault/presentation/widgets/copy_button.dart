import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_spacing.dart';
import '../controllers/resources_controller.dart';

class CopyButton extends StatefulWidget {
  final String content;
  final String? resourceName;
  final IconData? icon;
  final String? label;
  final bool showLabel;

  const CopyButton({
    super.key,
    required this.content,
    this.resourceName,
    this.icon,
    this.label,
    this.showLabel = false,
  });

  @override
  State<CopyButton> createState() => _CopyButtonState();
}

class _CopyButtonState extends State<CopyButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    setState(() {
      _isPressed = true;
    });
    _animationController.forward();
  }

  void _onTapUp(TapUpDetails details) {
    setState(() {
      _isPressed = false;
    });
    _animationController.reverse();
  }

  void _onTapCancel() {
    setState(() {
      _isPressed = false;
    });
    _animationController.reverse();
  }

  void _copyToClipboard() async {
    if (widget.content.isEmpty) {
      Get.snackbar(
        'Nothing to Copy',
        'This field is empty',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
      return;
    }

    final controller = Get.find<ResourcesController>();
    await controller.copyToClipboard(
      widget.content,
      resourceName: widget.resourceName,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _scaleAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: GestureDetector(
            onTapDown: _onTapDown,
            onTapUp: _onTapUp,
            onTapCancel: _onTapCancel,
            onTap: _copyToClipboard,
            child: Container(
              padding: EdgeInsets.all(
                widget.showLabel ? AppSpacing.sm : AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: _isPressed 
                    ? OceanColors.teal.withOpacity(0.2)
                    : OceanColors.teal.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: OceanColors.teal.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: widget.showLabel
                  ? Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          widget.icon ?? Icons.copy,
                          size: 16,
                          color: OceanColors.teal,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Text(
                          widget.label ?? 'Copy',
                          style: AppTextStyles.labelLarge.copyWith(
                            color: OceanColors.teal,
                          ),
                        ),
                      ],
                    )
                  : Icon(
                      widget.icon ?? Icons.copy,
                      size: 20,
                      color: OceanColors.teal,
                    ),
            ),
          ),
        );
      },
    );
  }
}