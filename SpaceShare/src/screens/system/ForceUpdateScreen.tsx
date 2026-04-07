import React from 'react';
import { View, Text, StyleSheet, Linking, Platform } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Button from '../../components/Button';

// Screen #64: Force Update
export default function ForceUpdateScreen() {
  const storeUrl = Platform.OS === 'ios'
    ? 'https://apps.apple.com/app/space-share/id000000'
    : 'https://play.google.com/store/apps/details?id=com.spaceshare.app';

  return (
    <SafeAreaView style={styles.container}>
      <View style={styles.content}>
        <View style={styles.iconWrap}>
          <Ionicons name="cloud-download" size={64} color={Colors.primary} />
        </View>
        <Text style={styles.title}>Cập nhật bắt buộc</Text>
        <Text style={styles.version}>Phiên bản mới: 2.0.0</Text>
        <Text style={styles.desc}>
          Phiên bản hiện tại của bạn đã cũ. Vui lòng cập nhật để tiếp tục sử dụng Space Share với các tính năng mới và bản vá bảo mật.
        </Text>

        <View style={styles.features}>
          <FeatureRow icon="sparkles" text="Gợi ý AI thông minh hơn" />
          <FeatureRow icon="shield-checkmark" text="Cải thiện bảo mật" />
          <FeatureRow icon="flash" text="Hiệu năng nhanh hơn 50%" />
        </View>
      </View>

      <View style={styles.bottomBar}>
        <Button
          title="Cập nhật ngay"
          onPress={() => Linking.openURL(storeUrl)}
          style={{ flex: 1 }}
        />
      </View>
    </SafeAreaView>
  );
}

function FeatureRow({ icon, text }: { icon: string; text: string }) {
  return (
    <View style={styles.featureRow}>
      <Ionicons name={icon as any} size={18} color={Colors.primary} />
      <Text style={styles.featureText}>{text}</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { flex: 1, justifyContent: 'center', alignItems: 'center', padding: Spacing.xl },
  iconWrap: { width: 120, height: 120, borderRadius: 60, backgroundColor: Colors.primaryLight, justifyContent: 'center', alignItems: 'center', marginBottom: Spacing.xl },
  title: { fontSize: FontSize.xl, fontWeight: '700', color: Colors.text, marginBottom: Spacing.xs },
  version: { fontSize: FontSize.sm, color: Colors.primary, fontWeight: '600', marginBottom: Spacing.md },
  desc: { fontSize: FontSize.sm, color: Colors.textSecondary, textAlign: 'center', lineHeight: 22, marginBottom: Spacing.xl },
  features: { gap: Spacing.md, width: '100%' },
  featureRow: { flexDirection: 'row', alignItems: 'center', gap: Spacing.md, backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg },
  featureText: { fontSize: FontSize.md, color: Colors.text },
  bottomBar: { flexDirection: 'row', padding: Spacing.lg },
});
