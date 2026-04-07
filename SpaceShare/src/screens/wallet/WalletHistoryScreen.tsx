import React, { useState } from 'react';
import { View, Text, StyleSheet, FlatList, TouchableOpacity } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import { mockLedger, formatCurrency } from '../../data/mockData';
import Header from '../../components/Header';
import { Chip } from '../../components/Chip';

type Filter = 'all' | 'in' | 'out';

// Screen #57: Wallet History
export default function WalletHistoryScreen({ navigation }: any) {
  const [filter, setFilter] = useState<Filter>('all');

  const filtered = filter === 'all' ? mockLedger : filter === 'in' ? mockLedger.filter(t => t.amount > 0) : mockLedger.filter(t => t.amount < 0);

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Lịch sử giao dịch" canGoBack onBack={() => navigation.goBack()} />
      <View style={styles.filterRow}>
        <Chip label="Tất cả" selected={filter === 'all'} onPress={() => setFilter('all')} />
        <Chip label="Nạp vào" selected={filter === 'in'} onPress={() => setFilter('in')} />
        <Chip label="Chi ra" selected={filter === 'out'} onPress={() => setFilter('out')} />
      </View>
      <FlatList
        data={filtered}
        keyExtractor={item => item.ledger_id}
        contentContainerStyle={styles.list}
        renderItem={({ item }) => (
          <TouchableOpacity
            style={styles.card}
            onPress={() => navigation.navigate('WalletTransactionDetail', { transaction: item })}
          >
            <View style={[styles.txIcon, { backgroundColor: item.amount > 0 ? '#E8F5E9' : '#FFEBEE' }]}>
              <Ionicons name={item.amount > 0 ? 'arrow-down' : 'arrow-up'} size={18} color={item.amount > 0 ? '#4caf50' : Colors.error} />
            </View>
            <View style={styles.txInfo}>
              <Text style={styles.txTitle}>{item.description}</Text>
              <Text style={styles.txDate}>{new Date(item.created_at).toLocaleString('vi-VN')}</Text>
            </View>
            <Text style={[styles.txAmount, { color: item.amount > 0 ? '#4caf50' : Colors.error }]}>
              {item.amount > 0 ? '+' : ''}{formatCurrency(item.amount)}
            </Text>
          </TouchableOpacity>
        )}
      />
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  filterRow: { flexDirection: 'row', paddingHorizontal: Spacing.lg, paddingVertical: Spacing.md, gap: Spacing.sm },
  list: { padding: Spacing.lg, gap: Spacing.sm },
  card: { flexDirection: 'row', alignItems: 'center', backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.md },
  txIcon: { width: 40, height: 40, borderRadius: 20, justifyContent: 'center', alignItems: 'center' },
  txInfo: { flex: 1, gap: 2 },
  txTitle: { fontSize: FontSize.sm, fontWeight: '600', color: Colors.text },
  txDate: { fontSize: FontSize.xs, color: Colors.textMuted },
  txAmount: { fontSize: FontSize.md, fontWeight: '700' },
});
