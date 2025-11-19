class AppConstants {
  static const String appName = 'Khabar';
  static const String tagline = 'India\'s own messaging + utility app';

  // Storage Keys
  static const String userKey = 'khabar_user';
  static const String isLoggedInKey = 'isLoggedIn';
  static const String settingsKey = 'khabar_settings';

  // Chat Sections
  static const List<String> chatSections = [
    'All',
    'Personal',
    'Family',
    'Business',
    'Groups'
  ];

  // Deep Link URLs
  static const Map<String, List<String>> deepLinks = {
    'cab': [
      'ola://book?source=Khabar',
      'rapido://book?source=Khabar',
      'uber://book?source=Khabar'
    ],
    'food': [
      'zomato://order?source=Khabar',
      'swiggy://order?source=Khabar',
      'ubereats://order?source=Khabar'
    ],
    'payment': ['upi://pay?pa=demo@upi&pn=Khabar&am=1.00&tn=Test'],
  };
}
