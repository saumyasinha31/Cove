import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ocean_career_tracker/core/widgets/animated_progress_bar.dart';

void main() {
  group('AnimatedProgressBar', () {
    testWidgets('renders with correct progress', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AnimatedProgressBar(
              progress: 0.5,
              showPercentage: true,
            ),
          ),
        ),
      );

      // Let animation complete
      await tester.pumpAndSettle();

      expect(find.text('50%'), findsOneWidget);
    });

    testWidgets('updates progress when value changes', (WidgetTester tester) async {
      double progress = 0.3;
      
      await tester.pumpWidget(
        MaterialApp(
          home: StatefulBuilder(
            builder: (context, setState) {
              return Scaffold(
                body: Column(
                  children: [
                    AnimatedProgressBar(
                      progress: progress,
                      showPercentage: true,
                    ),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          progress = 0.7;
                        });
                      },
                      child: Text('Update'),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      );

      // Initial state
      await tester.pumpAndSettle();
      expect(find.text('30%'), findsOneWidget);

      // Update progress
      await tester.tap(find.text('Update'));
      await tester.pumpAndSettle();
      expect(find.text('70%'), findsOneWidget);
    });
  });

  group('AnimatedCircularProgressBar', () {
    testWidgets('renders circular progress', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AnimatedCircularProgressBar(
              progress: 0.6,
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();
      expect(find.byType(CircularProgressIndicator), findsNWidgets(2)); // Background + progress
      expect(find.text('60%'), findsOneWidget);
    });
  });
}