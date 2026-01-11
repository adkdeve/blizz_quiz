import 'package:get/get.dart';
import '../../../../data/models/subscription_plan.dart';

class SubscriptionController extends GetxController {
  var selectedPlan = 'monthly'.obs;

  final List<SubscriptionPlan> plans = [
    SubscriptionPlan(
      id: 'monthly',
      name: 'Premium Monthly',
      price: '\$9.99',
      period: '/month',
      savings: null,
      features: [
        'Unlimited quiz attempts',
        '2x points multiplier',
        'Priority leaderboard placement',
        'Exclusive tournaments',
        'No ads',
        'Advanced statistics',
      ],
    ),
    SubscriptionPlan(
      id: 'yearly',
      name: 'Premium Yearly',
      price: '\$79.99',
      period: '/year',
      savings: 'Save 33%',
      features: [
        'Everything in Monthly',
        '3x points multiplier',
        'Early access to new features',
        'Bonus referral rewards',
        'Yearly exclusive prizes',
        'VIP support',
      ],
    ),
  ];

  final freePlanFeatures = [
    {'text': 'Daily quiz access', 'included': true},
    {'text': 'Basic leaderboard', 'included': true},
    {'text': 'Standard rewards', 'included': true},
    {'text': 'Points multiplier', 'included': false},
    {'text': 'Exclusive tournaments', 'included': false},
    {'text': 'Priority support', 'included': false},
  ];

  void selectPlan(String id) {
    selectedPlan.value = id;
  }
}
