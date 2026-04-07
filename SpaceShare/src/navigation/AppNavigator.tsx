import React from 'react';
import { createNativeStackNavigator } from '@react-navigation/native-stack';
import { createBottomTabNavigator } from '@react-navigation/bottom-tabs';
import { Ionicons } from '@expo/vector-icons';
import { Colors } from '../constants/theme';

// Auth screens
import SplashScreen from '../screens/auth/SplashScreen';
import WelcomeScreen from '../screens/auth/WelcomeScreen';
import PermissionIntroScreen from '../screens/auth/PermissionIntroScreen';
import LoginScreen from '../screens/auth/LoginScreen';
import OTPVerificationScreen from '../screens/auth/OTPVerificationScreen';
import BasicProfileSetupScreen from '../screens/auth/BasicProfileSetupScreen';
import PreferenceOnboardingScreen from '../screens/auth/PreferenceOnboardingScreen';
import HomeLocationSetupScreen from '../screens/auth/HomeLocationSetupScreen';

// Home
import HomeScreen from '../screens/home/HomeScreen';

// Search screens
import SearchInputScreen from '../screens/search/SearchInputScreen';
import MapSearchScreen from '../screens/search/MapSearchScreen';
import MapFilterSheet from '../screens/search/MapFilterSheet';
import ListSearchScreen from '../screens/search/ListSearchScreen';
import ListFilterScreen from '../screens/search/ListFilterScreen';
import AISuggestionsScreen from '../screens/search/AISuggestionsScreen';
import SearchEmptyScreen from '../screens/search/SearchEmptyScreen';
import SeatDetailScreen from '../screens/search/SeatDetailScreen';
import LocationDetailScreen from '../screens/search/LocationDetailScreen';
import SeatClusterDetailScreen from '../screens/search/SeatClusterDetailScreen';
import MapResultBottomSheet from '../screens/search/MapResultBottomSheet';

// Booking screens
import BookingSetupScreen from '../screens/booking/BookingSetupScreen';
import BookingReviewScreen from '../screens/booking/BookingReviewScreen';
import PaymentMethodScreen from '../screens/booking/PaymentMethodScreen';
import BookingSuccessScreen from '../screens/booking/BookingSuccessScreen';
import WalkInQRScreen from '../screens/booking/WalkInQRScreen';

// Navigation screens
import NavigationPreviewScreen from '../screens/navigation/NavigationPreviewScreen';
import ArrivalGuideScreen from '../screens/navigation/ArrivalGuideScreen';
import ArrivalCheckinScreen from '../screens/navigation/ArrivalCheckinScreen';

// Session screens
import SessionsHubScreen from '../screens/session/SessionsHubScreen';
import ActiveSessionScreen from '../screens/session/ActiveSessionScreen';
import UpcomingSessionScreen from '../screens/session/UpcomingSessionScreen';
import ExtendSessionScreen from '../screens/session/ExtendSessionScreen';
import SeatSwitchReasonScreen from '../screens/session/SeatSwitchReasonScreen';
import SeatSwitchOptionsScreen from '../screens/session/SeatSwitchOptionsScreen';
import SeatSwitchConfirmationScreen from '../screens/session/SeatSwitchConfirmationScreen';
import SessionCheckoutScreen from '../screens/session/SessionCheckoutScreen';
import PostSessionRatingScreen from '../screens/session/PostSessionRatingScreen';
import DetailedReviewScreen from '../screens/session/DetailedReviewScreen';
import FavoriteSavePromptScreen from '../screens/session/FavoriteSavePromptScreen';
import SessionSummaryScreen from '../screens/session/SessionSummaryScreen';

// Notification screens
import NotificationsInboxScreen from '../screens/notification/NotificationsInboxScreen';
import NotificationDetailScreen from '../screens/notification/NotificationDetailScreen';
import NotificationSettingsScreen from '../screens/notification/NotificationSettingsScreen';

// Profile screens
import ProfileDashboardScreen from '../screens/profile/ProfileDashboardScreen';
import PlacesYouSatScreen from '../screens/profile/PlacesYouSatScreen';
import FavoritesScreen from '../screens/profile/FavoritesScreen';
import MyPreferencesScreen from '../screens/profile/MyPreferencesScreen';
import HabitStreakScreen from '../screens/profile/HabitStreakScreen';
import MyReviewsScreen from '../screens/profile/MyReviewsScreen';
import WalletEntryScreen from '../screens/profile/WalletEntryScreen';
import AccountInfoScreen from '../screens/profile/AccountInfoScreen';
import SavedLocationsScreen from '../screens/profile/SavedLocationsScreen';
import PrivacyAIScreen from '../screens/profile/PrivacyAIScreen';
import AppSettingsScreen from '../screens/profile/AppSettingsScreen';

// Wallet screens
import WalletMainScreen from '../screens/wallet/WalletMainScreen';
import WalletTopUpScreen from '../screens/wallet/WalletTopUpScreen';
import WalletHistoryScreen from '../screens/wallet/WalletHistoryScreen';
import WalletTransactionDetailScreen from '../screens/wallet/WalletTransactionDetailScreen';

// System screens
import PaymentFailureScreen from '../screens/system/PaymentFailureScreen';
import HelpCenterScreen from '../screens/system/HelpCenterScreen';
import ContactSupportScreen from '../screens/system/ContactSupportScreen';
import ReportIssueScreen from '../screens/system/ReportIssueScreen';
import PermissionDeniedScreen from '../screens/system/PermissionDeniedScreen';
import ForceUpdateScreen from '../screens/system/ForceUpdateScreen';

const Stack = createNativeStackNavigator();
const Tab = createBottomTabNavigator();
const HomeStack = createNativeStackNavigator();
const SearchStack = createNativeStackNavigator();
const SessionStack = createNativeStackNavigator();
const NotificationStack = createNativeStackNavigator();
const ProfileStack = createNativeStackNavigator();

function HomeStackNavigator() {
  return (
    <HomeStack.Navigator screenOptions={{ headerShown: false }}>
      <HomeStack.Screen name="HomeMain" component={HomeScreen} />
    </HomeStack.Navigator>
  );
}

function SearchStackNavigator() {
  return (
    <SearchStack.Navigator screenOptions={{ headerShown: false }}>
      <SearchStack.Screen name="SearchInput" component={SearchInputScreen} />
      <SearchStack.Screen name="MapSearch" component={MapSearchScreen} />
      <SearchStack.Screen name="MapFilter" component={MapFilterSheet} />
      <SearchStack.Screen name="ListSearch" component={ListSearchScreen} />
      <SearchStack.Screen name="ListFilter" component={ListFilterScreen} />
      <SearchStack.Screen name="AISuggestions" component={AISuggestionsScreen} />
      <SearchStack.Screen name="SearchEmpty" component={SearchEmptyScreen} />
      <SearchStack.Screen name="SeatDetail" component={SeatDetailScreen} />
      <SearchStack.Screen name="LocationDetail" component={LocationDetailScreen} />
      <SearchStack.Screen name="SeatClusterDetail" component={SeatClusterDetailScreen} />
      <SearchStack.Screen name="MapResult" component={MapResultBottomSheet} />
    </SearchStack.Navigator>
  );
}

function SessionStackNavigator() {
  return (
    <SessionStack.Navigator screenOptions={{ headerShown: false }}>
      <SessionStack.Screen name="SessionsHub" component={SessionsHubScreen} />
      <SessionStack.Screen name="ActiveSession" component={ActiveSessionScreen} />
      <SessionStack.Screen name="UpcomingSession" component={UpcomingSessionScreen} />
    </SessionStack.Navigator>
  );
}

function NotificationStackNavigator() {
  return (
    <NotificationStack.Navigator screenOptions={{ headerShown: false }}>
      <NotificationStack.Screen name="NotificationsInbox" component={NotificationsInboxScreen} />
      <NotificationStack.Screen name="NotificationDetail" component={NotificationDetailScreen} />
    </NotificationStack.Navigator>
  );
}

function ProfileStackNavigator() {
  return (
    <ProfileStack.Navigator screenOptions={{ headerShown: false }}>
      <ProfileStack.Screen name="ProfileDashboard" component={ProfileDashboardScreen} />
      <ProfileStack.Screen name="PlacesYouSat" component={PlacesYouSatScreen} />
      <ProfileStack.Screen name="Favorites" component={FavoritesScreen} />
      <ProfileStack.Screen name="MyPreferences" component={MyPreferencesScreen} />
      <ProfileStack.Screen name="HabitStreak" component={HabitStreakScreen} />
      <ProfileStack.Screen name="MyReviews" component={MyReviewsScreen} />
      <ProfileStack.Screen name="WalletEntry" component={WalletEntryScreen} />
      <ProfileStack.Screen name="AccountInfo" component={AccountInfoScreen} />
      <ProfileStack.Screen name="SavedLocations" component={SavedLocationsScreen} />
      <ProfileStack.Screen name="PrivacyAI" component={PrivacyAIScreen} />
      <ProfileStack.Screen name="AppSettings" component={AppSettingsScreen} />
    </ProfileStack.Navigator>
  );
}

function MainTabs() {
  return (
    <Tab.Navigator
      screenOptions={({ route }) => ({
        headerShown: false,
        tabBarActiveTintColor: Colors.primary,
        tabBarInactiveTintColor: Colors.textMuted,
        tabBarStyle: { paddingBottom: 4, height: 60 },
        tabBarIcon: ({ color, size }) => {
          const icons: Record<string, string> = {
            HomeTab: 'home',
            SearchTab: 'search',
            SessionTab: 'layers',
            NotificationTab: 'notifications',
            ProfileTab: 'person',
          };
          return <Ionicons name={(icons[route.name] || 'ellipse') as any} size={size} color={color} />;
        },
      })}
    >
      <Tab.Screen name="HomeTab" component={HomeStackNavigator} options={{ tabBarLabel: 'Trang chủ' }} />
      <Tab.Screen name="SearchTab" component={SearchStackNavigator} options={{ tabBarLabel: 'Tìm Chỗ' }} />
      <Tab.Screen name="SessionTab" component={SessionStackNavigator} options={{ tabBarLabel: 'Phiên' }} />
      <Tab.Screen name="NotificationTab" component={NotificationStackNavigator} options={{ tabBarLabel: 'Thông báo' }} />
      <Tab.Screen name="ProfileTab" component={ProfileStackNavigator} options={{ tabBarLabel: 'Tôi' }} />
    </Tab.Navigator>
  );
}

export default function AppNavigator() {
  return (
    <Stack.Navigator screenOptions={{ headerShown: false }}>
      {/* Auth flow */}
      <Stack.Screen name="Splash" component={SplashScreen} />
      <Stack.Screen name="Welcome" component={WelcomeScreen} />
      <Stack.Screen name="PermissionIntro" component={PermissionIntroScreen} />
      <Stack.Screen name="Login" component={LoginScreen} />
      <Stack.Screen name="OTPVerification" component={OTPVerificationScreen} />
      <Stack.Screen name="BasicProfileSetup" component={BasicProfileSetupScreen} />
      <Stack.Screen name="PreferenceOnboarding" component={PreferenceOnboardingScreen} />
      <Stack.Screen name="HomeLocationSetup" component={HomeLocationSetupScreen} />

      {/* Main app */}
      <Stack.Screen name="Main" component={MainTabs} />

      {/* Booking flow (modal-like) */}
      <Stack.Screen name="BookingSetup" component={BookingSetupScreen} />
      <Stack.Screen name="BookingReview" component={BookingReviewScreen} />
      <Stack.Screen name="PaymentMethod" component={PaymentMethodScreen} />
      <Stack.Screen name="BookingSuccess" component={BookingSuccessScreen} />
      <Stack.Screen name="WalkInQR" component={WalkInQRScreen} />

      {/* Navigation flow */}
      <Stack.Screen name="NavigationPreview" component={NavigationPreviewScreen} />
      <Stack.Screen name="ArrivalGuide" component={ArrivalGuideScreen} />
      <Stack.Screen name="ArrivalCheckin" component={ArrivalCheckinScreen} />

      {/* Session detail flow */}
      <Stack.Screen name="ExtendSession" component={ExtendSessionScreen} />
      <Stack.Screen name="SeatSwitchReason" component={SeatSwitchReasonScreen} />
      <Stack.Screen name="SeatSwitchOptions" component={SeatSwitchOptionsScreen} />
      <Stack.Screen name="SeatSwitchConfirmation" component={SeatSwitchConfirmationScreen} />
      <Stack.Screen name="SessionCheckout" component={SessionCheckoutScreen} />
      <Stack.Screen name="PostSessionRating" component={PostSessionRatingScreen} />
      <Stack.Screen name="DetailedReview" component={DetailedReviewScreen} />
      <Stack.Screen name="FavoriteSavePrompt" component={FavoriteSavePromptScreen} />
      <Stack.Screen name="SessionSummary" component={SessionSummaryScreen} />

      {/* Notification settings */}
      <Stack.Screen name="NotificationSettings" component={NotificationSettingsScreen} />

      {/* Wallet */}
      <Stack.Screen name="WalletMain" component={WalletMainScreen} />
      <Stack.Screen name="WalletTopUp" component={WalletTopUpScreen} />
      <Stack.Screen name="WalletHistory" component={WalletHistoryScreen} />
      <Stack.Screen name="WalletTransactionDetail" component={WalletTransactionDetailScreen} />

      {/* System */}
      <Stack.Screen name="PaymentFailure" component={PaymentFailureScreen} />
      <Stack.Screen name="HelpCenter" component={HelpCenterScreen} />
      <Stack.Screen name="ContactSupport" component={ContactSupportScreen} />
      <Stack.Screen name="ReportIssue" component={ReportIssueScreen} />
      <Stack.Screen name="PermissionDenied" component={PermissionDeniedScreen} />
      <Stack.Screen name="ForceUpdate" component={ForceUpdateScreen} />
    </Stack.Navigator>
  );
}
