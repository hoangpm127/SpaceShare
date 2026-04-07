import React from 'react';
import { View, Text, StyleSheet } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Button from '../../components/Button';
import Header from '../../components/Header';

// Screen #25: Walk-in QR Start
export default function WalkInQRScreen({ navigation }: any) {
  return (
    <SafeAreaView style={styles.container}>
      <Header title="Walk-in" canGoBack onBack={() => navigation.goBack()} />
      <View style={styles.center}>
        {/* Camera viewfinder placeholder */}
        <View style={styles.viewfinder}>
          <Ionicons name="scan-outline" size={120} color={Colors.primary} />
          <Text style={styles.scanText}>Quét mã QR tại bàn hoặc zone</Text>
        </View>

        <View style={styles.infoCard}>
          <Ionicons name="information-circle-outline" size={20} color={Colors.primary} />
          <Text style={styles.infoText}>Mỗi bàn/zone có một mã QR riêng. Quét để bắt đầu phiên ngay tại chỗ.</Text>
        </View>

        <View style={styles.priceRow}>
          <Text style={styles.priceLabel}>Giá hiện tại</Text>
          <Text style={styles.priceValue}>25.000đ/giờ</Text>
        </View>

        <Button title="Bắt đầu phiên" onPress={() => navigation.navigate('SessionTab', { screen: 'ActiveSession', params: { sessionId: 's1' } })} size="lg" style={styles.startBtn} />
        <Button title="Nhập mã thủ công" variant="outline" onPress={() => {}} style={styles.manualBtn} />
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  center: { flex: 1, alignItems: 'center', justifyContent: 'center', padding: Spacing.xxl },
  viewfinder: { width: 260, height: 260, borderRadius: BorderRadius.xl, borderWidth: 2, borderColor: Colors.primary, borderStyle: 'dashed', justifyContent: 'center', alignItems: 'center', marginBottom: Spacing.xxl, backgroundColor: Colors.surface },
  scanText: { fontSize: FontSize.sm, color: Colors.textSecondary, marginTop: Spacing.md, textAlign: 'center' },
  infoCard: { flexDirection: 'row', backgroundColor: Colors.primaryLight, borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.md, marginBottom: Spacing.xl, alignItems: 'center' },
  infoText: { flex: 1, fontSize: FontSize.sm, color: Colors.primary, lineHeight: 20 },
  priceRow: { flexDirection: 'row', alignItems: 'center', gap: Spacing.md, marginBottom: Spacing.xl },
  priceLabel: { fontSize: FontSize.md, color: Colors.textSecondary },
  priceValue: { fontSize: FontSize.lg, fontWeight: '700', color: Colors.primary },
  startBtn: { width: '100%' },
  manualBtn: { width: '100%', marginTop: Spacing.sm },
});
