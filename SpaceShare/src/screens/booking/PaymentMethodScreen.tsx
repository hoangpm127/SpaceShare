import React, { useState } from 'react';
import { View, Text, StyleSheet, TouchableOpacity } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import { mockWallet, formatCurrency } from '../../data/mockData';
import Button from '../../components/Button';
import Header from '../../components/Header';

const methods = [
  { id: 'wallet', icon: 'wallet' as const, label: 'Space Wallet', sub: `Số dư: ${formatCurrency(mockWallet.balance)}` },
  { id: 'card', icon: 'card' as const, label: 'Thẻ ngân hàng', sub: 'Visa/Mastercard/JCB' },
  { id: 'transfer', icon: 'swap-horizontal' as const, label: 'Chuyển khoản', sub: 'QR / Banking' },
  { id: 'corporate', icon: 'business' as const, label: 'Corporate', sub: 'Thanh toán qua công ty' },
];

// Screen #23: Payment Method
export default function PaymentMethodScreen({ navigation, route }: any) {
  const amount = route?.params?.amount || 50000;
  const [selected, setSelected] = useState('wallet');

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Thanh toán" canGoBack onBack={() => navigation.goBack()} />

      <View style={styles.amountCard}>
        <Text style={styles.amountLabel}>Số tiền phải trả</Text>
        <Text style={styles.amountValue}>{formatCurrency(amount)}</Text>
      </View>

      <Text style={styles.sectionTitle}>Chọn phương thức</Text>
      {methods.map(m => (
        <TouchableOpacity
          key={m.id}
          style={[styles.methodRow, selected === m.id && styles.methodSelected]}
          onPress={() => setSelected(m.id)}
        >
          <View style={styles.methodIcon}>
            <Ionicons name={m.icon} size={22} color={selected === m.id ? Colors.primary : Colors.textSecondary} />
          </View>
          <View style={{ flex: 1 }}>
            <Text style={[styles.methodLabel, selected === m.id && { color: Colors.primary }]}>{m.label}</Text>
            <Text style={styles.methodSub}>{m.sub}</Text>
          </View>
          <View style={[styles.radio, selected === m.id && styles.radioActive]}>
            {selected === m.id && <View style={styles.radioInner} />}
          </View>
        </TouchableOpacity>
      ))}

      <View style={{ flex: 1 }} />
      <View style={styles.bottomBar}>
        <Button title="Thanh toán ngay" onPress={() => navigation.navigate('BookingSuccess', { bookingId: 'b_new' })} style={{ flex: 1 }} />
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  amountCard: { alignItems: 'center', paddingVertical: Spacing.xxl, backgroundColor: Colors.primaryLight, marginHorizontal: Spacing.lg, borderRadius: BorderRadius.lg, marginTop: Spacing.lg },
  amountLabel: { fontSize: FontSize.sm, color: Colors.primary },
  amountValue: { fontSize: FontSize.xxxl, fontWeight: '800', color: Colors.primary, marginTop: Spacing.xs },
  sectionTitle: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text, marginHorizontal: Spacing.lg, marginTop: Spacing.xxl, marginBottom: Spacing.md },
  methodRow: { flexDirection: 'row', alignItems: 'center', marginHorizontal: Spacing.lg, padding: Spacing.lg, borderRadius: BorderRadius.lg, borderWidth: 1, borderColor: Colors.border, marginBottom: Spacing.sm, gap: Spacing.md },
  methodSelected: { borderColor: Colors.primary, backgroundColor: Colors.primaryLight },
  methodIcon: { width: 40, height: 40, borderRadius: 20, backgroundColor: Colors.surfaceVariant, justifyContent: 'center', alignItems: 'center' },
  methodLabel: { fontSize: FontSize.md, fontWeight: '600', color: Colors.text },
  methodSub: { fontSize: FontSize.xs, color: Colors.textSecondary, marginTop: 2 },
  radio: { width: 22, height: 22, borderRadius: 11, borderWidth: 2, borderColor: Colors.border, justifyContent: 'center', alignItems: 'center' },
  radioActive: { borderColor: Colors.primary },
  radioInner: { width: 12, height: 12, borderRadius: 6, backgroundColor: Colors.primary },
  bottomBar: { flexDirection: 'row', padding: Spacing.lg, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border },
});
