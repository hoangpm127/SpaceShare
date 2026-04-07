import React from 'react';
import { View, Text, StyleSheet, ScrollView } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Button from '../../components/Button';
import Header from '../../components/Header';

// Screen #35: Seat Switch Confirmation
export default function SeatSwitchConfirmationScreen({ navigation, route }: any) {
  return (
    <SafeAreaView style={styles.container}>
      <Header title="Xác nhận đổi chỗ" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        <View style={styles.fromTo}>
          <View style={styles.seatBox}>
            <Text style={styles.label}>Chỗ hiện tại</Text>
            <Text style={styles.seatName}>A-03</Text>
            <Text style={styles.zone}>Quiet Zone • Tầng 1</Text>
          </View>
          <View style={styles.arrowWrap}>
            <Ionicons name="arrow-forward" size={24} color={Colors.primary} />
          </View>
          <View style={styles.seatBox}>
            <Text style={styles.label}>Chỗ mới</Text>
            <Text style={[styles.seatName, { color: Colors.primary }]}>B-07</Text>
            <Text style={styles.zone}>Focus Zone • Tầng 2</Text>
          </View>
        </View>

        <View style={styles.noteCard}>
          <Ionicons name="information-circle" size={20} color={Colors.secondary} />
          <Text style={styles.noteText}>Bạn có 5 phút để di chuyển đến chỗ mới. Phiên sẽ không bị gián đoạn.</Text>
        </View>

        <View style={styles.infoList}>
          <InfoRow label="Giá chỗ mới" value="Tương đương" />
          <InfoRow label="Phụ thu" value="Không" />
          <InfoRow label="Thời gian còn lại" value="Giữ nguyên" />
        </View>
      </ScrollView>

      <View style={styles.bottomBar}>
        <Button title="Huỷ" variant="outline" onPress={() => navigation.goBack()} style={{ flex: 1 }} />
        <Button title="Xác nhận đổi" onPress={() => navigation.popToTop()} style={{ flex: 1 }} />
      </View>
    </SafeAreaView>
  );
}

function InfoRow({ label, value }: { label: string; value: string }) {
  return (
    <View style={styles.infoRow}>
      <Text style={styles.infoLabel}>{label}</Text>
      <Text style={styles.infoValue}>{value}</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { padding: Spacing.lg, gap: Spacing.xl },
  fromTo: { flexDirection: 'row', alignItems: 'center', gap: Spacing.md },
  seatBox: { flex: 1, backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, alignItems: 'center', gap: 4 },
  label: { fontSize: FontSize.xs, color: Colors.textSecondary },
  seatName: { fontSize: FontSize.xl, fontWeight: '700', color: Colors.text },
  zone: { fontSize: FontSize.xs, color: Colors.textMuted },
  arrowWrap: { width: 40, height: 40, borderRadius: 20, backgroundColor: Colors.primaryLight, justifyContent: 'center', alignItems: 'center' },
  noteCard: { flexDirection: 'row', backgroundColor: '#FFF3E0', borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.md, alignItems: 'center' },
  noteText: { flex: 1, fontSize: FontSize.sm, color: Colors.secondary, lineHeight: 20 },
  infoList: { backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.lg },
  infoRow: { flexDirection: 'row', justifyContent: 'space-between' },
  infoLabel: { fontSize: FontSize.sm, color: Colors.textSecondary },
  infoValue: { fontSize: FontSize.sm, fontWeight: '600', color: Colors.text },
  bottomBar: { flexDirection: 'row', padding: Spacing.lg, gap: Spacing.md, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border },
});
