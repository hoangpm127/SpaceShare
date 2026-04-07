import React from 'react';
import { View, Text, StyleSheet, ScrollView } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import { formatCurrency } from '../../data/mockData';
import Button from '../../components/Button';
import Header from '../../components/Header';

// Screen #36: Session Checkout
export default function SessionCheckoutScreen({ navigation, route }: any) {
  const sessionData = {
    seat: 'A-03',
    location: 'The Workshop Cafe',
    startTime: '09:30',
    endTime: '12:15',
    duration: '2h 45m',
    baseCost: 82500,
    extraServices: 15000,
    discount: 0,
    total: 97500,
  };

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Thanh toán phiên" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        <View style={styles.summaryCard}>
          <Text style={styles.summaryTitle}>Tóm tắt phiên</Text>
          <SummaryRow label="Vị trí" value={`${sessionData.seat} • ${sessionData.location}`} />
          <SummaryRow label="Thời gian" value={`${sessionData.startTime} – ${sessionData.endTime}`} />
          <SummaryRow label="Tổng thời lượng" value={sessionData.duration} />
        </View>

        <View style={styles.costCard}>
          <Text style={styles.summaryTitle}>Chi phí</Text>
          <CostRow label="Phí chỗ ngồi" value={formatCurrency(sessionData.baseCost)} />
          <CostRow label="Dịch vụ thêm" value={formatCurrency(sessionData.extraServices)} />
          {sessionData.discount > 0 && <CostRow label="Giảm giá" value={`-${formatCurrency(sessionData.discount)}`} color="#4caf50" />}
          <View style={styles.divider} />
          <View style={styles.totalRow}>
            <Text style={styles.totalLabel}>Tổng thanh toán</Text>
            <Text style={styles.totalValue}>{formatCurrency(sessionData.total)}</Text>
          </View>
        </View>

        <View style={styles.paymentMethod}>
          <Ionicons name="wallet" size={20} color={Colors.primary} />
          <Text style={styles.paymentText}>Trừ từ Ví Space Share</Text>
          <Ionicons name="checkmark-circle" size={18} color="#4caf50" />
        </View>
      </ScrollView>

      <View style={styles.bottomBar}>
        <Button title={`Thanh toán ${formatCurrency(sessionData.total)}`} onPress={() => navigation.navigate('PostSessionRating', { sessionId: route.params?.sessionId })} style={{ flex: 1 }} />
      </View>
    </SafeAreaView>
  );
}

function SummaryRow({ label, value }: { label: string; value: string }) {
  return (
    <View style={styles.row}>
      <Text style={styles.rowLabel}>{label}</Text>
      <Text style={styles.rowValue}>{value}</Text>
    </View>
  );
}

function CostRow({ label, value, color }: { label: string; value: string; color?: string }) {
  return (
    <View style={styles.row}>
      <Text style={styles.rowLabel}>{label}</Text>
      <Text style={[styles.rowValue, color ? { color } : null]}>{value}</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { padding: Spacing.lg, gap: Spacing.lg },
  summaryCard: { backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.md },
  summaryTitle: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text, marginBottom: Spacing.xs },
  costCard: { backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.md },
  row: { flexDirection: 'row', justifyContent: 'space-between' },
  rowLabel: { fontSize: FontSize.sm, color: Colors.textSecondary },
  rowValue: { fontSize: FontSize.sm, fontWeight: '600', color: Colors.text },
  divider: { height: StyleSheet.hairlineWidth, backgroundColor: Colors.border },
  totalRow: { flexDirection: 'row', justifyContent: 'space-between', paddingTop: Spacing.sm },
  totalLabel: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text },
  totalValue: { fontSize: FontSize.lg, fontWeight: '700', color: Colors.primary },
  paymentMethod: { flexDirection: 'row', alignItems: 'center', gap: Spacing.md, backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg },
  paymentText: { flex: 1, fontSize: FontSize.md, color: Colors.text },
  bottomBar: { flexDirection: 'row', padding: Spacing.lg, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border },
});
