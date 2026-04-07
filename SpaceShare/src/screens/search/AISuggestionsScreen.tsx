import React from 'react';
import { View, Text, StyleSheet, ScrollView } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing } from '../../constants/theme';
import { mockClusters } from '../../data/mockData';
import SeatClusterCard from '../../components/SeatClusterCard';
import Header from '../../components/Header';

const sections = [
  { title: '🎯 Phù hợp nhất', filter: (c: any) => (c.fit_score || 0) >= 85 },
  { title: '📍 Gần nhất', filter: (_: any, i: number) => i < 3 },
  { title: '💰 Giá tốt nhất', filter: (c: any) => c.price_per_hour <= 25000 },
  { title: '✨ Đúng gu nhất', filter: (c: any) => c.vibe_tags.includes('Yên tĩnh') },
];

// Screen #16: AI Suggestions
export default function AISuggestionsScreen({ navigation }: any) {
  return (
    <SafeAreaView style={styles.container}>
      <Header title="Gợi ý AI cho bạn" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        <View style={styles.aiBanner}>
          <Ionicons name="sparkles" size={24} color={Colors.primary} />
          <Text style={styles.aiText}>AI đã phân tích sở thích, vị trí và lịch sử của bạn để gợi ý những chỗ ngồi phù hợp nhất.</Text>
        </View>

        {sections.map(section => {
          const filtered = mockClusters.filter(section.filter);
          if (filtered.length === 0) return null;
          return (
            <View key={section.title}>
              <Text style={styles.sectionTitle}>{section.title}</Text>
              {filtered.map(c => (
                <SeatClusterCard
                  key={c.cluster_id} cluster={c}
                  onPress={() => navigation.navigate('SeatDetail', { clusterId: c.cluster_id })}
                />
              ))}
            </View>
          );
        })}
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.surface },
  content: { padding: Spacing.lg },
  aiBanner: {
    flexDirection: 'row', backgroundColor: Colors.primaryLight, borderRadius: 12,
    padding: Spacing.lg, gap: Spacing.md, alignItems: 'center', marginBottom: Spacing.xl,
  },
  aiText: { flex: 1, fontSize: FontSize.sm, color: Colors.primary, lineHeight: 20 },
  sectionTitle: { fontSize: FontSize.lg, fontWeight: '700', color: Colors.text, marginBottom: Spacing.md, marginTop: Spacing.md },
});
