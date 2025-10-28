// typedef Result<F, S> = Either<F, S>;

// Result<F, S> failure<F, S>(F error) => Left(error);
// Result<F, S> success<F, S>(S value) => Right(value);

// class Result<F, S> {
//   final Either<F, S> _either;
//   const Result._(this._either);

//   factory Result.failure(F error) => Result._(Left(error));
//   factory Result.success(S value) => Result._(Right(value));

//   T fold<T>(T Function(F f) onError, T Function(S s) onSuccess) =>
//       _either.fold(onError, onSuccess);

//   bool get isSuccess => _either.isRight();
//   bool get isFailure => _either.isLeft();
// }

abstract class Result<T> {
  const Result._();

  C fold<C>(C Function(String message) onFailure, C Function(T data) onSuccess);

  bool get isFailure;
  bool get isSuccess;

  T? toNullable();
}

class Failure<T> extends Result<T> {
  final String message;
  const Failure(this.message) : super._();

  @override
  bool get isFailure => true;

  @override
  bool get isSuccess => false;

  @override
  C fold<C>(
    C Function(String message) onFailure,
    C Function(T data) onSuccess,
  ) =>
      onFailure(message);

  @override
  T? toNullable() => null;
}

class Success<T> extends Result<T> {
  final T data;
  const Success(this.data) : super._();

  @override
  bool get isFailure => false;

  @override
  bool get isSuccess => true;

  @override
  C fold<C>(
    C Function(String message) onFailure,
    C Function(T data) onSuccess,
  ) =>
      onSuccess(data);

  @override
  T? toNullable() => data;
}
