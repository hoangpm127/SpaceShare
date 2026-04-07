import React from 'react';
import { View, Text, StyleSheet, ScrollView, TouchableOpacity } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius, Shadow } from '../../constants/theme';
import { mockLocations, mockClusters, mockZones } from '../../data/mockData';
import Header from '../../components/Header';
import SeatClusterCard from '../../components/SeatClusterCard';
import Button from '../../components/Button';

// Screen #19: Location Detail Expand
export default function LocationDetailScreen({ navigation, route }: any) {
  const locationId = route?.params?.locationId || 'loc1';
  const location = mockLocations.find(l => l.location_id === locationId) || mockLocations[0];
  const zones = mockZones.filter(z => z.location_id === locationId);
  const clusters = mockClusters.filter(c => c.location_id === locationId);

  return (
    <SafeAreaView style={styles.container}>
      <Header title={location.name} canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        {/* Photos placeholder */}
        <View style={styles.photoRow}>
          <View style={styles.photoMain}>
            <Ionicons name="image-outline" size={48} color={Colors.textTertiary} />
          </View>
          <View style={styles.photoSide}>
            <View style={styles.photoSmall}><Ionicons name="image-outline" size={24} color={Colors.textTertiary} /></View>
            <View style={styles.photoSmall}><Ionicons name="image-outline" size={24} color={Colors.textTertiary} /></View>
          </View>
        </View>

        {/* Info */}
        <View style={styles.info}>
          <View style={styles.infoRow}>
            <Ionicons name="location-outline" size={18} color={Colors.textSecondary} />
            <Text style={styles.infoText}>{location.address}</Text>
          </View>
          <View style={styles.infoRow}>
            <Ionicons name="time-outline" size={18} color={Colors.textSecondary} />
            <Text style={styles.infoText}>{location.open_hours}</Text>
          </View>
          <View style={styles.infoRow}>
            <Ionicons name="star" size={18} color={Colors.warning} />
            <Text style={styles.infoText}>{location.rating} ({location.review_count} đánh giá)</Text>
          </View>
        </View>

        {/* Amenities */}
        <Text style={styles.sectionTitle}>Tiện ích</Text>
        <View style={styles.tags}>
          {location.amenities.map(a => (
            <View key={a} style={styles.tag}><Text style={styles.tagText}>{a}</Text></View>
          ))}
        </View>

        {/* Rules */}
        {location.rules.length > 0 && (
          <>
            <Text style={styles.sectionTitle}>Nội quy</Text>
            {location.rules.map((r, i) => (
              <View key={i} style={styles.ruleRow}>
                <Ionicons name="information-circle-outline" size={16} color={Colors.textSecondary} />
                <Text style={styles.ruleText}>{r}</Text>
              </View>
            ))}
          </>
        )}

        {/* Zones */}
        <Text style={styles.sectionTitle}>Khu vực ({zones.length})</Text>
        {zones.map(z => (
          <View key={z.zone_id} style={styles.zoneCard}>
            <Text style={styles.zoneName}>{z.name}</Text>
            <Text style={styles.zoneInfo}>{z.type} • {z.capacity} chỗ • {z.noise_profile}</Text>
          </View>
        ))}

        {/* Clusters */}
        <Text style={styles.sectionTitle}>Chỗ ngồi</Text>
        {clusters.map(c => (
          <SeatClusterCard key={c.cluster_id} cluster={c} compact
            onPress={() => navigation.navigate('SeatClusterDetail', { clusterId: c.cluster_id })}
          />
        ))}

        {/* Map placeholder */}
        <Text style={styles.sectionTitle}>Sơ đồ quán</Text>
        <View style={styles.mapPlaceholder}>
          <Ionicons name="map-outline" size={48} color={Colors.textTertiary} />
          <Text style={styles.mapText}>Sơ đồ quán hiển thị tại đây</Text>
        </View>

        <View style={{ height: Spacing.section }} />
      </ScrollView>

      <View style={styles.bottomBar}>
        <Button title="Đặt chỗ" onPress={() => navigation.navigate('BookingSetup', { clusterId: clusters[0]?.cluster_id })} style={{ flex: 1 }} />
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { padding: Spacing.lg },
  photoRow: { flexDirection: 'row', gap: Spacing.sm, height: 200, marginBottom: Spacing.lg },
  photoMain: { flex: 2, backgroundColor: Colors.surfaceVariant, borderRadius: BorderRadius.lg, justifyContent: 'center', alignItems: 'center' },
  photoSide: { flex: 1, gap: Spacing.sm },
  photoSmall: { flex: 1, backgroundColor: Colors.surfaceVariant, borderRadius: BorderRadius.md, justifyContent: 'center', alignItems: 'center' },
  info: { marginBottom: Spacing.xl, gap: Spacing.sm },
  infoRow: { flexDirection: 'row', alignItems: 'center', gap: Spacing.sm },
  infoText: { fontSize: FontSize.md, color: Colors.text },
  sectionTitle: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text, marginBottom: Spacing.sm, marginTop: Spacing.lg },
  tags: { flexDirection: 'row', flexWrap: 'wrap', gap: Spacing.xs },
  tag: { backgroundColor: Colors.surfaceVariant, paddingHorizontal: Spacing.md, paddingVertical: Spacing.xs, borderRadius: BorderRadius.full },
  tagText: { fontSize: FontSize.sm, color: Colors.textSecondary },
  ruleRow: { flexDirection: 'row', gap: Spacing.sm, marginBottom: Spacing.xs, alignItems: 'center' },
  ruleText: { fontSize: FontSize.sm, color: Colors.textSecondary },
  zoneCard: { backgroundColor: Colors.surface, borderRadius: BorderRadius.md, padding: Spacing.md, marginBottom: Spacing.sm },
  zoneName: { fontSize: FontSize.md, fontWeight: '600', color: Colors.text },
  zoneInfo: { fontSize: FontSize.sm, color: Colors.textSecondary, marginTop: 2 },
  mapPlaceholder: { height: 180, backgroundColor: Colors.surfaceVariant, borderRadius: BorderRadius.lg, justifyContent: 'center', alignItems: 'center' },
  mapText: { fontSize: FontSize.sm, color: Colors.textTertiary, marginTop: Spacing.sm },
  bottomBar: { flexDirection: 'row', padding: Spacing.lg, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border },
});
