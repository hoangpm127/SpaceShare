import React from 'react';
import { View, Text, StyleSheet } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Button from '../../components/Button';

// Screen #59: Payment Failure
export default function PaymentFailureScreen({ navigation, route }: any) {
  return (
    <SafeAreaView style={styles.container}>
      <View style={styles.content}>
        <View style={styles.iconWrap}>
          <Ionicons name="close-circle" size={72} color={Colors.error} />
        </View>
        <Text style={styles.title}>Thanh toán thất bại</Text>
        <Text style={styles.desc}>
          Không thể hoàn tất giao dịch. Vui lòng kiểm tra số dư hoặc thử lại với phương thức thanh toán khác.
        </Text>
        <View style={styles.errorCard}>
          <Ionicons name="alert-circle" size={18} color={Colors.error} />
          <Text style={styles.errorText}>Mã lỗi: {route.params?.errorCode || 'PAY_INSUFFICIENT_FUNDS'}</Text>
        </View>
      </View>

      <View style={styles.bottomBar}>
        <Button title="Thử lại" onPress={() => navigation.goBack()} style={{ flex: 1 }} />
        <Button title="Hỗ trợ" variant="outline" onPress={() => navigation.navigate('ContactSupport')} style={{ flex: 1 }} />
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { flex: 1, justifyContent: 'center', alignItems: 'center', padding: Spacing.xl },
  iconWrap: { width: 120, height: 120, borderRadius: 60, backgroundColor: '#FFEBEE', justifyContent: 'center', alignItems: 'center', marginBottom: Spacing.xl },
  title: { fontSize: FontSize.xl, fontWeight: '700', color: Colors.text, marginBottom: Spacing.sm },
  desc: { fontSize: FontSize.sm, color: Colors.textSecondary, textAlign: 'center', lineHeight: 22, marginBottom: Spacing.xl },
  errorCard: { flexDirection: 'row', alignItems: 'center', gap: Spacing.sm, backgroundColor: '#FFEBEE', borderRadius: BorderRadius.lg, padding: Spacing.md },
  errorText: { fontSize: FontSize.xs, color: Colors.error },
  bottomBar: { flexDirection: 'row', padding: Spacing.lg, gap: Spacing.md, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border },
});
