import React from 'react';
import { View, Text, StyleSheet, ScrollView, TouchableOpacity } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius, Shadow } from '../../constants/theme';
import { mockClusters, mockLocations, mockReviews, formatCurrency } from '../../data/mockData';
import Button from '../../components/Button';
import RatingBar from '../../components/RatingBar';
import { StatusColors, StatusLabels } from '../../constants/theme';

// Screen #18: Seat Detail (main conversion screen)
export default function SeatDetailScreen({ navigation, route }: any) {
  const clusterId = route?.params?.clusterId || 'cl1';
  const cluster = mockClusters.find(c => c.cluster_id === clusterId) || mockClusters[0];
  const location = mockLocations.find(l => l.location_id === cluster.location_id) || mockLocations[0];
  const reviews = mockReviews.filter(r => r.location_id === cluster.location_id);
  const avgReview = reviews.length > 0 ? reviews.reduce((s, r) => s + (r.wifi_score + r.noise_score + r.seat_score + r.privacy_score) / 4, 0) / reviews.length : 0;
  const statusColor = StatusColors[cluster.status] || Colors.textSecondary;

  return (
    <SafeAreaView style={styles.container}>
      <ScrollView showsVerticalScrollIndicator={false}>
        {/* Hero */}
        <View style={styles.hero}>
          <TouchableOpacity style={styles.backBtn} onPress={() => navigation.goBack()}>
            <Ionicons name="chevron-back" size={24} color="#fff" />
          </TouchableOpacity>
          <View style={styles.heroOverlay}>
            <Text style={styles.heroName}>{cluster.display_name}</Text>
            <Text style={styles.heroLocation}>{location.name}</Text>
          </View>
        </View>

        <View style={styles.body}>
          {/* Status + Fit Score */}
          <View style={styles.statusRow}>
            <View style={[styles.statusBadge, { backgroundColor: statusColor + '20' }]}>
              <View style={[styles.statusDot, { backgroundColor: statusColor }]} />
              <Text style={[styles.statusText, { color: statusColor }]}>{StatusLabels[cluster.status]}</Text>
            </View>
            {cluster.fit_score && (
              <View style={styles.fitBadge}>
                <Ionicons name="sparkles" size={14} color={Colors.primary} />
                <Text style={styles.fitText}>Phù hợp {cluster.fit_score}%</Text>
              </View>
            )}
          </View>

          {/* Key Stats */}
          <View style={styles.statsGrid}>
            <View style={styles.statBox}>
              <Text style={[styles.statValue, { color: Colors.available }]}>{cluster.available_count}</Text>
              <Text style={styles.statLabel}>Trống</Text>
            </View>
            <View style={styles.statBox}>
              <Text style={[styles.statValue, { color: Colors.busy }]}>{cluster.busy_count}</Text>
              <Text style={styles.statLabel}>Đang dùng</Text>
            </View>
            <View style={styles.statBox}>
              <Text style={[styles.statValue, { color: Colors.warning }]}>{cluster.waiting_count}</Text>
              <Text style={styles.statLabel}>Đang chờ</Text>
            </View>
            <View style={styles.statBox}>
              <Text style={[styles.statValue, { color: Colors.primary }]}>{formatCurrency(cluster.price_per_hour)}</Text>
              <Text style={styles.statLabel}>Mỗi giờ</Text>
            </View>
          </View>

          {/* Amenities */}
          <Text style={styles.sectionTitle}>Tiện ích</Text>
          <View style={styles.tags}>
            {cluster.amenity_tags.map(tag => (
              <View key={tag} style={styles.tag}>
                <Text style={styles.tagText}>{tag}</Text>
              </View>
            ))}
          </View>

          {/* Vibe */}
          <Text style={styles.sectionTitle}>Vibe</Text>
          <View style={styles.tags}>
            {cluster.vibe_tags.map(tag => (
              <View key={tag} style={[styles.tag, styles.vibeTag]}>
                <Text style={styles.vibeTagText}>{tag}</Text>
              </View>
            ))}
          </View>

          {/* Reviews */}
          <View style={styles.reviewHeader}>
            <Text style={styles.sectionTitle}>Đánh giá cộng đồng</Text>
            <Text style={styles.avgScore}>⭐ {avgReview.toFixed(1)}</Text>
          </View>
          {reviews.length > 0 && (
            <View style={styles.ratingBars}>
              <RatingBar label="Wifi" score={reviews[0].wifi_score} icon="wifi" />
              <RatingBar label="Yên tĩnh" score={reviews[0].noise_score} icon="volume-low" />
              <RatingBar label="Ghế" score={reviews[0].seat_score} icon="heart" />
              <RatingBar label="Riêng tư" score={reviews[0].privacy_score} icon="lock-closed" />
            </View>
          )}

          {reviews.map(r => (
            <View key={r.review_id} style={styles.reviewCard}>
              <Text style={styles.reviewUser}>{r.user_name}</Text>
              <Text style={styles.reviewComment}>{r.comment}</Text>
              <Text style={styles.reviewDate}>{r.created_at}</Text>
            </View>
          ))}

          {/* Location info link */}
          <TouchableOpacity style={styles.locLink} onPress={() => navigation.navigate('LocationDetail', { locationId: location.location_id })}>
            <Ionicons name="storefront-outline" size={20} color={Colors.primary} />
            <Text style={styles.locLinkText}>Xem thêm về {location.name}</Text>
            <Ionicons name="chevron-forward" size={18} color={Colors.primary} />
          </TouchableOpacity>

          <View style={{ height: 100 }} />
        </View>
      </ScrollView>

      {/* Bottom CTA */}
      <View style={styles.bottomBar}>
        <TouchableOpacity style={styles.iconBtn} onPress={() => {}}>
          <Ionicons name="heart-outline" size={24} color={Colors.error} />
        </TouchableOpacity>
        <TouchableOpacity style={styles.iconBtn} onPress={() => navigation.navigate('NavigationPreview', { locationId: location.location_id })}>
          <Ionicons name="navigate-outline" size={24} color={Colors.primary} />
        </TouchableOpacity>
        <Button
          title="Đặt ngay"
          onPress={() => navigation.navigate('BookingSetup', { clusterId: cluster.cluster_id })}
          style={{ flex: 1 }}
        />
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  hero: { height: 220, backgroundColor: Colors.primary, justifyContent: 'flex-end' },
  backBtn: { position: 'absolute', top: 16, left: 16, zIndex: 1, width: 36, height: 36, borderRadius: 18, backgroundColor: 'rgba(0,0,0,0.3)', justifyContent: 'center', alignItems: 'center' },
  heroOverlay: { padding: Spacing.lg },
  heroName: { fontSize: FontSize.xxl, fontWeight: '800', color: '#fff' },
  heroLocation: { fontSize: FontSize.md, color: 'rgba(255,255,255,0.8)', marginTop: 4 },
  body: { padding: Spacing.lg },
  statusRow: { flexDirection: 'row', gap: Spacing.md, marginBottom: Spacing.lg },
  statusBadge: { flexDirection: 'row', alignItems: 'center', paddingHorizontal: Spacing.md, paddingVertical: Spacing.xs, borderRadius: BorderRadius.full, gap: Spacing.xs },
  statusDot: { width: 8, height: 8, borderRadius: 4 },
  statusText: { fontSize: FontSize.sm, fontWeight: '600' },
  fitBadge: { flexDirection: 'row', alignItems: 'center', backgroundColor: Colors.primaryLight, paddingHorizontal: Spacing.md, paddingVertical: Spacing.xs, borderRadius: BorderRadius.full, gap: Spacing.xs },
  fitText: { fontSize: FontSize.sm, fontWeight: '600', color: Colors.primary },
  statsGrid: { flexDirection: 'row', gap: Spacing.sm, marginBottom: Spacing.xl },
  statBox: { flex: 1, alignItems: 'center', backgroundColor: Colors.surface, borderRadius: BorderRadius.md, padding: Spacing.md },
  statValue: { fontSize: FontSize.lg, fontWeight: '800' },
  statLabel: { fontSize: FontSize.xs, color: Colors.textSecondary, marginTop: 2 },
  sectionTitle: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text, marginBottom: Spacing.sm },
  tags: { flexDirection: 'row', flexWrap: 'wrap', gap: Spacing.xs, marginBottom: Spacing.lg },
  tag: { backgroundColor: Colors.surfaceVariant, paddingHorizontal: Spacing.md, paddingVertical: Spacing.xs, borderRadius: BorderRadius.full },
  tagText: { fontSize: FontSize.sm, color: Colors.textSecondary },
  vibeTag: { backgroundColor: Colors.primaryLight },
  vibeTagText: { fontSize: FontSize.sm, color: Colors.primary },
  reviewHeader: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center', marginBottom: Spacing.sm },
  avgScore: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text },
  ratingBars: { marginBottom: Spacing.lg },
  reviewCard: { backgroundColor: Colors.surface, borderRadius: BorderRadius.md, padding: Spacing.md, marginBottom: Spacing.sm },
  reviewUser: { fontSize: FontSize.sm, fontWeight: '700', color: Colors.text },
  reviewComment: { fontSize: FontSize.sm, color: Colors.textSecondary, marginTop: 4, lineHeight: 20 },
  reviewDate: { fontSize: FontSize.xs, color: Colors.textTertiary, marginTop: 4 },
  locLink: { flexDirection: 'row', alignItems: 'center', gap: Spacing.sm, paddingVertical: Spacing.lg, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border, marginTop: Spacing.md },
  locLinkText: { flex: 1, fontSize: FontSize.md, fontWeight: '600', color: Colors.primary },
  bottomBar: { flexDirection: 'row', padding: Spacing.lg, gap: Spacing.md, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border, backgroundColor: Colors.background },
  iconBtn: { width: 48, height: 48, borderRadius: BorderRadius.md, borderWidth: 1, borderColor: Colors.border, justifyContent: 'center', alignItems: 'center' },
});
