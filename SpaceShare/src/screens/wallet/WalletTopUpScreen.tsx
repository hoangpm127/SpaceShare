import React, { useState } from 'react';
import { View, Text, StyleSheet, ScrollView, TouchableOpacity, TextInput } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import { formatCurrency } from '../../data/mockData';
import Header from '../../components/Header';
import Button from '../../components/Button';

const AMOUNTS = [50000, 100000, 200000, 500000];

const METHODS = [
  { id: 'momo', name: 'MoMo', icon: 'phone-portrait' },
  { id: 'bank', name: 'Chuyển khoản', icon: 'business' },
  { id: 'card', name: 'Thẻ tín dụng', icon: 'card' },
];

// Screen #56: Wallet Top Up
export default function WalletTopUpScreen({ navigation }: any) {
  const [amount, setAmount] = useState(100000);
  const [customAmount, setCustomAmount] = useState('');
  const [method, setMethod] = useState('momo');

  const finalAmount = customAmount ? parseInt(customAmount) || 0 : amount;

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Nạp tiền" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        <Text style={styles.sectionTitle}>Chọn số tiền</Text>
        <View style={styles.amountGrid}>
          {AMOUNTS.map(a => (
            <TouchableOpacity
              key={a}
              style={[styles.amountChip, amount === a && !customAmount && styles.amountActive]}
              onPress={() => { setAmount(a); setCustomAmount(''); }}
            >
              <Text style={[styles.amountText, amount === a && !customAmount && styles.amountTextActive]}>
                {formatCurrency(a)}
              </Text>
            </TouchableOpacity>
          ))}
        </View>

        <TextInput
          style={styles.customInput}
          placeholder="Hoặc nhập số tiền khác..."
          placeholderTextColor={Colors.textMuted}
          keyboardType="numeric"
          value={customAmount}
          onChangeText={setCustomAmount}
        />

        <Text style={styles.sectionTitle}>Phương thức nạp</Text>
        <View style={styles.methods}>
          {METHODS.map(m => (
            <TouchableOpacity
              key={m.id}
              style={[styles.methodCard, method === m.id && styles.methodActive]}
              onPress={() => setMethod(m.id)}
            >
              <Ionicons name={m.icon as any} size={24} color={method === m.id ? Colors.primary : Colors.textSecondary} />
              <Text style={[styles.methodName, method === m.id && { color: Colors.primary }]}>{m.name}</Text>
              <Ionicons name={method === m.id ? 'radio-button-on' : 'radio-button-off'} size={20} color={method === m.id ? Colors.primary : Colors.textMuted} />
            </TouchableOpacity>
          ))}
        </View>
      </ScrollView>

      <View style={styles.bottomBar}>
        <Button
          title={`Nạp ${formatCurrency(finalAmount)}`}
          onPress={() => navigation.goBack()}
          disabled={finalAmount < 10000}
          style={{ flex: 1 }}
        />
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { padding: Spacing.lg, gap: Spacing.lg },
  sectionTitle: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text },
  amountGrid: { flexDirection: 'row', flexWrap: 'wrap', gap: Spacing.md },
  amountChip: { flex: 1, minWidth: '40%', backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, alignItems: 'center', borderWidth: 2, borderColor: 'transparent' },
  amountActive: { borderColor: Colors.primary, backgroundColor: Colors.primaryLight },
  amountText: { fontSize: FontSize.md, fontWeight: '600', color: Colors.text },
  amountTextActive: { color: Colors.primary },
  customInput: { backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, fontSize: FontSize.md, color: Colors.text },
  methods: { gap: Spacing.md },
  methodCard: { flexDirection: 'row', alignItems: 'center', gap: Spacing.md, backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, borderWidth: 2, borderColor: 'transparent' },
  methodActive: { borderColor: Colors.primary, backgroundColor: Colors.primaryLight },
  methodName: { flex: 1, fontSize: FontSize.md, color: Colors.text },
  bottomBar: { flexDirection: 'row', padding: Spacing.lg, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border },
});
