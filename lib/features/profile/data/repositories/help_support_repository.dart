class HelpSupportRepository {

  Future<List<Map<String, String>>> fetchFAQs() async {

    await Future.delayed(const Duration(milliseconds: 300));

    return [
      {
        "q": "How do I book a service?",
        "a":
        "Browse or search for a service, select the one you need, choose a date and time slot, enter your address, and confirm your booking. You'll receive a confirmation notification instantly."
      },
      {
        "q": "Can I cancel or reschedule a booking?",
        "a":
        "Yes. Go to My Bookings, tap the booking you'd like to change, and choose Cancel or Reschedule. Cancellations made at least 2 hours before the slot are free of charge."
      },
      {
        "q": "How are service providers verified?",
        "a":
        "All vendors go through ID verification, background checks, and skill assessments before being listed on BookingYard. Verified vendors display a shield badge on their profile."
      },
      {
        "q": "What payment methods are accepted?",
        "a":
        "We accept UPI, debit/credit cards, net banking, and cash on delivery for select services. All online payments are secured with bank-grade encryption."
      },
      {
        "q": "What if I'm not satisfied with the service?",
        "a":
        "We offer a satisfaction guarantee. If you're unhappy with the quality, contact us within 24 hours and we'll arrange a free re-service or issue a full refund."
      },
      {
        "q": "How do I become a service provider?",
        "a":
        "Tap the 'Partner with us' section on the home page or contact our support team. We'll guide you through the onboarding and verification process."
      },
    ];
  }

  Future<void> sendMessage({
    required String name,
    required String email,
    required String message,
  }) async {

    await Future.delayed(const Duration(milliseconds: 400));

  }
}