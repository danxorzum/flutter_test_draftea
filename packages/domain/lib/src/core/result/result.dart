import 'package:meta/meta.dart';

/// Definition for a [Future] [Result].
typedef AsyncResult<T, E> = Future<Result<T, E>>;

/// {@template result}
/// A generic [Result] type that represents either a [Success] or a [Failure]
/// (failure).
///
/// Use [Result] to handle operations that can fail without throwing exceptions.
/// - [T] is the type of the success value.
/// - [E] is the type of the error value.
///
/// ### Example:
/// ```dart
/// final result = Result<int, String>.success(42);
///
/// // fold
/// result.fold(
///   onSuccess: (value) => print('Success: $value'),
///   onError: (error) => print('Error: $error'),
/// );
///
/// //Or with switch case
/// switch (result) {
///   case Success<int, String>(:final value):
///     print('Success: $value');
///   case Failure<int, String> (:final value):
///     print('Error: $value');
/// }
///
/// //Or with pattern matching
/// if (result case Success(:value)) {
///   print('Success: $value');
/// }
/// if (result case Failure (:value)) {
///   print('Error: $value');
/// }
/// ```
/// {@endtemplate}
@immutable
sealed class Result<T, E> {
  const Result();

  /// Executes [onSuccess] if the result is a [Success], or [onError] if it is
  /// an [Failure].
  ///
  /// Returns the result of the executed function.
  R fold<R>({
    required R Function(T) onSuccess,
    required R Function(E) onError,
  });

  /// Returns `true` if this is a [Success].
  bool get isSuccess => this is Success<T, E>;

  /// Returns `true` if this is a [Failure].
  bool get isFailure => this is Failure<T, E>;

  /// Returns the value if this is a [Success].
  ///
  /// Throws [StateError] if this is a [Failure].
  /// Use this method only when you are sure the result is a success.
  T expect() => fold(
    onSuccess: (v) => v,
    onError: (_) => throw StateError(
      'Result.expect() was called on a Failure. '
      'This indicates a programming error. '
      'Handle the Result before calling expect().',
    ),
  );

  /// Returns the error value if this is a [Failure].
  ///
  /// Throws [StateError] if this is a [Success].
  /// Use this method only when you are sure the result is a failure.
  ///
  E expectError() => fold(
    onSuccess: (_) => throw StateError(
      'Result.expectError() was called on a Success. '
      'This indicates a programming error. '
      'Handle the Result before calling expectError().',
    ),
    onError: (e) => e,
  );

  /// Returns the value if this is a [Success].
  ///
  /// If this is a [Failure], the [orElse] function is called with the error
  /// value to determine the result.
  T getOrElse(T Function(E) orElse) {
    return fold(
      onSuccess: (result) {
        return result;
      },
      onError: (err) {
        return orElse(err);
      },
    );
  }

  /// Executes [onSuccess] if the result is a [Success], or [onError] if it is
  /// a [Failure].
  void when({
    required void Function(T) onSuccess,
    required void Function(E) onError,
  }) {
    fold(
      onSuccess: onSuccess,
      onError: onError,
    );
  }
}

/// A [Result] representing a successful operation.
final class Success<T, E> extends Result<T, E> {
  /// Creates a [Success] with the given [value].
  const Success(this.value);

  /// The successful value.
  final T value;

  @override
  R fold<R>({
    required R Function(T) onSuccess,
    required R Function(E) onError,
  }) {
    return onSuccess(value);
  }
}

/// A [Result] representing a failed operation.
final class Failure<T, E> extends Result<T, E> {
  /// Creates a [Failure] with the given [value].
  const Failure(this.value);

  /// The error value.
  final E value;

  @override
  R fold<R>({
    required R Function(T) onSuccess,
    required R Function(E) onError,
  }) {
    return onError(value);
  }
}

/// Extension methods for transforming [Result] values.
extension ResultMappable<T, E> on Result<T, E> {
  /// Transforms the success value using [fn].
  ///
  /// If the result is [Failure], the error is propagated.
  Result<R, E> map<R>(R Function(T) fn) {
    return fold(
      onSuccess: (value) => Success(fn(value)),
      onError: Failure.new,
    );
  }

  /// Transforms the error value using [fn].
  ///
  /// If the result is [Success], the value is propagated.
  Result<T, R> mapError<R>(R Function(E) fn) {
    return fold(
      onSuccess: Success.new,
      onError: (error) => Failure(fn(error)),
    );
  }
}

/// Extension methods for destructuring [Result] values.
extension ResultDestructuring<T, E> on Result<T, E> {
  /// Returns a record with (value, error)
  /// - If it is Success, error will be null
  /// - If it is Failure, value will be null
  (T? value, E? error) toRecord() {
    return fold(
      onSuccess: (v) => (v, null),
      onError: (e) => (null, e),
    );
  }
}
