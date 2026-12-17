/// Immutable model representing a successfully submitted registration record.
class RegistrationEntry {
  const RegistrationEntry({
    required this.id,
    required this.fullName,
    required this.email,
    required this.passwordLength,
    required this.phone,
    required this.major,
    required this.experienceLevel,
    required this.termsAccepted,
  });

  final String id;
  final String fullName;
  final String email;
  final int passwordLength;
  final String phone;
  final String major;
  final int experienceLevel;
  final bool termsAccepted;

  /// Masks the password length for safe display inside the summary dialog.
  String get maskedPassword => '*' * passwordLength;

  String get experienceLabel => experienceLevelLabel(experienceLevel);

  static String experienceLevelLabel(int level) {
    switch (level) {
      case 1:
        return '1 - Beginner';
      case 2:
        return '2 - Novice';
      case 3:
        return '3 - Intermediate';
      case 4:
        return '4 - Advanced';
      case 5:
        return '5 - Expert';
      default:
        return '$level / 5';
    }
  }
}