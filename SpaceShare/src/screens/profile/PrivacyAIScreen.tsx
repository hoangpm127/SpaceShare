import React, { useState } from 'react';
import { View, Text, StyleSheet, ScrollView, Switch } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Header from '../../components/Header';

// Screen #53: Privacy & AI
export default function PrivacyAIScreen({ navigation }: any) {
  const [settings, setSettings] = useState({
    aiSuggestions: true,
    locationTracking: true,
    usageAnalytics: true,
    personalizedAds: false,
    shareData: false,
    dataRetention: true,
  });

  const toggle = (key: keyof typeof settings) => {
    setSettings(prev => ({ ...prev, [key]: !prev[key] }));
  };

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Quyền riêng tư & AI" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        <View style={styles.infoCard}>
          <Ionicons name="shield-checkmark" size={24} color={Colors.primary} />
          <Text style={styles.infoText}>
            Dữ liệu của bạn được mã hoá và bảo mật. Bạn có quyền kiểm soát hoàn toàn.
          </Text>
        </View>

        <Text style={styles.sectionTitle}>AI & Gợi ý</Text>
        <View style={styles.card}>
          <SettingRow label="Gợi ý AI thông minh" desc="Cho phép AI phân tích thói quen để gợi ý chỗ phù hợp" value={settings.aiSuggestions} onToggle={() => toggle('aiSuggestions')} />
          <SettingRow label="Theo dõi vị trí" desc="Sử dụng vị trí để tìm nơi gần nhất" value={settings.locationTracking} onToggle={() => toggle('locationTracking')} />
        </View>

        <Text style={styles.sectionTitle}>Dữ liệu</Text>
        <View style={styles.card}>
          <SettingRow label="Phân tích sử dụng" desc="Giúp cải thiện ứng dụng" value={settings.usageAnalytics} onToggle={() => toggle('usageAnalytics')} />
          <SettingRow label="Quảng cáo cá nhân hoá" desc="Hiện quảng cáo phù hợp sở thích" value={settings.personalizedAds} onToggle={() => toggle('personalizedAds')} />
          <SettingRow label="Chia sẻ dữ liệu" desc="Chia sẻ dữ liệu ẩn danh cho nghiên cứu" value={settings.shareData} onToggle={() => toggle('shareData')} />
          <SettingRow label="Lưu trữ lịch sử" desc="Giữ lịch sử phiên làm việc" value={settings.dataRetention} onToggle={() => toggle('dataRetention')} />
        </View>
      </ScrollView>
    </SafeAreaView>
  );
}

function SettingRow({ label, desc, value, onToggle }: { label: string; desc: string; value: boolean; onToggle: () => void }) {
  return (
    <View style={styles.settingRow}>
      <View style={styles.settingInfo}>
        <Text style={styles.settingLabel}>{label}</Text>
        <Text style={styles.settingDesc}>{desc}</Text>
      </View>
      <Switch value={value} onValueChange={onToggle} trackColor={{ false: Colors.border, true: Colors.primary }} thumbColor="#fff" />
    </View>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { padding: Spacing.lg, gap: Spacing.md },
  infoCard: { flexDirection: 'row', alignItems: 'center', gap: Spacing.md, backgroundColor: Colors.primaryLight, borderRadius: BorderRadius.lg, padding: Spacing.lg },
  infoText: { flex: 1, fontSize: FontSize.sm, color: Colors.primary, lineHeight: 20 },
  sectionTitle: { fontSize: FontSize.xs, fontWeight: '700', color: Colors.textMuted, textTransform: 'uppercase', marginTop: Spacing.md },
  card: { backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, overflow: 'hidden' },
  settingRow: { flexDirection: 'row', alignItems: 'center', padding: Spacing.lg, borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: Colors.border },
  settingInfo: { flex: 1, gap: 2 },
  settingLabel: { fontSize: FontSize.md, color: Colors.text, fontWeight: '500' },
  settingDesc: { fontSize: FontSize.xs, color: Colors.textMuted },
});
