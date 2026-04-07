import React from 'react';
import { View, Text, StyleSheet, TouchableOpacity } from 'react-native';
import { Ionicons } from '@expo/vector-icons';
import { Colors, BorderRadius, FontSize, Spacing, Shadow } from '../constants/theme';
import { SeatCluster } from '../types';
import { StatusColors, StatusLabels } from '../constants/theme';
import { formatCurrency } from '../data/mockData';

interface Props {
  cluster: SeatCluster;
  onPress?: () => void;
  compact?: boolean;
}

export default function SeatClusterCard({ cluster, onPress, compact }: Props) {
  const statusColor = StatusColors[cluster.status] || Colors.textSecondary;

  return (
    <TouchableOpacity
      style={[styles.card, compact && styles.compact]}
      onPress={onPress}
      activeOpacity={0.7}
    >
      <View style={styles.header}>
        <View style={styles.titleRow}>
          <Text style={styles.name} numberOfLines={1}>{cluster.display_name}</Text>
          {cluster.fit_score && (
            <View style={styles.fitBadge}>
              <Text style={styles.fitText}>{cluster.fit_score}%</Text>
            </View>
          )}
        </View>
        <View style={[styles.statusDot, { backgroundColor: statusColor }]} />
      </View>

      <View style={styles.stats}>
        <View style={styles.statItem}>
          <Ionicons name="person-outline" size={14} color={Colors.available} />
          <Text style={[styles.statText, { color: Colors.available }]}>
            {cluster.available_count} trống
          </Text>
        </View>
        <View style={styles.statItem}>
          <Ionicons name="people-outline" size={14} color={Colors.busy} />
          <Text style={[styles.statText, { color: Colors.busy }]}>
            {cluster.busy_count} đang dùng
          </Text>
        </View>
        {cluster.waiting_count > 0 && (
          <View style={styles.statItem}>
            <Ionicons name="time-outline" size={14} color={Colors.warning} />
            <Text style={[styles.statText, { color: Colors.warning }]}>
              {cluster.waiting_count} chờ
            </Text>
          </View>
        )}
      </View>

      <View style={styles.tags}>
        {cluster.amenity_tags.slice(0, 4).map(tag => (
          <View key={tag} style={styles.tag}>
            <Text style={styles.tagText}>{tag}</Text>
          </View>
        ))}
      </View>

      <View style={styles.footer}>
        <Text style={styles.price}>{formatCurrency(cluster.price_per_hour)}/giờ</Text>
        <Text style={[styles.status, { color: statusColor }]}>
          {StatusLabels[cluster.status]}
        </Text>
      </View>
    </TouchableOpacity>
  );
}

const styles = StyleSheet.create({
  card: {
    backgroundColor: Colors.background,
    borderRadius: BorderRadius.lg,
    padding: Spacing.lg,
    ...Shadow.md,
    marginBottom: Spacing.md,
  },
  compact: { padding: Spacing.md },
  header: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginBottom: Spacing.sm,
  },
  titleRow: { flexDirection: 'row', alignItems: 'center', flex: 1, gap: Spacing.sm },
  name: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text, flex: 1 },
  fitBadge: {
    backgroundColor: Colors.primaryLight,
    paddingHorizontal: Spacing.sm,
    paddingVertical: 2,
    borderRadius: BorderRadius.full,
  },
  fitText: { fontSize: FontSize.xs, fontWeight: '700', color: Colors.primary },
  statusDot: { width: 10, height: 10, borderRadius: 5 },
  stats: { flexDirection: 'row', gap: Spacing.lg, marginBottom: Spacing.sm },
  statItem: { flexDirection: 'row', alignItems: 'center', gap: 4 },
  statText: { fontSize: FontSize.sm, fontWeight: '500' },
  tags: { flexDirection: 'row', flexWrap: 'wrap', gap: Spacing.xs, marginBottom: Spacing.sm },
  tag: {
    backgroundColor: Colors.surfaceVariant,
    paddingHorizontal: Spacing.sm,
    paddingVertical: 2,
    borderRadius: BorderRadius.sm,
  },
  tagText: { fontSize: FontSize.xs, color: Colors.textSecondary },
  footer: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center' },
  price: { fontSize: FontSize.md, fontWeight: '700', color: Colors.primary },
  status: { fontSize: FontSize.sm, fontWeight: '600' },
});
