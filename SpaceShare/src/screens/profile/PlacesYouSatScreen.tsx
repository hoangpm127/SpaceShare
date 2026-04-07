import React from 'react';
import { View, Text, StyleSheet, FlatList, TouchableOpacity, Image } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Header from '../../components/Header';

const PLACES = [
  { id: '1', name: 'The Workshop Cafe', seat: 'A-03', visits: 12, lastVisit: '15/01/2025', image: 'https://images.unsplash.com/photo-1497366216548-37526070297c?w=200' },
  { id: '2', name: 'Toong Co-working', seat: 'B-12', visits: 8, lastVisit: '10/01/2025', image: 'https://images.unsplash.com/photo-1497366811353-6870744d04b2?w=200' },
  { id: '3', name: 'Dreamy Cafe', seat: 'C-05', visits: 5, lastVisit: '05/01/2025', image: 'https://images.unsplash.com/photo-1554118811-1e0d58224f24?w=200' },
];

// Screen #45: Places You Sat
export default function PlacesYouSatScreen({ navigation }: any) {
  return (
    <SafeAreaView style={styles.container}>
      <Header title="Nơi bạn đã ngồi" canGoBack onBack={() => navigation.goBack()} />
      <FlatList
        data={PLACES}
        keyExtractor={item => item.id}
        contentContainerStyle={styles.list}
        renderItem={({ item }) => (
          <TouchableOpacity style={styles.card} onPress={() => navigation.navigate('SeatDetail', { clusterId: item.id })}>
            <Image source={{ uri: item.image }} style={styles.image} />
            <View style={styles.info}>
              <Text style={styles.name}>{item.name}</Text>
              <Text style={styles.seat}>Chỗ: {item.seat}</Text>
              <View style={styles.meta}>
                <Ionicons name="repeat" size={14} color={Colors.textMuted} />
                <Text style={styles.metaText}>{item.visits} lần</Text>
                <Text style={styles.metaDot}>•</Text>
                <Text style={styles.metaText}>Lần cuối: {item.lastVisit}</Text>
              </View>
            </View>
            <Ionicons name="chevron-forward" size={18} color={Colors.textMuted} />
          </TouchableOpacity>
        )}
      />
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  list: { padding: Spacing.lg, gap: Spacing.md },
  card: { flexDirection: 'row', alignItems: 'center', backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.md, gap: Spacing.md },
  image: { width: 60, height: 60, borderRadius: BorderRadius.md, backgroundColor: Colors.border },
  info: { flex: 1, gap: 2 },
  name: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text },
  seat: { fontSize: FontSize.sm, color: Colors.primary },
  meta: { flexDirection: 'row', alignItems: 'center', gap: 4, marginTop: 2 },
  metaText: { fontSize: FontSize.xs, color: Colors.textMuted },
  metaDot: { color: Colors.textMuted },
});
