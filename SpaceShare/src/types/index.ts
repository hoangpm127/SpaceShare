// ==================== Domain Types ====================

export interface User {
  user_id: string;
  name: string;
  phone: string;
  email: string;
  avatar?: string;
  persona: UserPersona;
  home_location?: SavedLocation;
  work_location?: SavedLocation;
  preference_profile_id?: string;
}

export type UserPersona = 'student' | 'freelancer' | 'hybrid_worker' | 'group' | 'office_manager';

export interface SavedLocation {
  id: string;
  label: string;
  address: string;
  lat: number;
  lng: number;
}

export interface Location {
  location_id: string;
  partner_id: string;
  name: string;
  address: string;
  lat: number;
  lng: number;
  open_hours: string;
  rules: string[];
  amenities: string[];
  images: string[];
  rating: number;
  review_count: number;
  distance_km?: number;
  eta_minutes?: number;
}

export interface Zone {
  zone_id: string;
  location_id: string;
  name: string;
  type: ZoneType;
  capacity: number;
  camera_id?: string;
  noise_profile: NoiseLevel;
}

export type ZoneType = 'open' | 'semi_private' | 'private_room' | 'outdoor' | 'group_room';
export type NoiseLevel = 'quiet' | 'moderate' | 'lively';

export interface SeatCluster {
  cluster_id: string;
  zone_id: string;
  location_id: string;
  display_name: string;
  capacity_total: number;
  available_count: number;
  busy_count: number;
  waiting_count: number;
  amenity_tags: string[];
  vibe_tags: string[];
  map_lat: number;
  map_lng: number;
  price_per_hour: number;
  status: SeatStatus;
  fit_score?: number;
  location?: Location;
}

export type SeatStatus = 'available' | 'busy' | 'waiting' | 'closed';

export interface Booking {
  booking_id: string;
  user_id: string;
  location_id: string;
  cluster_id: string;
  booking_date: string;
  start_time: string;
  end_time: string;
  status: BookingStatus;
  payment_status: PaymentStatus;
  total_amount: number;
  location?: Location;
  cluster?: SeatCluster;
}

export type BookingStatus = 'pending' | 'confirmed' | 'checked_in' | 'completed' | 'cancelled' | 'no_show';
export type PaymentStatus = 'pending' | 'paid' | 'refunded' | 'failed';

export interface Session {
  session_id: string;
  booking_id?: string;
  user_id: string;
  current_cluster_id: string;
  checkin_at: string;
  checkout_at?: string;
  switch_count: number;
  status: SessionStatus;
  location?: Location;
  cluster?: SeatCluster;
  total_cost?: number;
  duration_minutes?: number;
}

export type SessionStatus = 'active' | 'paused' | 'completed' | 'expired';

export interface SeatSwitchRequest {
  switch_request_id: string;
  session_id: string;
  from_cluster_id: string;
  to_cluster_id: string;
  delta_amount: number;
  status: SwitchStatus;
  confirmation_deadline: string;
  from_cluster?: SeatCluster;
  to_cluster?: SeatCluster;
}

export type SwitchStatus = 'pending' | 'confirmed' | 'cancelled' | 'expired';

export interface Wallet {
  wallet_id: string;
  user_id: string;
  balance: number;
  status: 'active' | 'frozen';
}

export interface WalletLedger {
  ledger_id: string;
  wallet_id: string;
  type: TransactionType;
  amount: number;
  related_booking_id?: string;
  related_session_id?: string;
  created_at: string;
  description: string;
}

export type TransactionType = 'top_up' | 'payment' | 'refund' | 'seat_switch_charge' | 'seat_switch_refund';

export interface Review {
  review_id: string;
  user_id: string;
  location_id: string;
  cluster_id: string;
  wifi_score: number;
  noise_score: number;
  seat_score: number;
  privacy_score: number;
  comment: string;
  created_at: string;
  user_name?: string;
  user_avatar?: string;
}

export interface Favorite {
  favorite_id: string;
  user_id: string;
  location_id: string;
  cluster_id: string;
  purpose_tag: string;
  location?: Location;
  cluster?: SeatCluster;
}

export interface Notification {
  notification_id: string;
  user_id: string;
  type: NotificationType;
  title: string;
  body: string;
  payload: Record<string, unknown>;
  read_at?: string;
  created_at: string;
}

export type NotificationType = 'session' | 'ai_suggestion' | 'favorite_update' | 'payment' | 'system' | 'promotion';

export interface OccupancyEvent {
  event_id: string;
  location_id: string;
  zone_id: string;
  cluster_id: string;
  timestamp: string;
  available_count: number;
  confidence_score: number;
}

// ==================== UI Types ====================

export interface FilterState {
  wifi: boolean;
  quiet: boolean;
  smoking: boolean;
  open_24h: boolean;
  power_outlet: boolean;
  group_friendly: boolean;
  private: boolean;
  pet_friendly: boolean;
  vibe: string[];
  price_range: [number, number];
  time_slot?: string;
  seat_type?: ZoneType;
  radius_km: number;
}

export interface MapRegion {
  latitude: number;
  longitude: number;
  latitudeDelta: number;
  longitudeDelta: number;
}

export interface PreferenceProfile {
  goals: string[];
  amenities: string[];
  vibes: string[];
  preferred_hours: string[];
  preferred_areas: string[];
}

export interface NotificationSettings {
  session_alerts: boolean;
  ai_suggestions: boolean;
  favorite_updates: boolean;
  promotions: boolean;
  payment_notifications: boolean;
}

// ==================== Navigation Types ====================

export type RootStackParamList = {
  Auth: undefined;
  Main: undefined;
  ForceUpdate: undefined;
};

export type AuthStackParamList = {
  Splash: undefined;
  Welcome: undefined;
  PermissionIntro: undefined;
  Login: undefined;
  OTPVerification: { phone: string };
  BasicProfileSetup: undefined;
  PreferenceOnboarding: undefined;
  HomeLocationSetup: undefined;
};

export type MainTabParamList = {
  HomeTab: undefined;
  SearchTab: undefined;
  SessionTab: undefined;
  NotificationTab: undefined;
  ProfileTab: undefined;
};

export type HomeStackParamList = {
  Home: undefined;
  SeatDetail: { clusterId: string };
  LocationDetail: { locationId: string };
  BookingSetup: { clusterId: string };
  BookingReview: { bookingDraft: Partial<Booking> };
  PaymentMethod: { amount: number; bookingId?: string };
  BookingSuccess: { bookingId: string };
  NavigationPreview: { locationId: string };
  ArrivalGuide: { locationId: string };
  ArrivalCheckin: { bookingId: string };
  WalkInQR: undefined;
};

export type SearchStackParamList = {
  MapSearch: undefined;
  SearchInput: undefined;
  ListSearch: undefined;
  ListFilter: undefined;
  AISuggestions: undefined;
  SearchEmpty: undefined;
  SeatDetail: { clusterId: string };
  LocationDetail: { locationId: string };
  SeatClusterDetail: { clusterId: string };
  BookingSetup: { clusterId: string };
  BookingReview: { bookingDraft: Partial<Booking> };
  PaymentMethod: { amount: number; bookingId?: string };
  BookingSuccess: { bookingId: string };
  NavigationPreview: { locationId: string };
};

export type SessionStackParamList = {
  SessionsHub: undefined;
  ActiveSession: { sessionId: string };
  UpcomingSession: { bookingId: string };
  ExtendSession: { sessionId: string };
  SeatSwitchReason: { sessionId: string };
  SeatSwitchOptions: { sessionId: string; reason: string };
  SeatSwitchConfirm: { switchRequestId: string };
  SessionCheckout: { sessionId: string };
  PostSessionRating: { sessionId: string };
  DetailedReview: { sessionId: string };
  FavoriteSavePrompt: { clusterId: string; locationId: string };
  SessionSummary: { sessionId: string };
};

export type NotificationStackParamList = {
  NotificationsInbox: undefined;
  NotificationDetail: { notificationId: string };
  NotificationSettings: undefined;
};

export type ProfileStackParamList = {
  ProfileDashboard: undefined;
  PlacesYouSat: undefined;
  Favorites: undefined;
  MyPreferences: undefined;
  HabitStreak: undefined;
  MyReviews: undefined;
  WalletEntry: undefined;
  WalletMain: undefined;
  WalletTopUp: undefined;
  WalletHistory: undefined;
  WalletTransactionDetail: { ledgerId: string };
  AccountInfo: undefined;
  SavedLocations: undefined;
  PrivacyAI: undefined;
  AppSettings: undefined;
  HelpCenter: undefined;
  ContactSupport: undefined;
  ReportIssue: { sessionId?: string };
  PermissionDenied: undefined;
  PaymentFailure: { bookingId?: string };
};
