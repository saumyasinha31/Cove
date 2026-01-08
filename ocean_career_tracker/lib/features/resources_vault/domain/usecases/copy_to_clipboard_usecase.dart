import '../../../../core/utils/clipboard_helper.dart';

class CopyToClipboardUseCase {
  const CopyToClipboardUseCase();

  Future<void> call(String content, {String? successMessage}) async {
    await ClipboardHelper.copyToClipboard(content, successMessage: successMessage);
  }
}