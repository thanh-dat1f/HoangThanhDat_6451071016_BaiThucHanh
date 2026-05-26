import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:th_movie_ticket_app/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;

  AuthRepositoryImpl({
    FirebaseAuth? firebaseAuth,
    GoogleSignIn? googleSignIn,
  })  : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
        _googleSignIn = googleSignIn ?? GoogleSignIn.instance;

  @override
  Future<User?> signUpWithEmailPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final user = credential.user;
      if (user != null) {
        await user.updateDisplayName(name.trim());
        await user.reload();
        return _firebaseAuth.currentUser;
      }
      return user;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw Exception('Đã xảy ra lỗi không xác định trong quá trình đăng ký.');
    }
  }

  @override
  Future<User?> signInWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return credential.user;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw Exception('Đã xảy ra lỗi không xác định trong quá trình đăng nhập.');
    }
  }

  @override
  Future<User?> signInWithGoogle() async {
    try {
      final googleUser = await _googleSignIn.authenticate();
      final googleAuth = googleUser.authentication;

      final OAuthCredential credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential =
          await _firebaseAuth.signInWithCredential(credential);
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<void> sendPasswordResetEmail({required String email}) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw Exception('Không thể gửi email khôi phục mật khẩu.');
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await Future.wait([
        _firebaseAuth.signOut(),
        _googleSignIn.signOut(),
      ]);
    } catch (e) {
      throw Exception('Lỗi đăng xuất: ${e.toString()}');
    }
  }

  @override
  Stream<User?> get userStream => _firebaseAuth.authStateChanges();

  @override
  User? get currentUser => _firebaseAuth.currentUser;

  Exception _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return Exception('Địa chỉ email không hợp lệ.');
      case 'user-disabled':
        return Exception('Tài khoản này đã bị vô hiệu hóa.');
      case 'user-not-found':
        return Exception('Không tìm thấy tài khoản với email này.');
      case 'wrong-password':
        return Exception('Mật khẩu không chính xác.');
      case 'email-already-in-use':
        return Exception('Địa chỉ email đã được sử dụng bởi một tài khoản khác.');
      case 'weak-password':
        return Exception('Mật khẩu quá yếu. Vui lòng nhập tối thiểu 6 ký tự.');
      case 'operation-not-allowed':
        return Exception('Phương thức đăng nhập này chưa được kích hoạt trên Firebase.');
      case 'network-request-failed':
        return Exception('Lỗi kết nối mạng. Vui lòng kiểm tra lại kết nối.');
      case 'invalid-credential':
        return Exception('Thông tin đăng nhập không hợp lệ hoặc đã hết hạn.');
      default:
        return Exception(e.message ?? 'Đã xảy ra lỗi xác thực.');
    }
  }
}
