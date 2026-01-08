import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/resources_controller.dart';
import '../widgets/editable_resource_field.dart';
import '../widgets/template_editor.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/ocean_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/animated_list_item.dart';
import '../../../../core/widgets/ocean_card.dart';

class ResourcesVaultScreen extends GetView<ResourcesController> {
  const ResourcesVaultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: OceanColors.pearl,
      appBar: AppBar(
        title: const Text('Resources Vault'),
        backgroundColor: OceanColors.navy,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading) {
            return const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(OceanColors.teal),
              ),
            );
          }

          if (controller.error != null) {
            return _buildErrorState();
          }

          return RefreshIndicator(
            onRefresh: controller.refresh,
            color: OceanColors.teal,
            child: _buildContent(),
          );
        }),
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: OceanColors.coral,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Something went wrong',
              style: AppTextStyles.headlineLarge.copyWith(
                color: OceanColors.navy,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              controller.error ?? 'Unknown error occurred',
              style: AppTextStyles.bodyLarge.copyWith(
                color: OceanColors.deepBlue,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            ElevatedButton(
              onPressed: () {
                controller.clearError();
                controller.refresh();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: OceanColors.teal,
                foregroundColor: Colors.white,
              ),
              child: const Text('Try Again'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          _buildHeader(),
          
          const SizedBox(height: AppSpacing.lg),
          
          // Professional Links Section
          _buildLinksSection(),
          
          const SizedBox(height: AppSpacing.xl),
          
          // Templates Section
          _buildTemplatesSection(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return OceanCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Resources Vault',
            style: AppTextStyles.displayMedium.copyWith(
              color: OceanColors.navy,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Store and quickly access your professional links and templates. Tap any field to edit, and use the copy buttons to quickly share your information.',
            style: AppTextStyles.bodyLarge.copyWith(
              color: OceanColors.deepBlue,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLinksSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Professional Links',
          style: AppTextStyles.displayMedium.copyWith(
            color: OceanColors.navy,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          'Keep your important professional links organized and easily accessible.',
          style: AppTextStyles.bodyLarge.copyWith(
            color: OceanColors.deepBlue,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        
        // Link resource fields
        ...controller.linkResourceNames.asMap().entries.map((entry) {
          final index = entry.key;
          final resourceName = entry.value;
          
          return AnimatedListItem(
            index: index,
            child: Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: FutureBuilder<String>(
                future: controller.getResourceContent(resourceName),
                builder: (context, snapshot) {
                  final content = snapshot.data ?? '';
                  return EditableResourceField(
                    resourceName: resourceName,
                    initialContent: content,
                    hintText: _getHintText(resourceName),
                    onChanged: () => controller.refresh(),
                  );
                },
              ),
            ),
          );
        }).toList(),
      ],
    );
  }

  Widget _buildTemplatesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Message Templates',
          style: AppTextStyles.displayMedium.copyWith(
            color: OceanColors.navy,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          'Create and store reusable templates for emails, messages, and other communications.',
          style: AppTextStyles.bodyLarge.copyWith(
            color: OceanColors.deepBlue,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        
        // Template editors
        ...controller.templateResourceNames.asMap().entries.map((entry) {
          final index = entry.key;
          final templateName = entry.value;
          
          return AnimatedListItem(
            index: index,
            child: Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: FutureBuilder<String>(
                future: controller.getResourceContent(templateName),
                builder: (context, snapshot) {
                  final content = snapshot.data ?? '';
                  return TemplateEditor(
                    templateName: templateName,
                    initialContent: content,
                    hintText: _getTemplateHintText(templateName),
                    onChanged: () => controller.refresh(),
                  );
                },
              ),
            ),
          );
        }).toList(),
      ],
    );
  }

  String _getHintText(String resourceName) {
    switch (resourceName) {
      case 'Resume':
        return 'Enter your resume link (Google Drive, Dropbox, etc.)';
      case 'LinkedIn Profile':
        return 'Enter your LinkedIn profile URL';
      case 'Portfolio':
        return 'Enter your portfolio website URL';
      case 'GitHub Profile':
        return 'Enter your GitHub profile URL';
      default:
        return 'Enter your $resourceName';
    }
  }

  String _getTemplateHintText(String templateName) {
    switch (templateName) {
      case 'Cover Letter Template':
        return 'Write a template for your cover letters. You can include placeholders like [Company Name] and [Position] that you can replace when using the template.';
      case 'Follow-up Email Template':
        return 'Create a template for following up on job applications or interviews.';
      case 'Thank You Email Template':
        return 'Write a template for thank you emails after interviews.';
      case 'Connection Request Template':
        return 'Create a template for LinkedIn connection requests or networking messages.';
      default:
        return 'Write your $templateName here...';
    }
  }
}