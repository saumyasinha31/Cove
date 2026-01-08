import 'package:get/get.dart';
import '../../features/interview_questions/presentation/bindings/interview_question_binding.dart';

/// Interview Questions feature binding for dependency injection
class InterviewQuestionsBinding extends Bindings {
  @override
  void dependencies() {
    // Use the actual interview question binding
    InterviewQuestionBinding().dependencies();
  }
}