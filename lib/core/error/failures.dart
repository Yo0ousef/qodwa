abstract class Failure {
  final String message;
  const Failure(this.message);

  @override
  String toString() => message;
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = 'حدث خطأ في الاتصال بالخادم']);
}

class CacheFailure extends Failure {
  const CacheFailure([super.message = 'حدث خطأ في تحميل البيانات المخزنة']);
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'تأكد من إتصال الإنترنت']);
}
