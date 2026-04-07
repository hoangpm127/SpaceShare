import React, { useState } from 'react';
import { View, Text, StyleSheet, ScrollView } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import { formatCurrency } from '../../data/mockData';
import Button from '../../components/Button';
import Header from '../../components/Header';

const EXTEND_OPTIONS = [
  { minutes: 30, label: '30 phút' },
  { minutes: 60, label: '1 giờ' },
  { minutes: 120, label: '2 giờ' },
];

// Screen #32: Extend Session
export default function ExtendSessionScreen({ navigation, route }: any) {
  const [selected, setSelected] = useState(60);
  const pricePerHour = 30000;

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Gia hạn phiên" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        <Text style={styles.sectionTitle}>Chọn thời gian gia hạn</Text>
        <View style={styles.options}>
          {EXTEND_OPTIONS.map(opt => (
            <OptionCard
              key={opt.minutes}
              label={opt.label}
              price={formatCurrency((opt.minutes / 60) * pricePerHour)}
              selected={selected === opt.minutes}
              onPress={() => setSelected(opt.minutes)}
            />
          ))}
        </View>

        <View style={styles.summary}>
          <View style={styles.summaryRow}>
            <Text style={styles.summaryLabel}>Thời gian thêm</Text>
            <Text style={styles.summaryValue}>{EXTEND_OPTIONS.find(o => o.minutes === selected)?.label}</Text>
          </View>
          <View style={styles.summaryRow}>
            <Text style={styles.summaryLabel}>Phí gia hạn</Text>
            <Text style={[styles.summaryValue, { color: Colors.primary }]}>{formatCurrency((selected / 60) * pricePerHour)}</Text>
          </View>
        </View>
      </ScrollView>

      <View style={styles.bottomBar}>
        <Button title="Xác nhận gia hạn" onPress={() => navigation.goBack()} style={{ flex: 1 }} />
      </View>
    </SafeAreaView>
  );
}

function OptionCard({ label, price, selected, onPress }: { label: string; price: string; selected: boolean; onPress: () => void }) {
  return (
    <View style={[styles.optionCard, selected && styles.optionSelected]}>
      <View>
        <Text style={[styles.optionLabel, selected && { color: Colors.primary }]}>{label}</Text>
        <Text style={styles.optionPrice}>{price}</Text>
      </View>
      <Ionicons name={selected ? 'radio-button-on' : 'radio-button-off'} size={22} color={selected ? Colors.primary : Colors.textMuted} />
      <View style={{ position: 'absolute', top: 0, left: 0, right: 0, bottom: 0 }} onTouchEnd={onPress} />
    </View>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { padding: Spacing.lg, gap: Spacing.xl },
  sectionTitle: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text },
  options: { gap: Spacing.md },
  optionCard: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center', backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, borderWidth: 2, borderColor: 'transparent' },
  optionSelected: { borderColor: Colors.primary, backgroundColor: Colors.primaryLight },
  optionLabel: { fontSize: FontSize.md, fontWeight: '600', color: Colors.text },
  optionPrice: { fontSize: FontSize.sm, color: Colors.textSecondary, marginTop: 2 },
  summary: { backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.md },
  summaryRow: { flexDirection: 'row', justifyContent: 'space-between' },
  summaryLabel: { fontSize: FontSize.sm, color: Colors.textSecondary },
  summaryValue: { fontSize: FontSize.md, fontWeight: '600', color: Colors.text },
  bottomBar: { flexDirection: 'row', padding: Spacing.lg, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border },
});
