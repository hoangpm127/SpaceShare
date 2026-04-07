import 'package:flutter/material.dart';

// ==================== Domain Models ====================

class UserModel {
  final String userId;
  final String name;
  final String phone;
  final String email;
  final String? avatar;
  final String persona;
  final List<String> vibePreferences;
  final List<String> workGoals;
  final List<String> amenityNeeds;

  const UserModel({
    required this.userId,
    required this.name,
    required this.phone,
    required this.email,
    this.avatar,
    required this.persona,
    this.vibePreferences = const [],
    this.workGoals = const [],
    this.amenityNeeds = const [],
  });

  String get displayName => name;
}

class LocationModel {
  final String locationId;
  final String name;
  final String address;
  final double lat;
  final double lng;
  final String openHours;
  final List<String> amenities;
  final List<String> images;
  final double rating;
  final int reviewCount;
  final double? distanceKm;
  final int? etaMinutes;

  const LocationModel({
    required this.locationId,
    required this.name,
    required this.address,
    required this.lat,
    required this.lng,
    required this.openHours,
    required this.amenities,
    required this.images,
    required this.rating,
    required this.reviewCount,
    this.distanceKm,
    this.etaMinutes,
  });
}

class SeatClusterModel {
  final String clusterId;
  final String zoneId;
  final String locationId;
  final String displayName;
  final int capacityTotal;
  final int availableCount;
  final int busyCount;
  final int waitingCount;
  final List<String> amenityTags;
  final List<String> vibeTags;
  final double pricePerHour;
  final String status;
  final double? fitScore;
  final LocationModel? location;

  const SeatClusterModel({
    required this.clusterId,
    required this.zoneId,
    required this.locationId,
    required this.displayName,
    required this.capacityTotal,
    required this.availableCount,
    required this.busyCount,
    required this.waitingCount,
    required this.amenityTags,
    required this.vibeTags,
    required this.pricePerHour,
    required this.status,
    this.fitScore,
    this.location,
  });
}

class BookingModel {
  final String bookingId;
  final String userId;
  final String locationId;
  final String clusterId;
  final String bookingDate;
  final String startTime;
  final String endTime;
  final String status;
  final String paymentStatus;
  final double totalAmount;
  final LocationModel? location;
  final SeatClusterModel? cluster;

  const BookingModel({
    required this.bookingId,
    required this.userId,
    required this.locationId,
    required this.clusterId,
    required this.bookingDate,
    required this.startTime,
    required this.endTime,
    required this.status,
    required this.paymentStatus,
    required this.totalAmount,
    this.location,
    this.cluster,
  });
}

class SessionModel {
  final String sessionId;
  final String? bookingId;
  final String userId;
  final String currentClusterId;
  final String checkinAt;
  final String? checkoutAt;
  final int switchCount;
  final String status;
  final LocationModel? location;
  final SeatClusterModel? cluster;
  final double? totalCost;
  final int? durationMinutes;

  const SessionModel({
    required this.sessionId,
    this.bookingId,
    required this.userId,
    required this.currentClusterId,
    required this.checkinAt,
    this.checkoutAt,
    required this.switchCount,
    required this.status,
    this.location,
    this.cluster,
    this.totalCost,
    this.durationMinutes,
  });
}

class WalletModel {
  final String walletId;
  final String userId;
  final double balance;
  final String status;

  const WalletModel({
    required this.walletId,
    required this.userId,
    required this.balance,
    required this.status,
  });
}

class WalletLedgerModel {
  final String ledgerId;
  final String walletId;
  final String type;
  final double amount;
  final double balanceAfter;
  final String createdAt;
  final String description;

  const WalletLedgerModel({
    required this.ledgerId,
    required this.walletId,
    required this.type,
    required this.amount,
    this.balanceAfter = 0,
    required this.createdAt,
    required this.description,
  });
}

class ReviewModel {
  final String reviewId;
  final String userId;
  final String locationId;
  final String clusterId;
  final int wifiScore;
  final int noiseScore;
  final int seatScore;
  final int privacyScore;
  final String comment;
  final String createdAt;
  final String? userName;
  final String? locationNameOverride;

  const ReviewModel({
    required this.reviewId,
    required this.userId,
    required this.locationId,
    required this.clusterId,
    required this.wifiScore,
    required this.noiseScore,
    required this.seatScore,
    required this.privacyScore,
    required this.comment,
    required this.createdAt,
    this.userName,
    this.locationNameOverride,
  });

  double get avgScore => (wifiScore + noiseScore + seatScore + privacyScore) / 4;
  String get locationName => locationNameOverride ?? locationId;
}

class FavoriteModel {
  final String favoriteId;
  final String userId;
  final String locationId;
  final String clusterId;
  final String purposeTag;
  final LocationModel? location;
  final SeatClusterModel? cluster;

  const FavoriteModel({
    required this.favoriteId,
    required this.userId,
    required this.locationId,
    required this.clusterId,
    required this.purposeTag,
    this.location,
    this.cluster,
  });

  List<String> get purposeTags => purposeTag.isNotEmpty ? [purposeTag] : [];
}

class NotificationModel {
  final String notificationId;
  final String userId;
  final String type;
  final String title;
  final String body;
  final String? readAt;
  final String createdAt;

  const NotificationModel({
    required this.notificationId,
    required this.userId,
    required this.type,
    required this.title,
    required this.body,
    this.readAt,
    required this.createdAt,
  });

  bool get isRead => readAt != null;
}

// ==================== Helper Functions ====================

String formatCurrency(double amount) {
  final intAmount = amount.abs().round();
  final str = intAmount.toString();
  final buf = StringBuffer();
  for (int i = 0; i < str.length; i++) {
    if (i > 0 && (str.length - i) % 3 == 0) buf.write('.');
    buf.write(str[i]);
  }
  return '${buf}đ';
}

Color statusColor(String status) {
  switch (status) {
    case 'available': return const Color(0xFF10B981);
    case 'waiting': return const Color(0xFFF59E0B);
    case 'busy': return const Color(0xFFEF4444);
    default: return const Color(0xFF9CA3AF);
  }
}

String statusLabel(String status) {
  switch (status) {
    case 'available': return 'Còn chỗ';
    case 'waiting': return 'Sắp hết';
    case 'busy': return 'Hết chỗ';
    case 'closed': return 'Đóng cửa';
    default: return status;
  }
}
