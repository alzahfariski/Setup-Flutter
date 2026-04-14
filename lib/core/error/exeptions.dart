class RequiresPasswordChangeException implements Exception {
  final String token;
  const RequiresPasswordChangeException(this.token);
}
