import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/ocean_card.dart';
import '../controllers/resources_controller.dart';
import 'copy_button.dart';

class TemplateEditor extends StatefulWidget {
  final String templateName;
  final String initialContent;
  final String hintText;
  final VoidCallback? onChanged;

  const TemplateEditor({
    super.key,
    required this.templateName,
    required this.initialContent,
    required this.hintText,
    this.onChanged,
  });

  @override
  State<TemplateEditor> createState() => _TemplateEditorState();
}

class _TemplateEditorState extends State<TemplateEditor> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  bool _isEditing = false;
  bool _hasChanges = false;
  bool _isExpanded = false;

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
      await controller.updateResourceContent(widget.templateName, _controller.text);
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
      _isExpanded = true;
    });
    _focusNode.requestFocus();
  }

  void _toggleExpanded() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  String _getPreviewText() {
    if (_controller.text.isEmpty) return widget.hintText;
    
    const maxLength = 100;
    if (_controller.text.length <= maxLength) {
      return _controller.text;
    }
    
    return '${_controller.text.substring(0, maxLength)}...';
  }

  @override
  Widget build(BuildContext context) {
    return OceanCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with template name, expand/collapse, and copy button
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: _toggleExpanded,
                  child: Row(
                    children: [
                      Icon(
                        _isExpanded ? Icons.expand_less : Icons.expand_more,
                        color: OceanColors.teal,
                        size: 20,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Expanded(
                        child: Text(
                          widget.templateName,
                          style: AppTextStyles.headlineLarge.copyWith(
                            color: OceanColors.navy,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (_controller.text.isNotEmpty)
                CopyButton(
                  content: _controller.text,
                  resourceName: widget.templateName,
                ),
            ],
          ),
          
          const SizedBox(height: AppSpacing.md),
          
          // Preview or full editor
          if (!_isExpanded)
            // Collapsed preview
            GestureDetector(
              onTap: _toggleExpanded,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: OceanColors.pearl.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: Colors.transparent,
                    width: 1,
                  ),
                ),
                child: Text(
                  _getPreviewText(),
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: _controller.text.isEmpty 
                        ? OceanColors.oceanBlue.withOpacity(0.6)
                        : OceanColors.deepBlue,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            )
          else
            // Expanded editor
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
                        maxLines: null,
                        minLines: 5,
                        style: AppTextStyles.bodyLarge,
                        decoration: InputDecoration(
                          hintText: widget.hintText,
                          hintStyle: AppTextStyles.bodyLarge.copyWith(
                            color: OceanColors.oceanBlue.withOpacity(0.6),
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                        ),
                      )
                    : ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 120),
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: Text(
                            _controller.text.isEmpty ? widget.hintText : _controller.text,
                            style: AppTextStyles.bodyLarge.copyWith(
                              color: _controller.text.isEmpty 
                                  ? OceanColors.oceanBlue.withOpacity(0.6)
                                  : OceanColors.deepBlue,
                            ),
                          ),
                        ),
                      ),
              ),
            ),
          
          // Save indicator and actions
          if (_isExpanded) ...[
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                if (_hasChanges) ...[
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
                const Spacer(),
                if (_controller.text.isNotEmpty)
                  CopyButton(
                    content: _controller.text,
                    resourceName: widget.templateName,
                    showLabel: true,
                    label: 'Copy Template',
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}