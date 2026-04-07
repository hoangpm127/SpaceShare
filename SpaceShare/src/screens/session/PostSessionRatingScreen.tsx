import React, { useState } from 'react';
import { View, Text, StyleSheet, ScrollView, TouchableOpacity } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Button from '../../components/Button';
import Header from '../../components/Header';

const CRITERIA = [
  { key: 'overall', label: 'Tổng thể', icon: 'star' },
  { key: 'noise', label: 'Độ ồn', icon: 'volume-low' },
  { key: 'wifi', label: 'Wifi', icon: 'wifi' },
  { key: 'comfort', label: 'Thoải mái', icon: 'body' },
  { key: 'cleanliness', label: 'Sạch sẽ', icon: 'sparkles' },
];

// Screen #37: Post-Session Rating
export default function PostSessionRatingScreen({ navigation, route }: any) {
  const [ratings, setRatings] = useState<Record<string, number>>({});

  const setRating = (key: string, val: number) => {
    setRatings(prev => ({ ...prev, [key]: val }));
  };

  const allRated = CRITERIA.every(c => ratings[c.key] > 0);

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Đánh giá phiên" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        <Text style={styles.title}>Phiên làm việc của bạn thế nào?</Text>
        <Text style={styles.subtitle}>Đánh giá giúp cải thiện trải nghiệm cho bạn và cộng đồng.</Text>

        {CRITERIA.map(c => (
          <View key={c.key} style={styles.criteriaRow}>
            <View style={styles.criteriaLabel}>
              <Ionicons name={c.icon as any} size={20} color={Colors.textSecondary} />
              <Text style={styles.criteriaText}>{c.label}</Text>
            </View>
            <View style={styles.stars}>
              {[1, 2, 3, 4, 5].map(star => (
                <TouchableOpacity key={star} onPress={() => setRating(c.key, star)}>
                  <Ionicons
                    name={(ratings[c.key] || 0) >= star ? 'star' : 'star-outline'}
                    size={28}
                    color={(ratings[c.key] || 0) >= star ? '#FFB300' : Colors.textMuted}
                  />
                </TouchableOpacity>
              ))}
            </View>
          </View>
        ))}
      </ScrollView>

      <View style={styles.bottomBar}>
        <Button title="Bỏ qua" variant="ghost" onPress={() => navigation.navigate('Main')} style={{ flex: 1 }} />
        <Button
          title="Gửi đánh giá"
          onPress={() => navigation.navigate('DetailedReview', { ratings })}
          disabled={!allRated}
          style={{ flex: 1 }}
        />
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { padding: Spacing.lg, gap: Spacing.lg },
  title: { fontSize: FontSize.xl, fontWeight: '700', color: Colors.text },
  subtitle: { fontSize: FontSize.sm, color: Colors.textSecondary, lineHeight: 20 },
  criteriaRow: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center', backgroundColor: Colors.surface, padding: Spacing.lg, borderRadius: BorderRadius.lg },
  criteriaLabel: { flexDirection: 'row', alignItems: 'center', gap: Spacing.sm },
  criteriaText: { fontSize: FontSize.md, color: Colors.text },
  stars: { flexDirection: 'row', gap: 4 },
  bottomBar: { flexDirection: 'row', padding: Spacing.lg, gap: Spacing.md, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border },
});
