import 'profile_stat.dart';

class UserProfile {
  const UserProfile({
    required this.fullName,
    required this.initials,
    required this.email,
    required this.stats,
  });

  final String fullName;
  final String initials;
  final String email;
  final List<ProfileStat> stats;
}
