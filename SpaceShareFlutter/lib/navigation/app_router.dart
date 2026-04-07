import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../store/app_state.dart';
import '../screens/auth/splash_screen.dart';
import '../screens/auth/welcome_screen.dart';
import '../screens/auth/permission_intro_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/otp_verification_screen.dart';
import '../screens/auth/basic_profile_setup_screen.dart';
import '../screens/auth/preference_onboarding_screen.dart';
import '../screens/auth/home_location_setup_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/promotions/promotions_screen.dart';
import '../screens/events/events_screen.dart';
import '../screens/booking/walk_in_hub_screen.dart';
import '../screens/search/search_input_screen.dart';
import '../screens/search/map_search_screen.dart';
import '../screens/search/map_screen.dart';
import '../screens/search/map_filter_sheet.dart';
import '../screens/search/map_result_bottom_sheet.dart';
import '../screens/search/list_search_screen.dart';
import '../screens/search/list_filter_screen.dart';
import '../screens/search/ai_suggestions_screen.dart';
import '../screens/search/search_empty_screen.dart';
import '../screens/search/seat_detail_screen.dart';
import '../screens/search/location_detail_screen.dart';
import '../screens/search/seat_cluster_detail_screen.dart';
import '../screens/booking/booking_review_screen.dart';
import '../screens/booking/payment_method_screen.dart';
import '../screens/booking/booking_success_screen.dart';
import '../screens/booking/seat_guide_screen.dart';
import '../screens/booking/walk_in_qr_screen.dart';
import '../screens/navigation/navigation_preview_screen.dart';
import '../screens/navigation/arrival_guide_screen.dart';
import '../screens/navigation/arrival_checkin_screen.dart';
import '../screens/session/sessions_hub_screen.dart';
import '../screens/session/active_session_screen.dart';
import '../screens/session/upcoming_session_screen.dart';
import '../screens/session/extend_session_screen.dart';
import '../screens/session/seat_switch_reason_screen.dart';
import '../screens/session/seat_switch_options_screen.dart';
import '../screens/session/seat_switch_confirmation_screen.dart';
import '../screens/session/session_checkout_screen.dart';
import '../screens/session/post_session_rating_screen.dart';
import '../screens/session/detailed_review_screen.dart';
import '../screens/session/favorite_save_prompt_screen.dart';
import '../screens/session/session_summary_screen.dart';
import '../screens/notification/notifications_inbox_screen.dart';
import '../screens/notification/notification_detail_screen.dart';
import '../screens/notification/notification_settings_screen.dart';
import '../screens/profile/profile_dashboard_screen.dart';
import '../screens/profile/places_you_sat_screen.dart';
import '../screens/profile/favorites_screen.dart';
import '../screens/profile/my_preferences_screen.dart';
import '../screens/profile/habit_streak_screen.dart';
import '../screens/profile/my_reviews_screen.dart';
import '../screens/profile/wallet_entry_screen.dart';
import '../screens/profile/account_info_screen.dart';
import '../screens/profile/saved_locations_screen.dart';
import '../screens/profile/privacy_ai_screen.dart';
import '../screens/profile/app_settings_screen.dart';
import '../screens/wallet/wallet_main_screen.dart';
import '../screens/wallet/wallet_topup_screen.dart';
import '../screens/wallet/wallet_history_screen.dart';
import '../screens/wallet/wallet_transaction_detail_screen.dart';
import '../screens/system/payment_failure_screen.dart';
import '../screens/system/help_center_screen.dart';
import '../screens/system/contact_support_screen.dart';
import '../screens/system/report_issue_screen.dart';
import '../screens/system/permission_denied_screen.dart';
import '../screens/system/force_update_screen.dart';
import '../widgets/main_scaffold.dart';

class AppRouter {
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();

  static final router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/splash',
    routes: [
      // ── Auth routes ──────────────────────────────────────────────────────────
      GoRoute(path: '/splash', builder: (_, __) => const SplashScreen()),
      GoRoute(path: '/welcome', builder: (_, __) => const WelcomeScreen()),
      GoRoute(path: '/permission-intro', builder: (_, __) => const PermissionIntroScreen()),
      GoRoute(path: '/login', builder: (_, s) => LoginScreen(isLogin: s.uri.queryParameters['mode'] == 'login')),
      GoRoute(path: '/otp', builder: (_, s) => OtpVerificationScreen(phone: s.uri.queryParameters['phone'] ?? '', isLogin: s.uri.queryParameters['mode'] == 'login')),
      GoRoute(path: '/basic-profile', builder: (_, __) => const BasicProfileSetupScreen()),
      GoRoute(path: '/preference-onboarding', builder: (_, __) => const PreferenceOnboardingScreen()),
      GoRoute(path: '/home-location-setup', builder: (_, __) => const HomeLocationSetupScreen()),

      // ── Main shell (bottom tabs) ─────────────────────────────────────────────
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => MainScaffold(child: child),
        routes: [
          GoRoute(path: '/home', builder: (_, __) => const HomeScreen()),
          GoRoute(path: '/promotions', builder: (_, __) => const PromotionsScreen()),
          GoRoute(path: '/walk-in', builder: (_, __) => const WalkInHubScreen()),
          GoRoute(path: '/events', builder: (_, __) => const EventsScreen()),
          GoRoute(path: '/profile', builder: (_, __) => const ProfileDashboardScreen()),
        ],
      ),

      // ── Standalone hub routes (accessible without bottom nav) ────────────────
      GoRoute(path: '/search', builder: (_, __) => const SearchInputScreen()),
      GoRoute(path: '/sessions', builder: (_, __) => const SessionsHubScreen()),
      GoRoute(path: '/notifications', builder: (_, __) => const NotificationsInboxScreen()),

      // ── Search routes ────────────────────────────────────────────────────────
      GoRoute(path: '/map-search', builder: (_, __) => const MapSearchScreen()),
      GoRoute(path: '/map-screen', builder: (_, __) => const MapScreen()),
      GoRoute(path: '/map-filter', builder: (_, __) => const MapFilterSheet()),
      GoRoute(path: '/map-result', builder: (c, s) => MapResultBottomSheet(clusterId: s.uri.queryParameters['clusterId'] ?? '')),
      GoRoute(path: '/list-search', builder: (_, __) => const ListSearchScreen()),
      GoRoute(path: '/list-filter', builder: (_, __) => const ListFilterScreen()),
      GoRoute(path: '/ai-suggestions', builder: (_, __) => const AiSuggestionsScreen()),
      GoRoute(path: '/search-empty', builder: (_, __) => const SearchEmptyScreen()),
      GoRoute(path: '/seat-detail', builder: (c, s) => SeatDetailScreen(clusterId: s.uri.queryParameters['clusterId'] ?? '')),
      GoRoute(path: '/location-detail', builder: (c, s) => LocationDetailScreen(locationId: s.uri.queryParameters['locationId'] ?? '')),
      GoRoute(path: '/cluster-detail', builder: (c, s) => SeatClusterDetailScreen(clusterId: s.uri.queryParameters['clusterId'] ?? '')),

      // ── Booking routes ───────────────────────────────────────────────────────
      GoRoute(path: '/booking-review', builder: (_, __) => const BookingReviewScreen()),
      GoRoute(path: '/payment-method', builder: (_, __) => const PaymentMethodScreen()),
      GoRoute(path: '/booking-success', builder: (_, __) => const BookingSuccessScreen()),
      GoRoute(path: '/seat-guide', builder: (c, s) => SeatGuideScreen(
        locationId: s.uri.queryParameters['locationId'] ?? 'loc1',
        clusterId:  s.uri.queryParameters['clusterId']  ?? 'cl1',
      )),
      GoRoute(path: '/walk-in-qr', builder: (c, s) => WalkInQrScreen(clusterId: s.uri.queryParameters['clusterId'] ?? '')),

      // ── Navigation routes ────────────────────────────────────────────────────
      GoRoute(path: '/nav-preview', builder: (c, s) => NavigationPreviewScreen(locationId: s.uri.queryParameters['locationId'] ?? '')),
      GoRoute(path: '/arrival-guide', builder: (_, __) => const ArrivalGuideScreen()),
      GoRoute(path: '/arrival-checkin', builder: (_, __) => const ArrivalCheckinScreen()),

      // ── Session routes ───────────────────────────────────────────────────────
      GoRoute(path: '/active-session', builder: (_, __) => const ActiveSessionScreen()),
      GoRoute(path: '/upcoming-session', builder: (c, s) => UpcomingSessionScreen(bookingId: s.uri.queryParameters['bookingId'] ?? '')),
      GoRoute(path: '/extend-session', builder: (_, __) => const ExtendSessionScreen()),
      GoRoute(path: '/seat-switch-reason', builder: (_, __) => const SeatSwitchReasonScreen()),
      GoRoute(path: '/seat-switch-options', builder: (_, __) => const SeatSwitchOptionsScreen()),
      GoRoute(path: '/seat-switch-confirmation', builder: (c, s) => SeatSwitchConfirmationScreen(clusterId: s.uri.queryParameters['clusterId'] ?? '')),
      GoRoute(path: '/session-checkout', builder: (_, __) => const SessionCheckoutScreen()),
      GoRoute(path: '/post-session-rating', builder: (_, __) => const PostSessionRatingScreen()),
      GoRoute(path: '/detailed-review', builder: (_, __) => const DetailedReviewScreen()),
      GoRoute(path: '/favorite-save-prompt', builder: (_, __) => const FavoriteSavePromptScreen()),
      GoRoute(path: '/session-summary', builder: (_, __) => const SessionSummaryScreen()),

      // ── Notification routes ──────────────────────────────────────────────────
      GoRoute(path: '/notification-detail', builder: (c, s) => NotificationDetailScreen(notif: s.extra as NotificationModel?)),
      GoRoute(path: '/notification-settings', builder: (_, __) => const NotificationSettingsScreen()),

      // ── Profile routes ───────────────────────────────────────────────────────
      GoRoute(path: '/places-you-sat', builder: (_, __) => const PlacesYouSatScreen()),
      GoRoute(path: '/favorites', builder: (_, __) => const FavoritesScreen()),
      GoRoute(path: '/my-preferences', builder: (_, __) => const MyPreferencesScreen()),
      GoRoute(path: '/habit-streak', builder: (_, __) => const HabitStreakScreen()),
      GoRoute(path: '/my-reviews', builder: (_, __) => const MyReviewsScreen()),
      GoRoute(path: '/wallet-entry', builder: (_, __) => const WalletEntryScreen()),
      GoRoute(path: '/account-info', builder: (_, __) => const AccountInfoScreen()),
      GoRoute(path: '/saved-locations', builder: (_, __) => const SavedLocationsScreen()),
      GoRoute(path: '/privacy-ai', builder: (_, __) => const PrivacyAIScreen()),
      GoRoute(path: '/app-settings', builder: (_, __) => const AppSettingsScreen()),

      // ── Wallet routes ────────────────────────────────────────────────────────
      GoRoute(path: '/wallet', builder: (_, __) => const WalletMainScreen()),
      GoRoute(path: '/wallet-topup', builder: (_, __) => const WalletTopupScreen()),
      GoRoute(path: '/wallet-history', builder: (_, __) => const WalletHistoryScreen()),
      GoRoute(path: '/wallet-tx-detail', builder: (c, s) => WalletTransactionDetailScreen(entry: s.extra as WalletLedgerModel?)),

      // ── System routes ────────────────────────────────────────────────────────
      GoRoute(path: '/payment-failure', builder: (_, __) => const PaymentFailureScreen()),
      GoRoute(path: '/help-center', builder: (_, __) => const HelpCenterScreen()),
      GoRoute(path: '/contact-support', builder: (_, __) => const ContactSupportScreen()),
      GoRoute(path: '/report-issue', builder: (_, __) => const ReportIssueScreen()),
      GoRoute(path: '/permission-denied', builder: (_, __) => const PermissionDeniedScreen()),
      GoRoute(path: '/force-update', builder: (_, __) => const ForceUpdateScreen()),
    ],

    redirect: (BuildContext context, GoRouterState state) {
      final auth = Provider.of<AppState>(context, listen: false);
      final isAuth = auth.isAuthenticated;
      final loc = state.matchedLocation;
      final publicRoutes = {'/splash', '/welcome', '/permission-intro', '/login', '/otp',
        '/basic-profile', '/preference-onboarding', '/home-location-setup'};
      if (!isAuth && !publicRoutes.contains(loc)) return '/splash';
      return null;
    },
  );
}
