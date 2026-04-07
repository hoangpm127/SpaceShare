import React from 'react';
import { View, Text, StyleSheet, ScrollView, TouchableOpacity, FlatList } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import { mockWallet, mockLedger, formatCurrency } from '../../data/mockData';
import Header from '../../components/Header';
import Button from '../../components/Button';

// Screen #55: Wallet Main
export default function WalletMainScreen({ navigation }: any) {
  const recentTx = mockLedger.slice(0, 3);

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Ví Space Share" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        <View style={styles.balanceCard}>
          <Text style={styles.balanceLabel}>Số dư khả dụng</Text>
          <Text style={styles.balance}>{formatCurrency(mockWallet.balance)}</Text>
          <View style={styles.balanceActions}>
            <Button title="Nạp tiền" size="sm" onPress={() => navigation.navigate('WalletTopUp')} />
          </View>
        </View>

        <View style={styles.quickStats}>
          <View style={styles.qStat}>
            <Text style={styles.qStatValue}>{formatCurrency(430000)}</Text>
            <Text style={styles.qStatLabel}>Tháng này</Text>
          </View>
          <View style={styles.divider} />
          <View style={styles.qStat}>
            <Text style={styles.qStatValue}>23</Text>
            <Text style={styles.qStatLabel}>Giao dịch</Text>
          </View>
        </View>

        <View style={styles.sectionHeader}>
          <Text style={styles.sectionTitle}>Giao dịch gần đây</Text>
          <TouchableOpacity onPress={() => navigation.navigate('WalletHistory')}>
            <Text style={styles.seeAll}>Xem tất cả</Text>
          </TouchableOpacity>
        </View>

        {recentTx.map(tx => (
          <TouchableOpacity
            key={tx.ledger_id}
            style={styles.txCard}
            onPress={() => navigation.navigate('WalletTransactionDetail', { transaction: tx })}          >
            <View style={[styles.txIcon, { backgroundColor: tx.amount > 0 ? '#E8F5E9' : '#FFEBEE' }]}>
              <Ionicons
                name={tx.amount > 0 ? 'arrow-down' : 'arrow-up'}
                size={18}
                color={tx.amount > 0 ? '#4caf50' : Colors.error}
              />
            </View>
            <View style={styles.txInfo}>
              <Text style={styles.txTitle}>{tx.description}</Text>
              <Text style={styles.txDate}>{new Date(tx.created_at).toLocaleDateString('vi-VN')}</Text>
            </View>
            <Text style={[styles.txAmount, { color: tx.amount > 0 ? '#4caf50' : Colors.error }]}>
              {tx.amount > 0 ? '+' : ''}{formatCurrency(tx.amount)}
            </Text>
          </TouchableOpacity>
        ))}
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { padding: Spacing.lg, gap: Spacing.lg },
  balanceCard: { backgroundColor: Colors.primary, borderRadius: BorderRadius.xl, padding: Spacing.xl, alignItems: 'center', gap: Spacing.sm },
  balanceLabel: { color: 'rgba(255,255,255,0.8)', fontSize: FontSize.sm },
  balance: { color: '#fff', fontSize: 40, fontWeight: '800' },
  balanceActions: { marginTop: Spacing.md },
  quickStats: { flexDirection: 'row', backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg },
  qStat: { flex: 1, alignItems: 'center', gap: 4 },
  qStatValue: { fontSize: FontSize.lg, fontWeight: '700', color: Colors.text },
  qStatLabel: { fontSize: FontSize.xs, color: Colors.textSecondary },
  divider: { width: 1, backgroundColor: Colors.border },
  sectionHeader: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center' },
  sectionTitle: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text },
  seeAll: { fontSize: FontSize.sm, color: Colors.primary, fontWeight: '600' },
  txCard: { flexDirection: 'row', alignItems: 'center', backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.md },
  txIcon: { width: 40, height: 40, borderRadius: 20, justifyContent: 'center', alignItems: 'center' },
  txInfo: { flex: 1, gap: 2 },
  txTitle: { fontSize: FontSize.sm, fontWeight: '600', color: Colors.text },
  txDate: { fontSize: FontSize.xs, color: Colors.textMuted },
  txAmount: { fontSize: FontSize.md, fontWeight: '700' },
});
