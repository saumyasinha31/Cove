import 'package:flutter/material.dart';
import 'widgets.dart';
import '../theme/app_spacing.dart';
import '../theme/ocean_colors.dart';

/// Demo screen to showcase all the core widgets
class WidgetDemoScreen extends StatefulWidget {
  const WidgetDemoScreen({super.key});

  @override
  State<WidgetDemoScreen> createState() => _WidgetDemoScreenState();
}

class _WidgetDemoScreenState extends State<WidgetDemoScreen> {
  double _progress = 0.3;
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ocean Widgets Demo'),
        backgroundColor: OceanColors.navy,
        foregroundColor: OceanColors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: StaggeredAnimatedColumn(
          children: [
            // Buttons Section
            _buildSection(
              'Buttons',
              [
                OceanButton.primary(
                  text: 'Primary Button',
                  onPressed: () {},
                  icon: Icons.star,
                ),
                const SizedBox(height: AppSpacing.sm),
                OceanButton.secondary(
                  text: 'Secondary Button',
                  onPressed: () {},
                ),
                const SizedBox(height: AppSpacing.sm),
                OceanButton.outline(
                  text: 'Outline Button',
                  onPressed: () {},
                ),
                const SizedBox(height: AppSpacing.sm),
                OceanButton.primary(
                  text: 'Loading Button',
                  onPressed: () {},
                  isLoading: _isLoading,
                ),
                const SizedBox(height: AppSpacing.sm),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _isLoading = !_isLoading;
                    });
                  },
                  child: Text(_isLoading ? 'Stop Loading' : 'Start Loading'),
                ),
              ],
            ),
            
            // Cards Section
            _buildSection(
              'Cards',
              [
                OceanCard.elevated(
                  child: const Text('Elevated Card'),
                  onTap: () {},
                ),
                OceanCard.gradient(
                  child: const Text(
                    'Gradient Card',
                    style: TextStyle(color: Colors.white),
                  ),
                  onTap: () {},
                ),
                OceanCard.flat(
                  child: const Text('Flat Card'),
                  onTap: () {},
                ),
              ],
            ),
            
            // Progress Bars Section
            _buildSection(
              'Progress Bars',
              [
                AnimatedProgressBar(
                  progress: _progress,
                  showPercentage: true,
                ),
                const SizedBox(height: AppSpacing.md),
                AnimatedCircularProgressBar(
                  progress: _progress,
                  size: 80,
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: Slider(
                        value: _progress,
                        onChanged: (value) {
                          setState(() {
                            _progress = value;
                          });
                        },
                      ),
                    ),
                    Text('${(_progress * 100).round()}%'),
                  ],
                ),
              ],
            ),
            
            // Progress Indicators Section
            _buildSection(
              'Progress Indicators',
              [
                OceanProgressIndicator(
                  progress: _progress,
                  type: ProgressIndicatorType.linear,
                  showLabel: true,
                ),
                const SizedBox(height: AppSpacing.md),
                OceanProgressIndicator(
                  progress: _progress,
                  type: ProgressIndicatorType.circular,
                  showLabel: true,
                  labelPosition: LabelPosition.center,
                ),
                const SizedBox(height: AppSpacing.md),
                OceanProgressIndicator(
                  progress: _progress,
                  type: ProgressIndicatorType.ring,
                  showLabel: true,
                  labelPosition: LabelPosition.bottom,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return OceanCard.elevated(
      margin: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: OceanColors.navy,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          ...children,
        ],
      ),
    );
  }
}