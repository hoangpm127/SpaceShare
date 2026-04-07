import React from 'react';
import { View, Text, StyleSheet, ScrollView } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import { mockClusters, formatCurrency } from '../../data/mockData';
import { StatusColors, StatusLabels } from '../../constants/theme';
import Button from '../../components/Button';
import Header from '../../components/Header';
import RatingBar from '../../components/RatingBar';

// Screen #20: Seat Cluster Detail
export default function SeatClusterDetailScreen({ navigation, route }: any) {
  const clusterId = route?.params?.clusterId || 'cl1';
  const cluster = mockClusters.find(c => c.cluster_id === clusterId) || mockClusters[0];
  const statusColor = StatusColors[cluster.status];

  return (
    <SafeAreaView style={styles.container}>
      <Header title={cluster.display_name} canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        {/* Capacity visual */}
        <View style={styles.capacityCard}>
          <Text style={styles.capacityTitle}>Sức chứa</Text>
          <View style={styles.capacityBar}>
            <View style={[styles.capSegment, { flex: cluster.busy_count, backgroundColor: Colors.busy }]} />
            <View style={[styles.capSegment, { flex: cluster.waiting_count, backgroundColor: Colors.warning }]} />
            <View style={[styles.capSegment, { flex: cluster.available_count, backgroundColor: Colors.available }]} />
          </View>
          <View style={styles.capLegend}>
            <Text style={styles.capLegendItem}>● Đang dùng: {cluster.busy_count}</Text>
            <Text style={[styles.capLegendItem, { color: Colors.warning }]}>● Chờ: {cluster.waiting_count}</Text>
            <Text style={[styles.capLegendItem, { color: Colors.available }]}>● Trống: {cluster.available_count}</Text>
          </View>
        </View>

        {/* Suitability */}
        <View style={styles.suitCard}>
          <Ionicons name="sparkles" size={20} color={Colors.primary} />
          <View style={{ flex: 1 }}>
            <Text style={styles.suitTitle}>Độ phù hợp: {cluster.fit_score || 0}%</Text>
            <Text style={styles.suitDesc}>Dựa trên sở thích, lịch sử và vị trí của bạn.</Text>
          </View>
        </View>

        {/* Pricing */}
        <Text style={styles.sectionTitle}>Giá</Text>
        <View style={styles.priceCard}>
          <Text style={styles.priceValue}>{formatCurrency(cluster.price_per_hour)}</Text>
          <Text style={styles.priceUnit}> / giờ</Text>
        </View>

        {/* Amenities */}
        <Text style={styles.sectionTitle}>Tiện ích</Text>
        <View style={styles.tags}>
          {cluster.amenity_tags.map(tag => (
            <View key={tag} style={styles.tag}><Text style={styles.tagText}>{tag}</Text></View>
          ))}
        </View>

        {/* Vibes */}
        <Text style={styles.sectionTitle}>Vibe</Text>
        <View style={styles.tags}>
          {cluster.vibe_tags.map(tag => (
            <View key={tag} style={[styles.tag, { backgroundColor: Colors.primaryLight }]}>
              <Text style={[styles.tagText, { color: Colors.primary }]}>{tag}</Text>
            </View>
          ))}
        </View>

        <View style={{ height: 100 }} />
      </ScrollView>

      <View style={styles.bottomBar}>
        <Button title="Chọn cluster này" onPress={() => navigation.navigate('BookingSetup', { clusterId: cluster.cluster_id })} style={{ flex: 1 }} />
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { padding: Spacing.lg },
  capacityCard: { backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, marginBottom: Spacing.lg },
  capacityTitle: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text, marginBottom: Spacing.md },
  capacityBar: { flexDirection: 'row', height: 12, borderRadius: 6, overflow: 'hidden', gap: 2 },
  capSegment: { borderRadius: 6 },
  capLegend: { flexDirection: 'row', gap: Spacing.lg, marginTop: Spacing.sm },
  capLegendItem: { fontSize: FontSize.xs, color: Colors.busy },
  suitCard: { flexDirection: 'row', backgroundColor: Colors.primaryLight, borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.md, alignItems: 'center', marginBottom: Spacing.lg },
  suitTitle: { fontSize: FontSize.md, fontWeight: '700', color: Colors.primary },
  suitDesc: { fontSize: FontSize.sm, color: Colors.primary, marginTop: 2 },
  sectionTitle: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text, marginBottom: Spacing.sm, marginTop: Spacing.lg },
  priceCard: { flexDirection: 'row', alignItems: 'baseline' },
  priceValue: { fontSize: FontSize.xxl, fontWeight: '800', color: Colors.primary },
  priceUnit: { fontSize: FontSize.md, color: Colors.textSecondary },
  tags: { flexDirection: 'row', flexWrap: 'wrap', gap: Spacing.xs },
  tag: { backgroundColor: Colors.surfaceVariant, paddingHorizontal: Spacing.md, paddingVertical: Spacing.xs, borderRadius: BorderRadius.full },
  tagText: { fontSize: FontSize.sm, color: Colors.textSecondary },
  bottomBar: { flexDirection: 'row', padding: Spacing.lg, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border },
});
