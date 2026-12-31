class ErrorMessages {
  ErrorMessages._();

  static const String unexpected = 'حدث خطأ ما. يرجى المحاولة مرة أخرى.';
  static const String network = 'يرجى التحقق من اتصالك بالإنترنت.';
  static const String server = 'خطأ في الخادم. يرجى المحاولة لاحقاً.';

  static const String invalidEmail = 'يرجى إدخال بريد إلكتروني صحيح.';
  static const String invalidCredentials =
      'البريد الإلكتروني أو كلمة المرور غير صحيحة.';
  static const String emailAlreadyInUse = 'هذا البريد الإلكتروني مسجل بالفعل.';
  static const String weakPassword = 'كلمة المرور ضعيفة جداً.';
  static const String userDisabled = 'تم تعطيل هذا الحساب.';
  static const String userNotFound = 'لم يتم العثور على حساب المستخدم.';
  static const String tooManyRequests =
      'محاولات كثيرة جداً. يرجى المحاولة لاحقاً.';
  static const String operationNotAllowed =
      'طريقة تسجيل الدخول هذه غير مفعّلة.';
  static const String requiresRecentLogin =
      'يرجى تسجيل الدخول مرة أخرى للمتابعة.';
  static const String emailNotVerified = 'يرجى تأكيد بريدك الإلكتروني.';

  static const String permissionDenied = 'ليس لديك صلاحية لتنفيذ هذا الإجراء.';
  static const String documentNotFound = 'لم يتم العثور على البيانات المطلوبة.';
  static const String databaseUnavailable = 'قاعدة البيانات غير متاحة حالياً.';
  static const String dataAlreadyExists = 'هذه البيانات موجودة بالفعل.';
  static const String invalidData = 'البيانات المدخلة غير صالحة.';
}
