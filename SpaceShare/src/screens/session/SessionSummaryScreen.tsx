import React from 'react';
import { View, Text, StyleSheet, ScrollView } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import { formatCurrency } from '../../data/mockData';
import Button from '../../components/Button';
import Header from '../../components/Header';
import StatCard from '../../components/StatCard';

// Screen #40: Session Summary
export default function SessionSummaryScreen({ navigation, route }: any) {
  const summary = {
    seat: 'A-03',
    location: 'The Workshop Cafe',
    date: '15/01/2025',
    startTime: '09:30',
    endTime: '12:15',
    duration: '2h 45m',
    cost: 97500,
    rating: 4.5,
    streak: 5,
    totalSessions: 23,
  };

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Tổng kết phiên" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        <View style={styles.heroCard}>
          <Ionicons name="checkmark-circle" size={48} color="#4caf50" />
          <Text style={styles.heroTitle}>Phiên hoàn thành!</Text>
          <Text style={styles.heroSub}>{summary.location}</Text>
        </View>

        <View style={styles.statsRow}>
          <StatCard icon="time-outline" label="Thời lượng" value={summary.duration} />
          <StatCard icon="cash-outline" label="Chi phí" value={formatCurrency(summary.cost)} />
          <StatCard icon="flame-outline" label="Streak" value={`${summary.streak} ngày`} />
        </View>

        <View style={styles.detailCard}>
          <DetailRow label="Vị trí" value={`${summary.seat} • ${summary.location}`} />
          <DetailRow label="Ngày" value={summary.date} />
          <DetailRow label="Thời gian" value={`${summary.startTime} – ${summary.endTime}`} />
          <DetailRow label="Đánh giá" value={`⭐ ${summary.rating}`} />
          <DetailRow label="Tổng phiên" value={`${summary.totalSessions}`} />
        </View>

        <View style={styles.actions}>
          <Button title="Đặt lại chỗ này" variant="outline" onPress={() => navigation.navigate('SearchTab')} />
          <Button title="Về trang chủ" onPress={() => navigation.navigate('Main')} />
        </View>
      </ScrollView>
    </SafeAreaView>
  );
}

function DetailRow({ label, value }: { label: string; value: string }) {
  return (
    <View style={styles.row}>
      <Text style={styles.rowLabel}>{label}</Text>
      <Text style={styles.rowValue}>{value}</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { padding: Spacing.lg, gap: Spacing.lg },
  heroCard: { alignItems: 'center', backgroundColor: Colors.surface, borderRadius: BorderRadius.xl, padding: Spacing.xl, gap: Spacing.sm },
  heroTitle: { fontSize: FontSize.xl, fontWeight: '700', color: Colors.text },
  heroSub: { fontSize: FontSize.sm, color: Colors.textSecondary },
  statsRow: { flexDirection: 'row', gap: Spacing.md },
  detailCard: { backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.lg },
  row: { flexDirection: 'row', justifyContent: 'space-between' },
  rowLabel: { fontSize: FontSize.sm, color: Colors.textSecondary },
  rowValue: { fontSize: FontSize.sm, fontWeight: '600', color: Colors.text },
  actions: { gap: Spacing.md },
});
