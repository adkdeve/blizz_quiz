import 'package:blizz_app/app/modules/main/support/views/support_chat_view.dart';
import 'package:get/get.dart';
import '../modules/auth/bindings/auth_binding.dart';
import '../modules/auth/views/auth_view.dart';
import '../modules/auth/views/otp_view.dart';
import '../modules/auth/views/signin_view.dart';
import '../modules/auth/views/signup_view.dart';
import '../modules/main/bindings/main_binding.dart';
import '../modules/main/chat_screen/bindings/chat_screen_binding.dart';
import '../modules/main/chat_screen/views/chat_screen_view.dart';
import '../modules/main/home/bindings/home_binding.dart';
import '../modules/main/home/views/home_view.dart';
import '../modules/main/leaderboard/bindings/leaderboard_binding.dart';
import '../modules/main/leaderboard/views/leaderboard_view.dart';
import '../modules/main/message/bindings/message_binding.dart';
import '../modules/main/message/views/message_view.dart';
import '../modules/main/news/bindings/news_binding.dart';
import '../modules/main/news/views/news_detail_view.dart';
import '../modules/main/news/views/news_view.dart';
import '../modules/main/notification/bindings/notification_binding.dart';
import '../modules/main/notification/views/notification_view.dart';
import '../modules/main/profile/bindings/profile_binding.dart';
import '../modules/main/profile/views/change_password.dart';
import '../modules/main/profile/views/contact_us.dart';
import '../modules/main/profile/views/faq_view.dart';
import '../modules/main/profile/views/privacy_policy.dart';
import '../modules/main/profile/views/profile_view.dart';
import '../modules/main/profile/views/terms_and_condition.dart';
import '../modules/main/referral/bindings/referral_binding.dart';
import '../modules/main/referral/views/referral_view.dart';
import '../modules/main/settings/bindings/settings_binding.dart';
import '../modules/main/settings/views/settings_view.dart';
import '../modules/main/subscription/bindings/subscription_binding.dart';
import '../modules/main/subscription/views/subscription_view.dart';
import '../modules/main/support/bindings/support_binding.dart';
import '../modules/main/support/views/support_view.dart';
import '../modules/main/views/main_view.dart';
import '../modules/onboarding/bindings/onboarding_binding.dart';
import '../modules/onboarding/views/onboarding_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.ONBOARDING;

  static final routes = [
    GetPage(
        name: _Paths.AUTH,
        page: () => const AuthView(),
        binding: AuthBinding(),
        children: [
          GetPage(
            name: _Paths.SIGNIN,
            page: () => SigninView(),
            binding: AuthBinding(),
          ),
          GetPage(
            name: _Paths.SIGNUP,
            page: () => SignUpView(
              onSignUpComplete: (String email) {
                Get.offAllNamed(Routes.OTP);
              },
              onLoginClick: () {
                Get.offAllNamed(Routes.SIGNIN);
              },
              onPrivacyPolicyClick: () {
                Get.offAllNamed(Routes.PRIVACY_POLICY);
              },
              onTermsClick: () {
                Get.offAllNamed(Routes.TERMS_AND_CONDITION);
              },
            ),
            binding: AuthBinding(),
          ),
          GetPage(
            name: _Paths.OTP,
            page: () => OTPView(
              email: '',
              onVerifyComplete: () {},
            ),
            binding: AuthBinding(),
          ),
        ]),
    GetPage(
      name: _Paths.MAIN,
      page: () => const MainView(),
      binding: MainBinding(),
      children: [
        GetPage(
          name: _Paths.HOME,
          page: () => HomeView(
            onStartQuiz: () {},
          ),
          binding: HomeBinding(),
        ),
        GetPage(
          name: _Paths.PROFILE,
          page: () => const ProfileView(),
          binding: ProfileBinding(),
        ),
        GetPage(
          name: _Paths.CHANGE_PASSWORD,
          page: () => ChangePasswordView(),
          binding: ProfileBinding(),
        ),
        GetPage(
          name: _Paths.CONTACT_US,
          page: () => const ContactUSView(),
          binding: ProfileBinding(),
        ),
        GetPage(
          name: _Paths.FAQ,
          page: () => FAQView(
            onBack: () {},
          ),
          binding: ProfileBinding(),
        ),
        GetPage(
          name: _Paths.PRIVACY_POLICY,
          page: () => PrivacyView(),
          binding: ProfileBinding(),
        ),
        GetPage(
          name: _Paths.TERMS_AND_CONDITION,
          page: () => TermsConditionsView(),
          binding: ProfileBinding(),
        ),
        GetPage(
          name: _Paths.SUBSCRIPTION,
          page: () => SubscriptionView(
            onClose: () {},
          ),
          binding: SubscriptionBinding(),
        ),
        GetPage(
          name: _Paths.NOTIFICATION,
          page: () => const NotificationView(),
          binding: NotificationBinding(),
        ),
        GetPage(
          name: _Paths.MESSAGE,
          page: () => const MessageView(),
          binding: MessageBinding(),
        ),
        GetPage(
          name: _Paths.SUPPORT,
          page: () => const SupportView(),
          binding: SupportBinding(),
        ),
        GetPage(
          name: _Paths.SUPPORT_CHAT,
          page: () => SupportChatScreenView(),
          binding: SupportBinding(),
        ),
        GetPage(
          name: _Paths.SETTINGS,
          page: () => const SettingsView(),
          binding: SettingsBinding(),
        ),
        GetPage(
          name: _Paths.NEWS,
          page: () => NewsView(),
          binding: NewsBinding(),
        ),
        GetPage(
          name: _Paths.NEWSDETAILS,
          page: () =>
              NewsDetailView(articleId: Get.arguments?['articleId'] ?? 0),
          binding: NewsBinding(),
        ),
        GetPage(
          name: _Paths.REFERRAL,
          page: () => const ReferralView(),
          binding: ReferralBinding(),
        ),
        GetPage(
          name: _Paths.LEADERBOARD,
          page: () => const LeaderboardView(),
          binding: LeaderboardBinding(),
        ),
        GetPage(
          name: _Paths.CHAT_SCREEN,
          page: () => const ChatScreenView(),
          binding: ChatScreenBinding(),
        ),
      ],
    ),
    GetPage(
      name: _Paths.ONBOARDING,
      page: () => OnboardingView(),
      binding: OnboardingBinding(),
    ),
  ];
}
