abstract class AuthenticationRepo {
  Future<String> signIn(username, password);
}