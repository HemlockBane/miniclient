import 'dart:async';

/// This class will be used by class users in their methods
sealed class Result<V, E> {
  const Result._();

  /// Returns an instance that encapsulates a value as a success.
  factory Result.success(V value) = Success._;

  /// Returns an instance that encapsulates a throwable as a failure.
  factory Result.failure(E error) = Failure._;

  T when<T>({
    required T Function(V value) onSuccess,
    required T Function(E error) onFailure,
  });

  /// This function applies a transformation to the success value of the Result,
  /// and returns a new Result that contains the transformed value. If the Result
  /// represents an error, the transformation is not applied and
  /// the error is propagated to the new Result.
  Result<T, E> map<T>(T Function(V value) transformer) {
    return when(
      onSuccess: (V value) {
        var transformedValue = transformer(value);
        return Result.success(transformedValue);
      },
      onFailure: Result.failure,
    );
  }

  /// Similar to map, but the transformation function returns a Result
  /// rather than a raw value. This is useful when the transformation itself can fail.
  Result<T, E> flatMap<T>(Result<T, E> Function(V value) transformer) {
    return when(
      onSuccess: (V value) {
        var transformedResult = transformer(value);
        return transformedResult;
      },
      onFailure: Result.failure,
    );
  }

  /// An asynchronous version of flatMap.
  /// The transformation function is asynchronous (returns a Future<Result>) and
  /// so is asyncFlatMap itself.
  Future<Result<T, E>> asyncFlatMap<T>(
    Future<Result<T, E>> Function(V value) transformer,
  ) {
    return when(
      onSuccess: transformer,
      onFailure: (E error) {
        return Future.value(Result.failure(error));
      },
    );
  }

  /// Similar to map, but doesn't return a new Result. Instead, it simply applies
  /// a function for its side effects and returns nothing. If the Result is an error,
  /// the function is not applied.
  FutureOr<void> forEach<T>(FutureOr<T> Function(V) computation) {
    return when(
      onSuccess: computation,
      onFailure: (_) {},
    );
  }

  /// Returns the success value if the Result represents a success, and defaultValue's
  /// result if it represents an error.
  V getOrElse(V Function() defaultValue) {
    return when(
      onSuccess: (value) => value,
      onFailure: (_) => defaultValue(),
    );
  }

  /// Returns the success value if the Result represents a success, and null
  /// if it represents an error.
  V? getOrNull() {
    return when(
      onSuccess: (value) => value,
      onFailure: (_) => null,
    );
  }

  /// Constructs a Result from a Future. If the Future completes successfully,
  /// the Result is a success with the value of the Future. If the Future fails,
  /// the Result is an error with the error of the Future.
  static Future<Result<T, Exception>> fromAsync<T>(
    Future<T> Function() func,
  ) async {
    try {
      final result = await func();
      return Result.success(result);
    } on Exception catch (e) {
      return Result.failure(e);
      // ignore: avoid_catching_errors
    } on Error catch (e) {
      return Result.failure(
        Exception('${e.runtimeType}: ${e.stackTrace}'),
      );
    }
  }

  ///  Constructs a Result by running a function. If the function returns normally,
  /// the Result is a success with the return value of the function. If the function
  /// throws an exception, the Result is an error with the thrown exception.
  static Result<T, Exception> fromAction<T>(T Function() func) {
    try {
      final result = func();
      return Result.success(result);
    } on Exception catch (e) {
      return Result.failure(e);
      // ignore: avoid_catching_errors
    } on Error catch (e) {
      return Result.failure(
        Exception('${e.runtimeType}: ${e.stackTrace}'),
      );
    }
  }

  /// Constructs a Result from a value that may be null. If the value is non-null,
  /// the Result is a success with that value. If the value is null, the Result
  /// is an error.
  static Result<T, Exception> fromNullable<T>(
    T? value,
    Exception Function() onError,
  ) {
    if (value != null) {
      return Result.success(value);
    } else {
      return Result.failure(onError());
    }
  }

  /// Constructs a Result by testing a condition. If the condition is true,
  /// the Result is a success with a certain value. If the condition is false,
  /// the Result is an error with a certain error.
  static Result<T, Exception> fromPredicate<T>(
    bool condition,
    T Function() onSuccess,
    Exception Function() onError,
  ) {
    return condition
        ? Result.success(onSuccess())
        : Result.failure(
            onError(),
          );
  }
}

/// A container for Failure values
class Failure<V, E> extends Result<V, E> {
  const Failure._(this._error) : super._();

  final E _error;

  E get value => _error;

  @override
  bool operator ==(Object other) => other is Failure && other._error == _error;

  @override
  int get hashCode => _error.hashCode;

  @override
  T when<T>({
    required T Function(V value) onSuccess,
    required T Function(E error) onFailure,
  }) {
    return onFailure(_error);
  }
}

/// A container for Success values
class Success<V, E> extends Result<V, E> {
  const Success._(this._value) : super._();

  final V _value;

  V get value => _value;

  @override
  bool operator ==(Object other) => other is Success && other._value == _value;

  @override
  int get hashCode => _value.hashCode;

  @override
  T when<T>({
    required T Function(V value) onSuccess,
    required T Function(E error) onFailure,
  }) {
    return onSuccess(_value);
  }
}

Result<V, E> toFailure<V, E>(E error) => Failure._(error); // helper function

Result<V, E> toSuccess<V, E>(V value) => Success._(value); // helper function
