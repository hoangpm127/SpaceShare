import React from 'react';
import { View, Text, StyleSheet, FlatList } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import { mockReviews } from '../../data/mockData';
import Header from '../../components/Header';
import EmptyState from '../../components/EmptyState';

// Screen #49: My Reviews
export default function MyReviewsScreen({ navigation }: any) {
  return (
    <SafeAreaView style={styles.container}>
      <Header title="Đánh giá của tôi" canGoBack onBack={() => navigation.goBack()} />
      <FlatList
        data={mockReviews}
        keyExtractor={item => item.review_id}
        contentContainerStyle={styles.list}
        renderItem={({ item }) => {
          const avgScore = Math.round((item.wifi_score + item.noise_score + item.seat_score + item.privacy_score) / 4);
          return (
          <View style={styles.card}>
            <View style={styles.cardHeader}>
              <Text style={styles.locationName}>{item.user_name || item.location_id}</Text>
              <View style={styles.ratingBadge}>
                <Ionicons name="star" size={14} color="#FFB300" />
                <Text style={styles.ratingText}>{avgScore}</Text>
              </View>
            </View>
            <Text style={styles.comment} numberOfLines={3}>{item.comment}</Text>
            <Text style={styles.date}>{new Date(item.created_at).toLocaleDateString('vi-VN')}</Text>
          </View>
          );
        }}
        ListEmptyComponent={<EmptyState icon="star-outline" title="Chưa có đánh giá" message="Đánh giá sau mỗi phiên để đóng góp cho cộng đồng." />}
      />
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  list: { padding: Spacing.lg, gap: Spacing.md, flexGrow: 1 },
  card: { backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.sm },
  cardHeader: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center' },
  locationName: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text, flex: 1 },
  ratingBadge: { flexDirection: 'row', alignItems: 'center', gap: 4, backgroundColor: '#FFF8E1', paddingHorizontal: 8, paddingVertical: 3, borderRadius: 10 },
  ratingText: { fontSize: FontSize.sm, fontWeight: '600', color: '#F9A825' },
  comment: { fontSize: FontSize.sm, color: Colors.textSecondary, lineHeight: 20 },
  tags: { flexDirection: 'row', flexWrap: 'wrap', gap: 6 },
  tag: { backgroundColor: Colors.background, paddingHorizontal: 8, paddingVertical: 3, borderRadius: 8 },
  tagText: { fontSize: FontSize.xs, color: Colors.textSecondary },
  date: { fontSize: FontSize.xs, color: Colors.textTertiary },
});
