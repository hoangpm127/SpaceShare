import React, { useState } from 'react';
import { View, Text, StyleSheet, FlatList, TouchableOpacity } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius, Shadow } from '../../constants/theme';
import { mockClusters, mockLocations, formatCurrency } from '../../data/mockData';
import SeatClusterCard from '../../components/SeatClusterCard';
import { Chip } from '../../components/Chip';
import Header from '../../components/Header';

const sortOptions = ['Gần nhất', 'Giá thấp', 'Phù hợp nhất', 'Nhiều chỗ'];

// Screen #14: List / Stats Search
export default function ListSearchScreen({ navigation }: any) {
  const [sort, setSort] = useState('Phù hợp nhất');

  const clusters = [...mockClusters].sort((a, b) => {
    if (sort === 'Giá thấp') return a.price_per_hour - b.price_per_hour;
    if (sort === 'Nhiều chỗ') return b.available_count - a.available_count;
    return (b.fit_score || 0) - (a.fit_score || 0);
  });

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Danh sách chỗ ngồi" canGoBack onBack={() => navigation.goBack()}
        rightAction={
          <TouchableOpacity onPress={() => navigation.navigate('ListFilter')}>
            <Ionicons name="options-outline" size={22} color={Colors.primary} />
          </TouchableOpacity>
        }
      />

      {/* Sort chips */}
      <View style={styles.sortRow}>
        {sortOptions.map(s => (
          <Chip key={s} label={s} selected={sort === s} onPress={() => setSort(s)} size="sm" />
        ))}
      </View>

      {/* Stats row */}
      <View style={styles.statsRow}>
        <Text style={styles.statsText}>
          {clusters.reduce((s, c) => s + c.available_count, 0)} chỗ trống • {clusters.length} cụm • trong 3km
        </Text>
      </View>

      <FlatList
        data={clusters}
        keyExtractor={item => item.cluster_id}
        contentContainerStyle={styles.list}
        renderItem={({ item }) => (
          <SeatClusterCard
            cluster={item}
            onPress={() => navigation.navigate('SeatDetail', { clusterId: item.cluster_id })}
          />
        )}
      />
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.surface },
  sortRow: { flexDirection: 'row', gap: Spacing.sm, paddingHorizontal: Spacing.lg, paddingVertical: Spacing.sm },
  statsRow: { paddingHorizontal: Spacing.lg, paddingBottom: Spacing.sm },
  statsText: { fontSize: FontSize.sm, color: Colors.textSecondary },
  list: { paddingHorizontal: Spacing.lg, paddingBottom: Spacing.section },
});
