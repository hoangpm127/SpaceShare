import 'package:flutter/foundation.dart';
import '../models/models.dart';
import '../data/mock_data.dart';

class FilterState {
  final double priceMax;
  final double distanceMax;
  final String? vibe;
  final List<String> amenities;
  final int capacityMin;

  const FilterState({
    this.priceMax = 100000,
    this.distanceMax = 5.0,
    this.vibe,
    this.amenities = const [],
    this.capacityMin = 1,
  });

  /// True when the user has not applied any meaningful filter.
  /// In this state, all map markers display at full opacity.
  bool get isDefault => amenities.isEmpty && capacityMin <= 1;

  FilterState copyWith({
    double? priceMax,
    double? distanceMax,
    String? vibe,
    List<String>? amenities,
    int? capacityMin,
  }) => FilterState(
    priceMax: priceMax ?? this.priceMax,
    distanceMax: distanceMax ?? this.distanceMax,
    vibe: vibe ?? this.vibe,
    amenities: amenities ?? this.amenities,
    capacityMin: capacityMin ?? this.capacityMin,
  );
}

class AppState extends ChangeNotifier {
  bool _isAuthenticated = false;
  UserModel? _user;
  List<BookingModel> _bookings = [];
  List<SessionModel> _sessions = [];
  WalletModel? _wallet;
  List<WalletLedgerModel> _ledger = [];
  List<ReviewModel> _reviews = [];
  List<FavoriteModel> _favorites = [];
  List<NotificationModel> _notifications = [];
  FilterState _filters = const FilterState();

  // Getters
  bool get isAuthenticated => _isAuthenticated;
  UserModel? get user => _user;
  List<BookingModel> get bookings => _bookings;
  List<SessionModel> get sessions => _sessions;
  WalletModel? get wallet => _wallet;
  List<WalletLedgerModel> get ledger => _ledger;
  List<ReviewModel> get reviews => _reviews;
  List<FavoriteModel> get favorites => _favorites;
  List<NotificationModel> get notifications => _notifications;
  FilterState get filters => _filters;

  int get unreadCount => _notifications.where((n) => n.readAt == null).length;
  SessionModel? get activeSession => _sessions.where((s) => s.status == 'active').firstOrNull;

  void login() {
    _isAuthenticated = true;
    _user = mockUser;
    _bookings = mockBookings;
    _sessions = mockSessions;
    _wallet = mockWallet;
    _ledger = mockLedger;
    _reviews = mockReviews;
    _favorites = mockFavorites;
    _notifications = mockNotifications;
    notifyListeners();
  }

  void logout() {
    _isAuthenticated = false;
    _user = null;
    _bookings = [];
    _sessions = [];
    _wallet = null;
    _ledger = [];
    _reviews = [];
    _favorites = [];
    _notifications = [];
    notifyListeners();
  }

  void markNotificationRead(String notificationId) {
    _notifications = _notifications.map((n) {
      if (n.notificationId == notificationId) {
        return NotificationModel(
          notificationId: n.notificationId,
          userId: n.userId,
          type: n.type,
          title: n.title,
          body: n.body,
          readAt: DateTime.now().toIso8601String(),
          createdAt: n.createdAt,
        );
      }
      return n;
    }).toList();
    notifyListeners();
  }

  void markAllNotificationsRead() {
    final now = DateTime.now().toIso8601String();
    _notifications = _notifications.map((n) => NotificationModel(
      notificationId: n.notificationId,
      userId: n.userId,
      type: n.type,
      title: n.title,
      body: n.body,
      readAt: n.readAt ?? now,
      createdAt: n.createdAt,
    )).toList();
    notifyListeners();
  }

  void toggleFavorite(String locationId, String clusterId) {
    final existing = _favorites.any((f) => f.locationId == locationId && f.clusterId == clusterId);
    if (existing) {
      _favorites = _favorites.where((f) => !(f.locationId == locationId && f.clusterId == clusterId)).toList();
    } else {
      final loc = mockLocations.firstWhere((l) => l.locationId == locationId, orElse: () => mockLocations[0]);
      final cl = mockClusters.firstWhere((c) => c.clusterId == clusterId, orElse: () => mockClusters[0]);
      _favorites = [
        ..._favorites,
        FavoriteModel(
          favoriteId: 'f${_favorites.length + 1}',
          userId: _user?.userId ?? 'u1',
          locationId: locationId,
          clusterId: clusterId,
          purposeTag: '',
          location: loc,
          cluster: cl,
        ),
      ];
    }
    notifyListeners();
  }

  bool isFavorite(String locationId, String clusterId) =>
      _favorites.any((f) => f.locationId == locationId && f.clusterId == clusterId);

  void updateFilters(FilterState newFilters) {
    _filters = newFilters;
    notifyListeners();
  }

  void addWalletTopup(int amount) {
    if (_wallet == null) return;
    _wallet = WalletModel(
      walletId: _wallet!.walletId,
      userId: _wallet!.userId,
      balance: _wallet!.balance + amount.toDouble(),
      status: _wallet!.status,
    );
    _ledger = [
      WalletLedgerModel(
        ledgerId: 'l${_ledger.length + 1}',
        walletId: _wallet!.walletId,
        type: 'top_up',
        amount: amount.toDouble(),
        createdAt: DateTime.now().toIso8601String(),
        description: 'Nạp tiền',
      ),
      ..._ledger,
    ];
    notifyListeners();
  }

  void checkoutSession(String sessionId) {
    _sessions = _sessions.map((s) {
      if (s.sessionId == sessionId) {
        return SessionModel(
          sessionId: s.sessionId,
          userId: s.userId,
          currentClusterId: s.currentClusterId,
          checkinAt: s.checkinAt,
          checkoutAt: DateTime.now().toIso8601String(),
          switchCount: s.switchCount,
          status: 'completed',
          totalCost: s.totalCost,
          durationMinutes: s.durationMinutes,
          location: s.location,
          cluster: s.cluster,
        );
      }
      return s;
    }).toList();
    notifyListeners();
  }
}
