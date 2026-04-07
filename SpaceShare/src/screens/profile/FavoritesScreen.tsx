import React from 'react';
import { View, Text, StyleSheet, FlatList, TouchableOpacity, Image } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import { mockFavorites, mockClusters } from '../../data/mockData';
import Header from '../../components/Header';
import EmptyState from '../../components/EmptyState';

// Screen #46: Favorites
export default function FavoritesScreen({ navigation }: any) {
  const favorites = mockFavorites;

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Yêu thích" canGoBack onBack={() => navigation.goBack()} />
      <FlatList
        data={favorites}
        keyExtractor={item => item.favorite_id}
        contentContainerStyle={styles.list}
        renderItem={({ item }) => (
          <TouchableOpacity style={styles.card} onPress={() => navigation.navigate('SeatDetail', { clusterId: item.cluster_id })}>
            <View style={styles.imageWrap}>
              <Ionicons name="location" size={28} color={Colors.primary} />
            </View>
            <View style={styles.info}>
              <Text style={styles.name}>{item.cluster?.display_name || 'Chỗ ngồi'}</Text>
              <Text style={styles.meta}>{item.purpose_tag} • {item.cluster?.available_count || 0} chỗ trống</Text>
            </View>
            <TouchableOpacity>
              <Ionicons name="heart" size={22} color={Colors.error} />
            </TouchableOpacity>
          </TouchableOpacity>
        )}
        ListEmptyComponent={<EmptyState icon="heart-outline" title="Chưa có yêu thích" message="Lưu các chỗ ngồi yêu thích để đặt lại nhanh hơn." />}
      />
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  list: { padding: Spacing.lg, gap: Spacing.md, flexGrow: 1 },
  card: { flexDirection: 'row', alignItems: 'center', backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.md },
  imageWrap: { width: 52, height: 52, borderRadius: 26, backgroundColor: Colors.primaryLight, justifyContent: 'center', alignItems: 'center' },
  info: { flex: 1, gap: 2 },
  name: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text },
  meta: { fontSize: FontSize.sm, color: Colors.textSecondary },
});
