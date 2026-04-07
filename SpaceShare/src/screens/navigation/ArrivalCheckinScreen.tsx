import React, { useState } from 'react';
import { View, Text, StyleSheet, Alert } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Button from '../../components/Button';
import Header from '../../components/Header';

// Screen #28: Arrival Check-in Hint
export default function ArrivalCheckinScreen({ navigation, route }: any) {
  const [checking, setChecking] = useState(false);

  const handleCheckin = () => {
    setChecking(true);
    setTimeout(() => {
      setChecking(false);
      Alert.alert('Check-in thành công!', 'Chúc bạn có phiên làm việc hiệu quả.', [
        { text: 'Bắt đầu phiên', onPress: () => navigation.navigate('Main', { screen: 'SessionTab' }) },
      ]);
    }, 1500);
  };

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Check-in" canGoBack onBack={() => navigation.goBack()} />
      <View style={styles.content}>
        <View style={styles.iconWrap}>
          <Ionicons name="qr-code-outline" size={80} color={Colors.primary} />
        </View>
        <Text style={styles.title}>Quét mã QR để check-in</Text>
        <Text style={styles.desc}>
          Tìm mã QR trên bàn hoặc khu vực check-in. Nếu không thấy, hãy nhờ nhân viên hỗ trợ.
        </Text>

        <View style={styles.options}>
          <OptionRow icon="scan" label="Quét mã QR trên bàn" />
          <OptionRow icon="person" label="Nhờ staff check-in hộ" />
          <OptionRow icon="location" label="Check-in bằng vị trí GPS" />
        </View>
      </View>

      <View style={styles.bottomBar}>
        <Button
          title="Mở camera quét QR"
          onPress={handleCheckin}
          loading={checking}
          style={{ flex: 1 }}
        />
      </View>
    </SafeAreaView>
  );
}

function OptionRow({ icon, label }: { icon: string; label: string }) {
  return (
    <View style={styles.optionRow}>
      <View style={styles.optionIcon}>
        <Ionicons name={icon as any} size={20} color={Colors.primary} />
      </View>
      <Text style={styles.optionLabel}>{label}</Text>
      <Ionicons name="chevron-forward" size={18} color={Colors.textMuted} />
    </View>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { flex: 1, padding: Spacing.xl, alignItems: 'center' },
  iconWrap: { width: 140, height: 140, borderRadius: 70, backgroundColor: Colors.primaryLight, justifyContent: 'center', alignItems: 'center', marginBottom: Spacing.xl },
  title: { fontSize: FontSize.xl, fontWeight: '700', color: Colors.text, marginBottom: Spacing.sm },
  desc: { fontSize: FontSize.sm, color: Colors.textSecondary, textAlign: 'center', lineHeight: 22, marginBottom: Spacing.xl },
  options: { width: '100%', gap: Spacing.md },
  optionRow: { flexDirection: 'row', alignItems: 'center', backgroundColor: Colors.surface, padding: Spacing.lg, borderRadius: BorderRadius.lg, gap: Spacing.md },
  optionIcon: { width: 36, height: 36, borderRadius: 18, backgroundColor: Colors.primaryLight, justifyContent: 'center', alignItems: 'center' },
  optionLabel: { flex: 1, fontSize: FontSize.md, color: Colors.text, fontWeight: '500' },
  bottomBar: { flexDirection: 'row', padding: Spacing.lg, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border },
});
