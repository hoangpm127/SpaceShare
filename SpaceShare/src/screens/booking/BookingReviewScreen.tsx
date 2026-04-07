import React from 'react';
import { View, Text, StyleSheet, ScrollView } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import { mockClusters, mockLocations, mockWallet, formatCurrency } from '../../data/mockData';
import Button from '../../components/Button';
import Header from '../../components/Header';

// Screen #22: Booking Review
export default function BookingReviewScreen({ navigation, route }: any) {
  const draft = route?.params?.bookingDraft || {};
  const cluster = mockClusters.find(c => c.cluster_id === draft.cluster_id) || mockClusters[0];
  const location = mockLocations.find(l => l.location_id === cluster.location_id) || mockLocations[0];
  const total = draft.total_amount || 50000;

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Xác nhận đặt chỗ" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        {/* Booking summary */}
        <View style={styles.card}>
          <Text style={styles.cardTitle}>Thông tin đặt chỗ</Text>
          <Row label="Cụm chỗ" value={cluster.display_name} />
          <Row label="Địa điểm" value={location.name} />
          <Row label="Ngày" value="Hôm nay - 10/03/2026" />
          <Row label="Giờ" value={`${draft.start_time || '14:00'} - ${draft.duration ? `${parseInt(draft.start_time || '14') + (draft.duration || 2)}:00` : '16:00'}`} />
          <Row label="Thời lượng" value={`${draft.duration || 2} giờ`} />
          <Row label="Số người" value={`${draft.people || 1} người`} />
        </View>

        {/* Cancellation policy */}
        <View style={styles.policyCard}>
          <Ionicons name="information-circle-outline" size={20} color={Colors.primary} />
          <View style={{ flex: 1 }}>
            <Text style={styles.policyTitle}>Chính sách huỷ</Text>
            <Text style={styles.policyDesc}>Huỷ miễn phí trước 30 phút. Sau đó phí huỷ 30% tổng giá trị.</Text>
          </View>
        </View>

        {/* Voucher */}
        <View style={styles.voucherRow}>
          <Ionicons name="pricetag-outline" size={20} color={Colors.secondary} />
          <Text style={styles.voucherText}>Thêm mã giảm giá / voucher</Text>
          <Ionicons name="chevron-forward" size={18} color={Colors.textTertiary} />
        </View>

        {/* Payment summary */}
        <View style={styles.card}>
          <Text style={styles.cardTitle}>Chi tiết thanh toán</Text>
          <Row label={`${formatCurrency(cluster.price_per_hour)} × ${draft.duration || 2} giờ`} value={formatCurrency(total)} />
          <Row label="Giảm giá" value="-0đ" />
          <View style={styles.totalRow}>
            <Text style={styles.totalLabel}>Tổng cộng</Text>
            <Text style={styles.totalValue}>{formatCurrency(total)}</Text>
          </View>
        </View>

        {/* Wallet */}
        <View style={styles.walletRow}>
          <Ionicons name="wallet" size={20} color={Colors.wallet} />
          <Text style={styles.walletText}>Số dư ví: {formatCurrency(mockWallet.balance)}</Text>
        </View>
      </ScrollView>

      <View style={styles.bottomBar}>
        <Button title="Thanh toán" onPress={() => navigation.navigate('PaymentMethod', { amount: total })} style={{ flex: 1 }} />
      </View>
    </SafeAreaView>
  );
}

function Row({ label, value }: { label: string; value: string }) {
  return (
    <View style={styles.row}>
      <Text style={styles.rowLabel}>{label}</Text>
      <Text style={styles.rowValue}>{value}</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.surface },
  content: { padding: Spacing.lg },
  card: { backgroundColor: Colors.background, borderRadius: BorderRadius.lg, padding: Spacing.lg, marginBottom: Spacing.lg },
  cardTitle: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text, marginBottom: Spacing.md },
  row: { flexDirection: 'row', justifyContent: 'space-between', paddingVertical: Spacing.xs },
  rowLabel: { fontSize: FontSize.sm, color: Colors.textSecondary },
  rowValue: { fontSize: FontSize.sm, fontWeight: '600', color: Colors.text },
  totalRow: { flexDirection: 'row', justifyContent: 'space-between', paddingTop: Spacing.md, marginTop: Spacing.sm, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border },
  totalLabel: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text },
  totalValue: { fontSize: FontSize.lg, fontWeight: '800', color: Colors.primary },
  policyCard: { flexDirection: 'row', backgroundColor: Colors.primaryLight, borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.md, marginBottom: Spacing.lg, alignItems: 'center' },
  policyTitle: { fontSize: FontSize.sm, fontWeight: '700', color: Colors.primary },
  policyDesc: { fontSize: FontSize.xs, color: Colors.primary, marginTop: 2 },
  voucherRow: { flexDirection: 'row', alignItems: 'center', backgroundColor: Colors.background, borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.md, marginBottom: Spacing.lg },
  voucherText: { flex: 1, fontSize: FontSize.md, color: Colors.text },
  walletRow: { flexDirection: 'row', alignItems: 'center', gap: Spacing.sm, paddingHorizontal: Spacing.lg },
  walletText: { fontSize: FontSize.sm, color: Colors.textSecondary },
  bottomBar: { flexDirection: 'row', padding: Spacing.lg, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border, backgroundColor: Colors.background },
});
