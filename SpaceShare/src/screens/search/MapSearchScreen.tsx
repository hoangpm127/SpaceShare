import React, { useState } from 'react';
import { View, Text, StyleSheet, TouchableOpacity, Dimensions } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius, Shadow } from '../../constants/theme';
import { mockClusters, mockLocations, formatCurrency } from '../../data/mockData';
import { Chip } from '../../components/Chip';

const { height } = Dimensions.get('window');
const filters = ['Wifi', 'Yên tĩnh', 'Ổ điện', 'Nhóm', '24/7'];

// Screen #11: Map Search
export default function MapSearchScreen({ navigation }: any) {
  const [selectedFilter, setSelectedFilter] = useState<string[]>([]);
  const [showResult, setShowResult] = useState(false);
  const selectedCluster = mockClusters[0];

  return (
    <SafeAreaView style={styles.container} edges={['top']}>
      {/* Search Bar */}
      <TouchableOpacity style={styles.searchBar} onPress={() => navigation.navigate('SearchInput')}>
        <Ionicons name="search" size={20} color={Colors.textTertiary} />
        <Text style={styles.searchPlaceholder}>Tìm chỗ ngồi...</Text>
        <TouchableOpacity onPress={() => navigation.navigate('ListSearch')}>
          <Ionicons name="list" size={22} color={Colors.primary} />
        </TouchableOpacity>
      </TouchableOpacity>

      {/* Filter Chips */}
      <View style={styles.chipRow}>
        <TouchableOpacity
          style={styles.filterBtn}
          onPress={() => navigation.navigate('MapFilterSheet')}
        >
          <Ionicons name="options-outline" size={18} color={Colors.primary} />
        </TouchableOpacity>
        {filters.map(f => (
          <Chip
            key={f} label={f} size="sm"
            selected={selectedFilter.includes(f)}
            onPress={() => setSelectedFilter(
              selectedFilter.includes(f) ? selectedFilter.filter(x => x !== f) : [...selectedFilter, f]
            )}
          />
        ))}
      </View>

      {/* Map Placeholder */}
      <View style={styles.map}>
        <Ionicons name="map" size={80} color={Colors.textTertiary} />
        <Text style={styles.mapText}>Bản đồ hiển thị tại đây</Text>

        {/* Markers */}
        {mockLocations.map((loc, i) => (
          <TouchableOpacity
            key={loc.location_id}
            style={[styles.marker, { top: 100 + i * 60, left: 50 + i * 40 }]}
            onPress={() => setShowResult(true)}
          >
            <Text style={styles.markerText}>{mockClusters.filter(c => c.location_id === loc.location_id).reduce((s, c) => s + c.available_count, 0)}</Text>
          </TouchableOpacity>
        ))}
      </View>

      {/* Result Bottom Sheet (Screen #13) */}
      {showResult && (
        <View style={styles.resultSheet}>
          <View style={styles.sheetHandle} />
          <View style={styles.resultCard}>
            <View style={styles.resultHeader}>
              <Text style={styles.resultName}>{selectedCluster.display_name}</Text>
              <View style={[styles.statusBadge, { backgroundColor: Colors.available + '20' }]}>
                <Text style={[styles.statusText, { color: Colors.available }]}>
                  {selectedCluster.available_count} trống
                </Text>
              </View>
            </View>
            <Text style={styles.resultLocation}>{mockLocations[0].name}</Text>
            <View style={styles.resultMeta}>
              <Text style={styles.resultPrice}>{formatCurrency(selectedCluster.price_per_hour)}/giờ</Text>
              <Text style={styles.resultEta}>~5 phút đi bộ</Text>
            </View>
            <View style={styles.resultActions}>
              <TouchableOpacity
                style={styles.resultBtn}
                onPress={() => navigation.navigate('SeatDetail', { clusterId: selectedCluster.cluster_id })}
              >
                <Text style={styles.resultBtnText}>Chi tiết</Text>
              </TouchableOpacity>
              <TouchableOpacity style={styles.resultBtnPrimary}>
                <Text style={styles.resultBtnPrimaryText}>Đặt nhanh</Text>
              </TouchableOpacity>
            </View>
          </View>
        </View>
      )}

      {/* My location button */}
      <TouchableOpacity style={styles.myLocBtn}>
        <Ionicons name="navigate" size={22} color={Colors.primary} />
      </TouchableOpacity>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.surface },
  searchBar: {
    flexDirection: 'row', alignItems: 'center', backgroundColor: Colors.background,
    marginHorizontal: Spacing.lg, marginTop: Spacing.sm, borderRadius: BorderRadius.lg,
    paddingHorizontal: Spacing.lg, paddingVertical: Spacing.md, gap: Spacing.sm, ...Shadow.md,
  },
  searchPlaceholder: { flex: 1, fontSize: FontSize.md, color: Colors.textTertiary },
  chipRow: {
    flexDirection: 'row', paddingHorizontal: Spacing.lg, paddingVertical: Spacing.sm,
    gap: Spacing.sm, alignItems: 'center',
  },
  filterBtn: {
    width: 36, height: 36, borderRadius: BorderRadius.md,
    backgroundColor: Colors.primaryLight, justifyContent: 'center', alignItems: 'center',
  },
  map: {
    flex: 1, backgroundColor: Colors.surfaceVariant,
    justifyContent: 'center', alignItems: 'center',
  },
  mapText: { fontSize: FontSize.md, color: Colors.textTertiary, marginTop: Spacing.md },
  marker: {
    position: 'absolute', backgroundColor: Colors.primary, borderRadius: BorderRadius.full,
    paddingHorizontal: Spacing.md, paddingVertical: Spacing.xs, ...Shadow.md,
  },
  markerText: { color: '#fff', fontSize: FontSize.sm, fontWeight: '700' },
  myLocBtn: {
    position: 'absolute', bottom: 180, right: Spacing.lg,
    width: 48, height: 48, borderRadius: 24, backgroundColor: Colors.background,
    justifyContent: 'center', alignItems: 'center', ...Shadow.lg,
  },
  resultSheet: {
    position: 'absolute', bottom: 0, left: 0, right: 0,
    backgroundColor: Colors.background, borderTopLeftRadius: BorderRadius.xl,
    borderTopRightRadius: BorderRadius.xl, padding: Spacing.lg, ...Shadow.lg,
  },
  sheetHandle: {
    width: 40, height: 4, borderRadius: 2, backgroundColor: Colors.border,
    alignSelf: 'center', marginBottom: Spacing.md,
  },
  resultCard: {},
  resultHeader: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center' },
  resultName: { fontSize: FontSize.lg, fontWeight: '700', color: Colors.text },
  statusBadge: { paddingHorizontal: Spacing.sm, paddingVertical: 2, borderRadius: BorderRadius.full },
  statusText: { fontSize: FontSize.sm, fontWeight: '600' },
  resultLocation: { fontSize: FontSize.sm, color: Colors.textSecondary, marginTop: 4 },
  resultMeta: { flexDirection: 'row', justifyContent: 'space-between', marginTop: Spacing.md },
  resultPrice: { fontSize: FontSize.md, fontWeight: '700', color: Colors.primary },
  resultEta: { fontSize: FontSize.sm, color: Colors.textSecondary },
  resultActions: { flexDirection: 'row', gap: Spacing.md, marginTop: Spacing.lg },
  resultBtn: {
    flex: 1, paddingVertical: Spacing.md, borderRadius: BorderRadius.md,
    borderWidth: 1, borderColor: Colors.primary, alignItems: 'center',
  },
  resultBtnText: { color: Colors.primary, fontWeight: '600', fontSize: FontSize.md },
  resultBtnPrimary: {
    flex: 1, paddingVertical: Spacing.md, borderRadius: BorderRadius.md,
    backgroundColor: Colors.primary, alignItems: 'center',
  },
  resultBtnPrimaryText: { color: '#fff', fontWeight: '600', fontSize: FontSize.md },
});
