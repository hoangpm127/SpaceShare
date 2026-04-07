import React from 'react';
import { View, Text, StyleSheet, TouchableOpacity } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Button from '../../components/Button';

// Screen #24: Booking Success
export default function BookingSuccessScreen({ navigation, route }: any) {
  const bookingId = route?.params?.bookingId || 'B20260310001';

  return (
    <SafeAreaView style={styles.container}>
      <View style={styles.center}>
        <View style={styles.iconCircle}>
          <Ionicons name="checkmark" size={48} color="#fff" />
        </View>
        <Text style={styles.title}>Đặt chỗ thành công!</Text>
        <Text style={styles.subtitle}>Mã booking của bạn</Text>
        <View style={styles.codeBox}>
          <Text style={styles.code}>{bookingId}</Text>
        </View>

        <View style={styles.infoCard}>
          <InfoRow icon="calendar-outline" label="Ngày" value="10/03/2026" />
          <InfoRow icon="time-outline" label="Giờ" value="14:00 - 16:00" />
          <InfoRow icon="location-outline" label="Địa điểm" value="The Coffee House - Trần Duy Hưng" />
          <InfoRow icon="grid-outline" label="Chỗ ngồi" value="Bàn cá nhân cửa sổ" />
        </View>

        {/* QR placeholder */}
        <View style={styles.qrBox}>
          <Ionicons name="qr-code-outline" size={80} color={Colors.text} />
          <Text style={styles.qrText}>Quét mã khi check-in</Text>
        </View>
      </View>

      <View style={styles.actions}>
        <Button title="Đi tới địa điểm" onPress={() => navigation.navigate('NavigationPreview', { locationId: 'loc1' })} style={{ flex: 1 }} />
        <View style={styles.secondaryRow}>
          <TouchableOpacity style={styles.secondaryBtn}>
            <Ionicons name="calendar-outline" size={18} color={Colors.primary} />
            <Text style={styles.secondaryText}>Thêm lịch</Text>
          </TouchableOpacity>
          <TouchableOpacity style={styles.secondaryBtn}>
            <Ionicons name="share-outline" size={18} color={Colors.primary} />
            <Text style={styles.secondaryText}>Chia sẻ</Text>
          </TouchableOpacity>
        </View>
        <Button title="Về trang chủ" variant="ghost" onPress={() => navigation.popToTop()} />
      </View>
    </SafeAreaView>
  );
}

function InfoRow({ icon, label, value }: { icon: keyof typeof Ionicons.glyphMap; label: string; value: string }) {
  return (
    <View style={styles.infoRow}>
      <Ionicons name={icon} size={18} color={Colors.textSecondary} />
      <Text style={styles.infoLabel}>{label}</Text>
      <Text style={styles.infoValue}>{value}</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  center: { flex: 1, alignItems: 'center', justifyContent: 'center', padding: Spacing.xxl },
  iconCircle: { width: 80, height: 80, borderRadius: 40, backgroundColor: Colors.success, justifyContent: 'center', alignItems: 'center', marginBottom: Spacing.xl },
  title: { fontSize: FontSize.xxl, fontWeight: '800', color: Colors.text, marginBottom: Spacing.sm },
  subtitle: { fontSize: FontSize.sm, color: Colors.textSecondary },
  codeBox: { backgroundColor: Colors.surface, borderRadius: BorderRadius.md, paddingHorizontal: Spacing.xxl, paddingVertical: Spacing.md, marginTop: Spacing.sm, marginBottom: Spacing.xl },
  code: { fontSize: FontSize.lg, fontWeight: '700', color: Colors.primary, letterSpacing: 2 },
  infoCard: { width: '100%', backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.sm },
  infoRow: { flexDirection: 'row', alignItems: 'center', gap: Spacing.sm },
  infoLabel: { fontSize: FontSize.sm, color: Colors.textSecondary, width: 70 },
  infoValue: { flex: 1, fontSize: FontSize.sm, fontWeight: '600', color: Colors.text },
  qrBox: { alignItems: 'center', marginTop: Spacing.xl },
  qrText: { fontSize: FontSize.xs, color: Colors.textSecondary, marginTop: Spacing.sm },
  actions: { padding: Spacing.lg, gap: Spacing.sm },
  secondaryRow: { flexDirection: 'row', gap: Spacing.md, justifyContent: 'center' },
  secondaryBtn: { flexDirection: 'row', alignItems: 'center', gap: Spacing.xs, paddingVertical: Spacing.sm },
  secondaryText: { fontSize: FontSize.sm, color: Colors.primary, fontWeight: '600' },
});
