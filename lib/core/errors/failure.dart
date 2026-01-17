abstract class Failure {
  final String message;
  const Failure(this.message);
}

class CameraFailure extends Failure {
  const CameraFailure(super.message);
}
