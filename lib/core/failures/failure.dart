/// Base failure type for domain layer.
abstract class Failure {
  const Failure(this.message);

  final String message;
}
