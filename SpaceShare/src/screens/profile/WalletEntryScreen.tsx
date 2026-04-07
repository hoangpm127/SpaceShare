import React from 'react';
import { View, Text, StyleSheet, ScrollView, TouchableOpacity } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import { mockWallet, formatCurrency } from '../../data/mockData';
import Header from '../../components/Header';
import Button from '../../components/Button';

// Screen #50: Wallet Entry (from Profile)
export default function WalletEntryScreen({ navigation }: any) {
  return (
    <SafeAreaView style={styles.container}>
      <Header title="Ví Space Share" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        <View style={styles.balanceCard}>
          <Ionicons name="wallet" size={40} color="#fff" />
          <Text style={styles.balanceLabel}>Số dư hiện tại</Text>
          <Text style={styles.balanceAmount}>{formatCurrency(mockWallet.balance)}</Text>
        </View>

        <View style={styles.quickActions}>
          <TouchableOpacity style={styles.quickAction} onPress={() => navigation.navigate('WalletTopUp')}>
            <View style={[styles.qaIcon, { backgroundColor: '#E8F5E9' }]}>
              <Ionicons name="add-circle" size={24} color="#4caf50" />
            </View>
            <Text style={styles.qaLabel}>Nạp tiền</Text>
          </TouchableOpacity>
          <TouchableOpacity style={styles.quickAction} onPress={() => navigation.navigate('WalletHistory')}>
            <View style={[styles.qaIcon, { backgroundColor: Colors.primaryLight }]}>
              <Ionicons name="list" size={24} color={Colors.primary} />
            </View>
            <Text style={styles.qaLabel}>Lịch sử</Text>
          </TouchableOpacity>
        </View>

        <Button title="Quản lý ví đầy đủ" variant="outline" onPress={() => navigation.navigate('WalletMain')} />
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { padding: Spacing.lg, gap: Spacing.xl },
  balanceCard: { backgroundColor: Colors.primary, borderRadius: BorderRadius.xl, padding: Spacing.xl, alignItems: 'center', gap: Spacing.sm },
  balanceLabel: { color: 'rgba(255,255,255,0.8)', fontSize: FontSize.sm },
  balanceAmount: { color: '#fff', fontSize: 36, fontWeight: '800' },
  quickActions: { flexDirection: 'row', gap: Spacing.lg, justifyContent: 'center' },
  quickAction: { alignItems: 'center', gap: Spacing.sm },
  qaIcon: { width: 56, height: 56, borderRadius: 28, justifyContent: 'center', alignItems: 'center' },
  qaLabel: { fontSize: FontSize.sm, color: Colors.text, fontWeight: '500' },
});
