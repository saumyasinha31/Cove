import 'package:flutter/material.dart';
import '../theme/animation_constants.dart';

/// Animated list item with staggered entry animations
class AnimatedListItem extends StatefulWidget {
  /// The child widget to animate
  final Widget child;
  
  /// Index of the item in the list (used for stagger delay)
  final int index;
  
  /// Base delay before animation starts
  final Duration baseDelay;
  
  /// Stagger delay between items
  final Duration staggerDelay;
  
  /// Animation duration
  final Duration animationDuration;
  
  /// Animation curve
  final Curve animationCurve;
  
  /// Animation type
  final AnimatedListItemType animationType;
  
  /// Slide direction for slide animations
  final SlideDirection slideDirection;
  
  /// Scale factor for scale animations
  final double scaleFactor;
  
  /// Slide offset distance
  final double slideOffset;
  
  const AnimatedListItem({
    super.key,
    required this.child,
    required this.index,
    this.baseDelay = Duration.zero,
    this.staggerDelay = AnimationConstants.listItemDelay,
    this.animationDuration = AnimationConstants.normal,
    this.animationCurve = AnimationConstants.easeOut,
    this.animationType = AnimatedListItemType.fadeSlideUp,
    this.slideDirection = SlideDirection.up,
    this.scaleFactor = 0.8,
    this.slideOffset = 50.0,
  });

  @override
  State<AnimatedListItem> createState() => _AnimatedListItemState();
}

class _AnimatedListItemState extends State<AnimatedListItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;
  
  @override
  void initState() {
    super.initState();
    
    _animationController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    
    _setupAnimations();
    _startAnimation();
  }
  
  void _setupAnimations() {
    final curve = CurvedAnimation(
      parent: _animationController,
      curve: widget.animationCurve,
    );
    
    // Fade animation
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(curve);
    
    // Slide animation
    _slideAnimation = Tween<Offset>(
      begin: _getSlideBeginOffset(),
      end: Offset.zero,
    ).animate(curve);
    
    // Scale animation
    _scaleAnimation = Tween<double>(
      begin: widget.scaleFactor,
      end: 1.0,
    ).animate(curve);
  }
  
  Offset _getSlideBeginOffset() {
    switch (widget.slideDirection) {
      case SlideDirection.up:
        return Offset(0, widget.slideOffset / 100);
      case SlideDirection.down:
        return Offset(0, -widget.slideOffset / 100);
      case SlideDirection.left:
        return Offset(widget.slideOffset / 100, 0);
      case SlideDirection.right:
        return Offset(-widget.slideOffset / 100, 0);
    }
  }
  
  void _startAnimation() {
    final totalDelay = widget.baseDelay + 
        Duration(milliseconds: widget.staggerDelay.inMilliseconds * widget.index);
    
    Future.delayed(totalDelay, () {
      if (mounted) {
        _animationController.forward();
      }
    });
  }
  
  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return _buildAnimatedWidget();
      },
    );
  }
  
  Widget _buildAnimatedWidget() {
    switch (widget.animationType) {
      case AnimatedListItemType.fade:
        return FadeTransition(
          opacity: _fadeAnimation,
          child: widget.child,
        );
        
      case AnimatedListItemType.slide:
        return SlideTransition(
          position: _slideAnimation,
          child: widget.child,
        );
        
      case AnimatedListItemType.scale:
        return ScaleTransition(
          scale: _scaleAnimation,
          child: widget.child,
        );
        
      case AnimatedListItemType.fadeSlideUp:
        return FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: widget.child,
          ),
        );
        
      case AnimatedListItemType.fadeScale:
        return FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: widget.child,
          ),
        );
        
      case AnimatedListItemType.slideScale:
        return SlideTransition(
          position: _slideAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: widget.child,
          ),
        );
        
      case AnimatedListItemType.all:
        return FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: widget.child,
            ),
          ),
        );
    }
  }
}

/// Staggered list widget that automatically applies animations to children
class StaggeredAnimatedList extends StatelessWidget {
  /// List of children to animate
  final List<Widget> children;
  
  /// Scroll direction
  final Axis scrollDirection;
  
  /// Whether the list should shrink wrap
  final bool shrinkWrap;
  
  /// Physics for the scroll view
  final ScrollPhysics? physics;
  
  /// Padding for the list
  final EdgeInsets? padding;
  
  /// Base delay before animations start
  final Duration baseDelay;
  
  /// Stagger delay between items
  final Duration staggerDelay;
  
  /// Animation duration for each item
  final Duration animationDuration;
  
  /// Animation curve
  final Curve animationCurve;
  
  /// Animation type for all items
  final AnimatedListItemType animationType;
  
  /// Slide direction for slide animations
  final SlideDirection slideDirection;
  
  const StaggeredAnimatedList({
    super.key,
    required this.children,
    this.scrollDirection = Axis.vertical,
    this.shrinkWrap = false,
    this.physics,
    this.padding,
    this.baseDelay = Duration.zero,
    this.staggerDelay = AnimationConstants.listItemDelay,
    this.animationDuration = AnimationConstants.normal,
    this.animationCurve = AnimationConstants.easeOut,
    this.animationType = AnimatedListItemType.fadeSlideUp,
    this.slideDirection = SlideDirection.up,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: scrollDirection,
      shrinkWrap: shrinkWrap,
      physics: physics,
      padding: padding,
      itemCount: children.length,
      itemBuilder: (context, index) {
        return AnimatedListItem(
          index: index,
          baseDelay: baseDelay,
          staggerDelay: staggerDelay,
          animationDuration: animationDuration,
          animationCurve: animationCurve,
          animationType: animationType,
          slideDirection: slideDirection,
          child: children[index],
        );
      },
    );
  }
}

/// Column with staggered animations
class StaggeredAnimatedColumn extends StatelessWidget {
  /// List of children to animate
  final List<Widget> children;
  
  /// Main axis alignment
  final MainAxisAlignment mainAxisAlignment;
  
  /// Cross axis alignment
  final CrossAxisAlignment crossAxisAlignment;
  
  /// Main axis size
  final MainAxisSize mainAxisSize;
  
  /// Base delay before animations start
  final Duration baseDelay;
  
  /// Stagger delay between items
  final Duration staggerDelay;
  
  /// Animation duration for each item
  final Duration animationDuration;
  
  /// Animation curve
  final Curve animationCurve;
  
  /// Animation type for all items
  final AnimatedListItemType animationType;
  
  const StaggeredAnimatedColumn({
    super.key,
    required this.children,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.mainAxisSize = MainAxisSize.max,
    this.baseDelay = Duration.zero,
    this.staggerDelay = AnimationConstants.listItemDelay,
    this.animationDuration = AnimationConstants.normal,
    this.animationCurve = AnimationConstants.easeOut,
    this.animationType = AnimatedListItemType.fadeSlideUp,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: mainAxisAlignment,
      crossAxisAlignment: crossAxisAlignment,
      mainAxisSize: mainAxisSize,
      children: children.asMap().entries.map((entry) {
        return AnimatedListItem(
          index: entry.key,
          baseDelay: baseDelay,
          staggerDelay: staggerDelay,
          animationDuration: animationDuration,
          animationCurve: animationCurve,
          animationType: animationType,
          child: entry.value,
        );
      }).toList(),
    );
  }
}

/// Row with staggered animations
class StaggeredAnimatedRow extends StatelessWidget {
  /// List of children to animate
  final List<Widget> children;
  
  /// Main axis alignment
  final MainAxisAlignment mainAxisAlignment;
  
  /// Cross axis alignment
  final CrossAxisAlignment crossAxisAlignment;
  
  /// Main axis size
  final MainAxisSize mainAxisSize;
  
  /// Base delay before animations start
  final Duration baseDelay;
  
  /// Stagger delay between items
  final Duration staggerDelay;
  
  /// Animation duration for each item
  final Duration animationDuration;
  
  /// Animation curve
  final Curve animationCurve;
  
  /// Animation type for all items
  final AnimatedListItemType animationType;
  
  const StaggeredAnimatedRow({
    super.key,
    required this.children,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.mainAxisSize = MainAxisSize.max,
    this.baseDelay = Duration.zero,
    this.staggerDelay = AnimationConstants.listItemDelay,
    this.animationDuration = AnimationConstants.normal,
    this.animationCurve = AnimationConstants.easeOut,
    this.animationType = AnimatedListItemType.fadeSlideUp,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: mainAxisAlignment,
      crossAxisAlignment: crossAxisAlignment,
      mainAxisSize: mainAxisSize,
      children: children.asMap().entries.map((entry) {
        return AnimatedListItem(
          index: entry.key,
          baseDelay: baseDelay,
          staggerDelay: staggerDelay,
          animationDuration: animationDuration,
          animationCurve: animationCurve,
          animationType: animationType,
          slideDirection: SlideDirection.left,
          child: entry.value,
        );
      }).toList(),
    );
  }
}

/// Animation type enum
enum AnimatedListItemType {
  fade,
  slide,
  scale,
  fadeSlideUp,
  fadeScale,
  slideScale,
  all,
}

/// Slide direction enum
enum SlideDirection {
  up,
  down,
  left,
  right,
}