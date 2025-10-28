abstract class Failure {
  final String message;
  Failure(this.message);
}

class UnknownFailure extends Failure {
  UnknownFailure([super.message = 'Something went wrong']);
}

class NetworkFailure extends Failure {
  NetworkFailure([super.message = 'Network connection interrupted']);
}

class ParsingFailure extends Failure {
  ParsingFailure([super.message = 'Error parsing data']);
}
