import React, { useState } from 'react';
import { View, Text, StyleSheet, FlatList, TouchableOpacity } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import { mockSwitchOptions } from '../../data/mockData';
import Button from '../../components/Button';
import Header from '../../components/Header';

// Screen #34: Seat Switch Options
export default function SeatSwitchOptionsScreen({ navigation, route }: any) {
  const [selectedId, setSelectedId] = useState<string | null>(null);

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Chỗ đề xuất" canGoBack onBack={() => navigation.goBack()} />
      <FlatList
        data={mockSwitchOptions}
        keyExtractor={item => item.cluster_id}
        contentContainerStyle={styles.list}
        ListHeaderComponent={
          <Text style={styles.subtitle}>Dựa trên lý do của bạn, đây là những chỗ phù hợp hơn:</Text>
        }
        renderItem={({ item }) => (
          <TouchableOpacity
            style={[styles.card, selectedId === item.cluster_id && styles.cardSelected]}
            onPress={() => setSelectedId(item.cluster_id)}
          >
            <View style={styles.cardRow}>
              <View style={styles.cardInfo}>
                <Text style={styles.cardName}>{item.display_name}</Text>
                <Text style={styles.cardMeta}>{item.vibe_tags?.[0] || ''} • {item.price_per_hour?.toLocaleString()}đ/giờ</Text>
                <View style={styles.amenityRow}>
                  {item.amenity_tags?.map((a: string, i: number) => (
                    <View key={i} style={styles.amenityChip}>
                      <Text style={styles.amenityText}>{a}</Text>
                    </View>
                  ))}
                </View>
              </View>
              <Ionicons
                name={selectedId === item.cluster_id ? 'radio-button-on' : 'radio-button-off'}
                size={22}
                color={selectedId === item.cluster_id ? Colors.primary : Colors.textTertiary}
              />
            </View>
          </TouchableOpacity>
        )}
      />

      <View style={styles.bottomBar}>
        <Button
          title="Chọn chỗ này"
          onPress={() => navigation.navigate('SeatSwitchConfirmation', { seatId: selectedId })}
          disabled={!selectedId}
          style={{ flex: 1 }}
        />
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  list: { padding: Spacing.lg, gap: Spacing.md },
  subtitle: { fontSize: FontSize.sm, color: Colors.textSecondary, marginBottom: Spacing.md, lineHeight: 20 },
  card: { backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, borderWidth: 2, borderColor: 'transparent' },
  cardSelected: { borderColor: Colors.primary, backgroundColor: Colors.primaryLight },
  cardRow: { flexDirection: 'row', alignItems: 'center' },
  cardInfo: { flex: 1, gap: 4 },
  cardName: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text },
  cardMeta: { fontSize: FontSize.sm, color: Colors.textSecondary },
  amenityRow: { flexDirection: 'row', gap: 6, marginTop: 6, flexWrap: 'wrap' },
  amenityChip: { backgroundColor: Colors.background, paddingHorizontal: 8, paddingVertical: 3, borderRadius: 8 },
  amenityText: { fontSize: FontSize.xs, color: Colors.textSecondary },
  bottomBar: { flexDirection: 'row', padding: Spacing.lg, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border },
});
