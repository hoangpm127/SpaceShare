import React from 'react';
import { View, Text, StyleSheet, TouchableOpacity, ScrollView } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius, Shadow } from '../../constants/theme';
import { mockClusters, mockLocations } from '../../data/mockData';
import Button from '../../components/Button';
import { Chip } from '../../components/Chip';

const STATUS_COLOR: Record<string, string> = {
  available: Colors.success,
  waiting: Colors.warning,
  busy: Colors.error,
  closed: Colors.closed,
};

const STATUS_LABEL: Record<string, string> = {
  available: 'Còn chỗ',
  waiting: 'Sắp hết',
  busy: 'Hết chỗ',
  closed: 'Đóng cửa',
};

// Screen #13: Map Result Bottom Sheet
export default function MapResultBottomSheet({ navigation, route }: any) {
  const clusterId: string = route?.params?.clusterId || mockClusters[0].cluster_id;
  const cluster = mockClusters.find(c => c.cluster_id === clusterId) || mockClusters[0];
  const location = cluster.location || mockLocations.find(l => l.location_id === cluster.location_id);

  const statusColor = STATUS_COLOR[cluster.status] || Colors.textTertiary;
  const statusLabel = STATUS_LABEL[cluster.status] || cluster.status;

  return (
    <SafeAreaView style={styles.container} edges={['bottom']}>
      {/* Drag handle */}
      <View style={styles.handle} />

      <ScrollView contentContainerStyle={styles.content} showsVerticalScrollIndicator={false}>
        {/* Header row */}
        <View style={styles.headerRow}>
          <View style={styles.statusBadge}>
            <View style={[styles.dot, { backgroundColor: statusColor }]} />
            <Text style={[styles.statusText, { color: statusColor }]}>{statusLabel}</Text>
          </View>
          <TouchableOpacity onPress={() => navigation.goBack()}>
            <Ionicons name="close" size={22} color={Colors.textSecondary} />
          </TouchableOpacity>
        </View>

        {/* Cluster name & location */}
        <Text style={styles.clusterName}>{cluster.display_name}</Text>
        {location && (
          <View style={styles.locationRow}>
            <Ionicons name="location-outline" size={14} color={Colors.textSecondary} />
            <Text style={styles.locationName} numberOfLines={1}>{location.name}</Text>
          </View>
        )}

        {/* Stats row */}
        <View style={styles.statsRow}>
          <View style={styles.statItem}>
            <Text style={styles.statValue}>{cluster.available_count}</Text>
            <Text style={styles.statLabel}>Còn trống</Text>
          </View>
          <View style={styles.statDivider} />
          <View style={styles.statItem}>
            <Text style={styles.statValue}>{cluster.capacity_total}</Text>
            <Text style={styles.statLabel}>Tổng chỗ</Text>
          </View>
          <View style={styles.statDivider} />
          <View style={styles.statItem}>
            <Text style={styles.statValue}>
              {cluster.price_per_hour ? `${(cluster.price_per_hour / 1000).toFixed(0)}k` : '--'}
            </Text>
            <Text style={styles.statLabel}>/giờ</Text>
          </View>
          {location?.eta_minutes && (
            <>
              <View style={styles.statDivider} />
              <View style={styles.statItem}>
                <Text style={styles.statValue}>{location.eta_minutes}'</Text>
                <Text style={styles.statLabel}>ETA</Text>
              </View>
            </>
          )}
        </View>

        {/* Amenity chips */}
        {cluster.amenity_tags && cluster.amenity_tags.length > 0 && (
          <ScrollView horizontal showsHorizontalScrollIndicator={false} style={styles.chipsScroll}>
            <View style={styles.chipsRow}>
              {cluster.amenity_tags.map((tag, i) => (
                <Chip key={i} label={tag} size="sm" />
              ))}
            </View>
          </ScrollView>
        )}

        {/* Rating */}
        {location?.rating && (
          <View style={styles.ratingRow}>
            <Ionicons name="star" size={14} color="#F59E0B" />
            <Text style={styles.ratingText}>{location.rating.toFixed(1)}</Text>
            <Text style={styles.ratingCount}>({location.review_count} đánh giá)</Text>
          </View>
        )}
      </ScrollView>

      {/* Action buttons */}
      <View style={styles.actions}>
        <TouchableOpacity
          style={styles.secondaryBtn}
          onPress={() => navigation.navigate('NavigationPreview', { locationId: cluster.location_id })}
        >
          <Ionicons name="navigate-outline" size={18} color={Colors.primary} />
          <Text style={styles.secondaryBtnText}>Chỉ đường</Text>
        </TouchableOpacity>

        <TouchableOpacity
          style={styles.secondaryBtn}
          onPress={() => navigation.navigate('LocationDetail', { locationId: cluster.location_id })}
        >
          <Ionicons name="information-circle-outline" size={18} color={Colors.primary} />
          <Text style={styles.secondaryBtnText}>Chi tiết</Text>
        </TouchableOpacity>

        <Button
          title="Đặt nhanh"
          style={styles.primaryBtn}
          onPress={() => navigation.navigate('BookingSetup', { clusterId: cluster.cluster_id })}
          disabled={cluster.status === 'busy' || cluster.status === 'closed'}
        />
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: Colors.surface,
    borderTopLeftRadius: BorderRadius.xl,
    borderTopRightRadius: BorderRadius.xl,
    ...Shadow.lg,
  },
  handle: {
    width: 40, height: 4, borderRadius: 2,
    backgroundColor: Colors.border,
    alignSelf: 'center', marginTop: Spacing.md, marginBottom: Spacing.sm,
  },
  content: { paddingHorizontal: Spacing.lg, paddingBottom: Spacing.md, gap: Spacing.md },
  headerRow: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center' },
  statusBadge: {
    flexDirection: 'row', alignItems: 'center', gap: 6,
    paddingHorizontal: 10, paddingVertical: 4,
    borderRadius: BorderRadius.full,
    backgroundColor: Colors.surfaceVariant,
  },
  dot: { width: 8, height: 8, borderRadius: 4 },
  statusText: { fontSize: FontSize.xs, fontWeight: '600' },
  clusterName: { fontSize: FontSize.lg, fontWeight: '700', color: Colors.text },
  locationRow: { flexDirection: 'row', alignItems: 'center', gap: 4 },
  locationName: { fontSize: FontSize.sm, color: Colors.textSecondary, flex: 1 },
  statsRow: {
    flexDirection: 'row', alignItems: 'center',
    backgroundColor: Colors.background,
    borderRadius: BorderRadius.lg,
    padding: Spacing.md,
    borderWidth: 1, borderColor: Colors.border,
  },
  statItem: { flex: 1, alignItems: 'center', gap: 2 },
  statValue: { fontSize: FontSize.lg, fontWeight: '700', color: Colors.text },
  statLabel: { fontSize: FontSize.xs, color: Colors.textSecondary },
  statDivider: { width: 1, height: 32, backgroundColor: Colors.border },
  chipsScroll: { marginHorizontal: -Spacing.lg },
  chipsRow: { flexDirection: 'row', gap: Spacing.sm, paddingHorizontal: Spacing.lg },
  ratingRow: { flexDirection: 'row', alignItems: 'center', gap: 4 },
  ratingText: { fontSize: FontSize.sm, fontWeight: '600', color: Colors.text },
  ratingCount: { fontSize: FontSize.sm, color: Colors.textSecondary },
  actions: {
    flexDirection: 'row', gap: Spacing.sm,
    paddingHorizontal: Spacing.lg, paddingVertical: Spacing.md,
    borderTopWidth: 1, borderTopColor: Colors.border,
  },
  secondaryBtn: {
    flex: 1, height: 48, borderRadius: BorderRadius.lg,
    borderWidth: 1.5, borderColor: Colors.primary,
    flexDirection: 'row', alignItems: 'center', justifyContent: 'center', gap: 4,
  },
  secondaryBtnText: { fontSize: FontSize.sm, fontWeight: '600', color: Colors.primary },
  primaryBtn: { flex: 1.5 },
});
