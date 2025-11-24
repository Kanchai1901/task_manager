// Lightweight Result type used for returning success/failure without
// throwing exceptions. This file intentionally keeps the API simple.

/// Represents either a success with a value of type [T], or a failure
/// with an error message.
abstract class Result<T> {
  const Result();
}

class Success<T> extends Result<T> {
  final T value;
  const Success(this.value);

  @override
  String toString() => 'Success(${value.toString()})';
}

class Failure<T> extends Result<T> {
  final String message;
  const Failure(this.message);

  @override
  String toString() => 'Failure($message)';
}
