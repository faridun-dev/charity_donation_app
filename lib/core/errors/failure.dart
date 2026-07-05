enum FailureReason { network, timeout, unauthorized, notFound, validation, server, unknown }

class Failure {
  final String message;
  final FailureReason reason;

  Failure(this.message, {this.reason = FailureReason.unknown});
}
