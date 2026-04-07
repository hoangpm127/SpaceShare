import React from 'react';
import { View, Text, StyleSheet, ScrollView } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import { formatCurrency } from '../../data/mockData';
import Header from '../../components/Header';

// Screen #58: Wallet Transaction Detail
export default function WalletTransactionDetailScreen({ navigation, route }: any) {
  const tx = route.params?.transaction || {
    id: 'tx1',
    type: 'payment',
    description: 'Thanh toán phiên tại The Workshop Cafe',
    amount: -97500,
    balanceAfter: 152500,
    createdAt: '2025-01-15T12:15:00Z',
    reference: 'TXN-20250115-001',
  };

  const isCredit = tx.amount > 0;

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Chi tiết giao dịch" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        <View style={styles.heroCard}>
          <View style={[styles.iconCircle, { backgroundColor: isCredit ? '#E8F5E9' : '#FFEBEE' }]}>
            <Ionicons name={isCredit ? 'arrow-down' : 'arrow-up'} size={32} color={isCredit ? '#4caf50' : Colors.error} />
          </View>
          <Text style={[styles.amount, { color: isCredit ? '#4caf50' : Colors.error }]}>
            {isCredit ? '+' : ''}{formatCurrency(tx.amount)}
          </Text>
          <Text style={styles.desc}>{tx.description}</Text>
        </View>

        <View style={styles.detailCard}>
          <DetailRow label="Mã giao dịch" value={tx.reference || tx.id} />
          <DetailRow label="Loại" value={isCredit ? 'Nạp tiền' : 'Thanh toán'} />
          <DetailRow label="Thời gian" value={new Date(tx.createdAt).toLocaleString('vi-VN')} />
          <DetailRow label="Số dư sau GD" value={formatCurrency(tx.balanceAfter || 0)} />
          <DetailRow label="Trạng thái" value="Thành công" />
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
  content: { padding: Spacing.lg, gap: Spacing.xl },
  heroCard: { alignItems: 'center', backgroundColor: Colors.surface, borderRadius: BorderRadius.xl, padding: Spacing.xl, gap: Spacing.sm },
  iconCircle: { width: 72, height: 72, borderRadius: 36, justifyContent: 'center', alignItems: 'center' },
  amount: { fontSize: 32, fontWeight: '800' },
  desc: { fontSize: FontSize.sm, color: Colors.textSecondary, textAlign: 'center' },
  detailCard: { backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.lg },
  row: { flexDirection: 'row', justifyContent: 'space-between' },
  rowLabel: { fontSize: FontSize.sm, color: Colors.textSecondary },
  rowValue: { fontSize: FontSize.sm, fontWeight: '600', color: Colors.text, maxWidth: '60%', textAlign: 'right' },
});
