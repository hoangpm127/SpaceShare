import React, { useState } from 'react';
import { View, Text, StyleSheet, ScrollView, Switch } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Header from '../../components/Header';

// Screen #43: Notification Settings
export default function NotificationSettingsScreen({ navigation }: any) {
  const [settings, setSettings] = useState({
    pushEnabled: true,
    bookingConfirm: true,
    bookingReminder: true,
    sessionStart: true,
    sessionEnd: true,
    promotions: true,
    systemUpdates: false,
    emailEnabled: false,
    weeklyReport: true,
  });

  const toggle = (key: keyof typeof settings) => {
    setSettings(prev => ({ ...prev, [key]: !prev[key] }));
  };

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Cài đặt thông báo" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        <Text style={styles.sectionTitle}>Push Notification</Text>
        <View style={styles.card}>
          <SettingRow label="Bật thông báo đẩy" value={settings.pushEnabled} onToggle={() => toggle('pushEnabled')} />
        </View>

        <Text style={styles.sectionTitle}>Booking & Phiên</Text>
        <View style={styles.card}>
          <SettingRow label="Xác nhận booking" value={settings.bookingConfirm} onToggle={() => toggle('bookingConfirm')} />
          <SettingRow label="Nhắc nhở trước booking" value={settings.bookingReminder} onToggle={() => toggle('bookingReminder')} />
          <SettingRow label="Bắt đầu phiên" value={settings.sessionStart} onToggle={() => toggle('sessionStart')} />
          <SettingRow label="Kết thúc phiên" value={settings.sessionEnd} onToggle={() => toggle('sessionEnd')} />
        </View>

        <Text style={styles.sectionTitle}>Khuyến mãi & Hệ thống</Text>
        <View style={styles.card}>
          <SettingRow label="Ưu đãi & khuyến mãi" value={settings.promotions} onToggle={() => toggle('promotions')} />
          <SettingRow label="Cập nhật hệ thống" value={settings.systemUpdates} onToggle={() => toggle('systemUpdates')} />
        </View>

        <Text style={styles.sectionTitle}>Email</Text>
        <View style={styles.card}>
          <SettingRow label="Nhận email" value={settings.emailEnabled} onToggle={() => toggle('emailEnabled')} />
          <SettingRow label="Báo cáo hàng tuần" value={settings.weeklyReport} onToggle={() => toggle('weeklyReport')} />
        </View>
      </ScrollView>
    </SafeAreaView>
  );
}

function SettingRow({ label, value, onToggle }: { label: string; value: boolean; onToggle: () => void }) {
  return (
    <View style={styles.settingRow}>
      <Text style={styles.settingLabel}>{label}</Text>
      <Switch
        value={value}
        onValueChange={onToggle}
        trackColor={{ false: Colors.border, true: Colors.primary }}
        thumbColor="#fff"
      />
    </View>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { padding: Spacing.lg, gap: Spacing.md },
  sectionTitle: { fontSize: FontSize.sm, fontWeight: '700', color: Colors.textSecondary, textTransform: 'uppercase', marginTop: Spacing.md },
  card: { backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, overflow: 'hidden' },
  settingRow: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center', padding: Spacing.lg, borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: Colors.border },
  settingLabel: { fontSize: FontSize.md, color: Colors.text },
});
