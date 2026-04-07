import React from 'react';
import { View, Text, StyleSheet, TouchableOpacity } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius, Shadow } from '../../constants/theme';
import { mockLocations } from '../../data/mockData';
import Button from '../../components/Button';
import Header from '../../components/Header';

// Screen #26: Navigation Preview
export default function NavigationPreviewScreen({ navigation, route }: any) {
  const locationId = route?.params?.locationId || 'loc1';
  const loc = mockLocations.find(l => l.location_id === locationId) || mockLocations[0];

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Chỉ đường" canGoBack onBack={() => navigation.goBack()} />

      <View style={styles.mapArea}>
        <Ionicons name="navigate-circle-outline" size={80} color={Colors.primary} />
        <Text style={styles.mapText}>Bản đồ chỉ đường</Text>
      </View>

      <View style={styles.infoCard}>
        <View style={styles.infoHeader}>
          <Ionicons name="location" size={20} color={Colors.primary} />
          <Text style={styles.locName}>{loc.name}</Text>
        </View>
        <Text style={styles.address}>{loc.address}</Text>

        <View style={styles.metaRow}>
          <View style={styles.metaItem}>
            <Ionicons name="walk-outline" size={18} color={Colors.textSecondary} />
            <Text style={styles.metaText}>{loc.eta_minutes} phút đi bộ</Text>
          </View>
          <View style={styles.metaItem}>
            <Ionicons name="resize-outline" size={18} color={Colors.textSecondary} />
            <Text style={styles.metaText}>{loc.distance_km} km</Text>
          </View>
        </View>

        <Text style={styles.entranceTitle}>Lối vào</Text>
        <Text style={styles.entranceDesc}>Cổng chính mặt đường Trần Duy Hưng, tầng 1.</Text>

        <View style={styles.transportRow}>
          {['Đi bộ', 'Xe máy', 'Ô tô', 'Taxi'].map(t => (
            <TouchableOpacity key={t} style={styles.transportBtn}>
              <Text style={styles.transportText}>{t}</Text>
            </TouchableOpacity>
          ))}
        </View>
      </View>

      <View style={styles.bottomBar}>
        <Button title="Mở bản đồ" onPress={() => navigation.navigate('ArrivalGuide', { locationId })} style={{ flex: 1 }} />
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  mapArea: { flex: 1, backgroundColor: Colors.surfaceVariant, justifyContent: 'center', alignItems: 'center' },
  mapText: { fontSize: FontSize.md, color: Colors.textTertiary, marginTop: Spacing.md },
  infoCard: { padding: Spacing.lg, backgroundColor: Colors.background, borderTopLeftRadius: BorderRadius.xl, borderTopRightRadius: BorderRadius.xl, ...Shadow.lg, marginTop: -20 },
  infoHeader: { flexDirection: 'row', alignItems: 'center', gap: Spacing.sm },
  locName: { fontSize: FontSize.lg, fontWeight: '700', color: Colors.text },
  address: { fontSize: FontSize.sm, color: Colors.textSecondary, marginTop: Spacing.xs, marginLeft: 28 },
  metaRow: { flexDirection: 'row', gap: Spacing.xl, marginTop: Spacing.lg },
  metaItem: { flexDirection: 'row', alignItems: 'center', gap: Spacing.xs },
  metaText: { fontSize: FontSize.sm, color: Colors.textSecondary },
  entranceTitle: { fontSize: FontSize.sm, fontWeight: '700', color: Colors.text, marginTop: Spacing.lg },
  entranceDesc: { fontSize: FontSize.sm, color: Colors.textSecondary, marginTop: 4 },
  transportRow: { flexDirection: 'row', gap: Spacing.sm, marginTop: Spacing.lg },
  transportBtn: { flex: 1, paddingVertical: Spacing.sm, borderRadius: BorderRadius.md, backgroundColor: Colors.surfaceVariant, alignItems: 'center' },
  transportText: { fontSize: FontSize.sm, color: Colors.textSecondary },
  bottomBar: { flexDirection: 'row', padding: Spacing.lg, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border },
});
