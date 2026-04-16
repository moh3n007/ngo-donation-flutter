/// Domain-style failure surfaced to the presentation layer after API errors are mapped.
///
/// Raw HTTP or Dio details must not leave the data layer.
sealed class Failure implements Exception {
  const Failure({this.message});

  final String? message;
}

final class NetworkFailure extends Failure {
  const NetworkFailure({super.message});
}

final class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({super.message});
}

final class ServerFailure extends Failure {
  const ServerFailure({super.message, this.statusCode});

  final int? statusCode;
}

final class ClientFailure extends Failure {
  const ClientFailure({super.message, this.statusCode});

  final int? statusCode;
}

final class UnknownFailure extends Failure {
  const UnknownFailure({super.message});
}
