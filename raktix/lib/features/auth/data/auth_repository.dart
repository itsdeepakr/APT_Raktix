import 'package:flutter_riverpod/flutter_riverpod.dart';

/// User roles in the system
enum UserRole { customer, provider, admin }

/// User model for Firestore
class UserModel {
  final String uid;
  final String name;
  final String phone;
  final String email;
  final String? photoUrl;
  final UserRole role;
  final DateTime createdAt;
  final DateTime lastActive;
  final List<String> favorites;
  final int loyaltyPoints;
  final String? city;

  const UserModel({
    required this.uid,
    required this.name,
    required this.phone,
    this.email = '',
    this.photoUrl,
    this.role = UserRole.customer,
    required this.createdAt,
    required this.lastActive,
    this.favorites = const [],
    this.loyaltyPoints = 0,
    this.city,
  });

  factory UserModel.fromMap(Map<String, dynamic> map, String uid) {
    return UserModel(
      uid: uid,
      name: map['name'] ?? '',
      phone: map['phone'] ?? '',
      email: map['email'] ?? '',
      photoUrl: map['photoUrl'],
      role: UserRole.values.firstWhere(
        (r) => r.name == map['role'],
        orElse: () => UserRole.customer,
      ),
      createdAt: DateTime.tryParse(map['createdAt'] ?? '') ?? DateTime.now(),
      lastActive: DateTime.tryParse(map['lastActive'] ?? '') ?? DateTime.now(),
      favorites: List<String>.from(map['favorites'] ?? []),
      loyaltyPoints: map['loyaltyPoints'] ?? 0,
      city: map['city'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'phone': phone,
      'email': email,
      'photoUrl': photoUrl,
      'role': role.name,
      'createdAt': createdAt.toIso8601String(),
      'lastActive': lastActive.toIso8601String(),
      'favorites': favorites,
      'loyaltyPoints': loyaltyPoints,
      'city': city,
    };
  }

  UserModel copyWith({
    String? name,
    String? phone,
    String? email,
    String? photoUrl,
    UserRole? role,
    List<String>? favorites,
    int? loyaltyPoints,
    String? city,
  }) {
    return UserModel(
      uid: uid,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      photoUrl: photoUrl ?? this.photoUrl,
      role: role ?? this.role,
      createdAt: createdAt,
      lastActive: DateTime.now(),
      favorites: favorites ?? this.favorites,
      loyaltyPoints: loyaltyPoints ?? this.loyaltyPoints,
      city: city ?? this.city,
    );
  }
}

/// Auth state
enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

class AuthState {
  final AuthStatus status;
  final UserModel? user;
  final String? error;
  final String? verificationId;

  const AuthState({
    this.status = AuthStatus.initial,
    this.user,
    this.error,
    this.verificationId,
  });

  AuthState copyWith({
    AuthStatus? status,
    UserModel? user,
    String? error,
    String? verificationId,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      error: error ?? this.error,
      verificationId: verificationId ?? this.verificationId,
    );
  }
}

/// Auth provider (mock for now — Firebase integration later)
final authStateProvider =
    StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState());

  /// Send OTP to phone number
  Future<void> sendOtp(String phoneNumber) async {
    state = state.copyWith(status: AuthStatus.loading);

    // Simulate OTP send — replace with Firebase Auth
    await Future.delayed(const Duration(seconds: 2));

    state = state.copyWith(
      status: AuthStatus.unauthenticated,
      verificationId: 'mock_verification_id',
    );
  }

  /// Verify OTP
  Future<bool> verifyOtp(String otp) async {
    state = state.copyWith(status: AuthStatus.loading);

    // Simulate verification — replace with Firebase Auth
    await Future.delayed(const Duration(seconds: 1));

    if (otp == '123456' || otp.length == 6) {
      final user = UserModel(
        uid: 'user_${DateTime.now().millisecondsSinceEpoch}',
        name: '',
        phone: '+91 9876543210',
        createdAt: DateTime.now(),
        lastActive: DateTime.now(),
      );

      state = state.copyWith(
        status: AuthStatus.authenticated,
        user: user,
      );
      return true;
    }

    state = state.copyWith(
      status: AuthStatus.error,
      error: 'Invalid OTP',
    );
    return false;
  }

  /// Sign out
  void signOut() {
    state = const AuthState(status: AuthStatus.unauthenticated);
  }

  /// Update user profile
  void updateUser(UserModel user) {
    state = state.copyWith(user: user);
  }
}
