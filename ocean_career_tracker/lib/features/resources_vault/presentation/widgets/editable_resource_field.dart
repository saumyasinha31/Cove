import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/ocean_card.dart';
import '../controllers/resources_controller.dart';
import 'copy_button.dart';

class EditableResourceField extends StatefulWidget {
  final String resourceName;
  final String initialContent;
  final String hintText;
  final bool isMultiline;
  final VoidCallback? onChanged;

  const EditableResourceField({
    super.key,
    required this.resourceName,
    required this.initialContent,
    required this.hintText,
    this.isMultiline = false,
    this.onChanged,
  });

  @override
  State<EditableResourceField> createState() => _EditableResourceFieldState();
}

class _EditableResourceFieldState extends State<EditableResourceField> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  bool _isEditing = false;
  bool _hasChanges = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialContent);
    _focusNode = FocusNode();
    
    _controller.addListener(() {
      if (_controller.text != widget.initialContent) {
        setState(() {
          _hasChanges = true;
        });
      }
    });

    _focusNode.addListener(() {
      if (!_focusNode.hasFocus && _hasChanges) {
        _saveChanges();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _saveChanges() async {
    if (_hasChanges) {
      final controller = Get.find<ResourcesController>();
      await controller.updateResourceContent(widget.resourceName, _controller.text);
      setState(() {
        _hasChanges = false;
        _isEditing = false;
      });
      widget.onChanged?.call();
    }
  }

  void _startEditing() {
    setState(() {
      _isEditing = true;
    });
    _focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return OceanCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with resource name and copy button
          Row(
            children: [
              Expanded(
                child: Text(
                  widget.resourceName,
                  style: AppTextStyles.headlineLarge.copyWith(
                    color: OceanColors.navy,
                  ),
                ),
              ),
              if (_controller.text.isNotEmpty)
                CopyButton(
                  content: _controller.text,
                  resourceName: widget.resourceName,
                ),
            ],
          ),
          
          const SizedBox(height: AppSpacing.md),
          
          // Editable text field
          GestureDetector(
            onTap: _startEditing,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: _isEditing ? Colors.white : OceanColors.pearl.withOpacity(0.5),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: _isEditing ? OceanColors.teal : Colors.transparent,
                  width: _isEditing ? 2 : 1,
                ),
              ),
              child: _isEditing
                  ? TextField(
                      controller: _controller,
                      focusNode: _focusNode,
                      maxLines: widget.isMultiline ? null : 1,
                      minLines: widget.isMultiline ? 3 : 1,
                      style: AppTextStyles.bodyLarge,
                      decoration: InputDecoration(
                        hintText: widget.hintText,
                        hintStyle: AppTextStyles.bodyLarge.copyWith(
                          color: OceanColors.oceanBlue.withOpacity(0.6),
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                      ),
                      onSubmitted: (_) => _saveChanges(),
                    )
                  : Text(
                      _controller.text.isEmpty ? widget.hintText : _controller.text,
                      style: AppTextStyles.bodyLarge.copyWith(
                        color: _controller.text.isEmpty 
                            ? OceanColors.oceanBlue.withOpacity(0.6)
                            : OceanColors.deepBlue,
                      ),
                    ),
            ),
          ),
          
          // Save indicator
          if (_hasChanges)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.sm),
              child: Row(
                children: [
                  Icon(
                    Icons.edit,
                    size: 16,
                    color: OceanColors.teal,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Text(
                    'Tap outside to save changes',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: OceanColors.teal,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}