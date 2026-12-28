class ErrorMessages {
  ErrorMessages._();

  // General
  static const String unexpected = 'Something went wrong. Please try again.';
  static const String network = 'Please check your internet connection.';
  static const String server = 'Server error. Please try again later.';

  // Authentication
  static const String invalidEmail = 'Please enter a valid email address.';
  static const String invalidCredentials = 'Email or password is incorrect.';
  static const String emailAlreadyInUse = 'This email is already registered.';
  static const String weakPassword = 'Password is too weak.';
  static const String userDisabled = 'This account has been disabled.';
  static const String userNotFound = 'User account was not found.';
  static const String tooManyRequests = 'Too many attempts. Please try again later.';
  static const String operationNotAllowed = 'This sign-in method is not enabled.';
  static const String requiresRecentLogin = 'Please sign in again to continue.';
  static const String emailNotVerified = 'Please verify your email address.';

  // Firestore
  static const String permissionDenied = 'You do not have permission to perform this action.';
  static const String documentNotFound = 'Requested data was not found.';
  static const String databaseUnavailable = 'Database is currently unavailable.';
  static const String dataAlreadyExists = 'This data already exists.';
  static const String invalidData = 'The provided data is invalid.';
}
