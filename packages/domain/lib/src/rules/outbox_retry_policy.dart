final class OutboxRetryPolicy {
  final int maxAttempts;
  final List<Duration> delays;

  const OutboxRetryPolicy({
    this.maxAttempts = 6,
    this.delays = const [
      Duration(seconds: 2),
      Duration(seconds: 4),
      Duration(seconds: 8),
      Duration(seconds: 16),
      Duration(seconds: 30),
    ],
  });

  bool shouldRetry({
    required int attemptCount,
    required bool isNetworkOrServerError,
    int? httpStatus,
  }) {
    if (attemptCount >= maxAttempts) return false;
    if (isNetworkOrServerError) return true;
    return httpStatus == 408 ||
        httpStatus == 429 ||
        (httpStatus != null && httpStatus >= 500);
  }

  Duration delayForAttempt(int attemptCount) {
    if (attemptCount <= 0) return delays.first;
    final index = attemptCount - 1;
    return index < delays.length ? delays[index] : delays.last;
  }
}