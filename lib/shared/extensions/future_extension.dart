import "dart:async";

extension FutureExtension on Future? {
  void get unawait => unawaited(this);
}

extension FutureExtensionNonNull on Future {
  void get unawait => unawaited(this);
}
