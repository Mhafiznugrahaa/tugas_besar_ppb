class AppUser {
  final String id;
  final String name;
  final String email;
  final String? photoUrl;
  final bool isGuest;
  final bool isGoogleUser;

  const AppUser({
    required this.id,
    required this.name,
    required this.email,
    this.photoUrl,
    this.isGuest = false,
    this.isGoogleUser = false,
  });

  factory AppUser.guest() => const AppUser(
        id: 'guest',
        name: 'Guest User',
        email: 'guest@itenglish.app',
        isGuest: true,
      );
}
