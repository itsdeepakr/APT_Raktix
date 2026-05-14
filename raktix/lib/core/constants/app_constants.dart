/// Firestore collection and document path constants
class FirestorePaths {
  FirestorePaths._();

  // Collections
  static const String users = 'users';
  static const String providers = 'providers';
  static const String services = 'services';
  static const String staff = 'staff';
  static const String bookings = 'bookings';
  static const String payments = 'payments';
  static const String subscriptions = 'subscriptions';
  static const String reviews = 'reviews';
  static const String categories = 'categories';
  static const String promotions = 'promotions';
  static const String notifications = 'notifications';

  // Sub-collections
  static String providerServices(String providerId) =>
      '$providers/$providerId/$services';
  static String providerStaff(String providerId) =>
      '$providers/$providerId/$staff';
  static String providerReviews(String providerId) =>
      '$providers/$providerId/$reviews';
  static String userBookings(String userId) => '$users/$userId/$bookings';
  static String userNotifications(String userId) =>
      '$users/$userId/$notifications';
}

/// App-wide constants
class AppConstants {
  AppConstants._();

  static const String appName = 'Raktix';
  static const String appTagline = 'Book. Experience. Repeat.';
  static const String appVersion = '1.0.0';

  // Razorpay (Test Mode — replace with live keys for production)
  static const String razorpayKeyId = 'rzp_test_PLACEHOLDER';
  static const String razorpayKeySecret = 'PLACEHOLDER_SECRET';

  // Pagination
  static const int defaultPageSize = 20;
  static const int searchResultLimit = 50;

  // Booking
  static const int slotDurationMinutes = 30;
  static const int maxAdvanceBookingDays = 30;
  static const int reminderBeforeHours = 1;
  static const int reminderBeforeDay = 24;

  // Subscription Plans (INR)
  static const int freeTierBookingLimit = 50;
  static const int proPlanPrice = 999;
  static const int businessPlanPrice = 2499;
  static const int enterprisePlanPrice = 4999;

  // Commission
  static const double bookingCommissionPercent = 3.0;
  static const double featuredListingPrice = 499;

  // GST
  static const double gstRate = 18.0;

  // Categories
  static const List<Map<String, dynamic>> serviceCategories = [
    {'id': 'doctor', 'name': 'Doctor', 'icon': '🩺', 'color': 0xFF3B82F6},
    {'id': 'salon', 'name': 'Salon & Spa', 'icon': '💇', 'color': 0xFFEC4899},
    {'id': 'tattoo', 'name': 'Tattoo', 'icon': '🎨', 'color': 0xFF8B5CF6},
    {'id': 'lab', 'name': 'Lab & Diagnostics', 'icon': '🔬', 'color': 0xFF06B6D4},
    {'id': 'home', 'name': 'Home Services', 'icon': '🏠', 'color': 0xFF10B981},
    {'id': 'dental', 'name': 'Dental', 'icon': '🦷', 'color': 0xFF14B8A6},
    {'id': 'physio', 'name': 'Physiotherapy', 'icon': '💪', 'color': 0xFFF97316},
    {'id': 'vet', 'name': 'Veterinary', 'icon': '🐾', 'color': 0xFF84CC16},
  ];
}
