import React from 'react';
import { View, Text, StyleSheet } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Button from '../../components/Button';

const permissions = [
  { icon: 'location-outline' as const, title: 'Vị trí', desc: 'Tìm chỗ ngồi gần bạn nhất.' },
  { icon: 'notifications-outline' as const, title: 'Thông báo', desc: 'Nhận cập nhật phiên và gợi ý AI.' },
  { icon: 'camera-outline' as const, title: 'Camera', desc: 'Quét QR để check-in nhanh.' },
];

// Screen #3: Permission Intro
export default function PermissionIntroScreen({ navigation }: any) {
  return (
    <SafeAreaView style={styles.container}>
      <Text style={styles.title}>Cấp quyền để trải nghiệm tốt hơn</Text>
      <Text style={styles.subtitle}>Space Share cần một số quyền để hoạt động hiệu quả.</Text>

      <View style={styles.list}>
        {permissions.map((p, i) => (
          <View key={i} style={styles.item}>
            <View style={styles.iconWrap}>
              <Ionicons name={p.icon} size={24} color={Colors.primary} />
            </View>
            <View style={styles.textWrap}>
              <Text style={styles.itemTitle}>{p.title}</Text>
              <Text style={styles.itemDesc}>{p.desc}</Text>
            </View>
          </View>
        ))}
      </View>

      <View style={styles.footer}>
        <Button title="Cho phép" onPress={() => navigation.replace('Login')} size="lg" />
        <Button title="Để sau" onPress={() => navigation.replace('Login')} variant="ghost" />
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background, paddingHorizontal: Spacing.xxl, paddingTop: Spacing.section },
  title: { fontSize: FontSize.xxl, fontWeight: '800', color: Colors.text, marginBottom: Spacing.sm },
  subtitle: { fontSize: FontSize.md, color: Colors.textSecondary, marginBottom: Spacing.xxxl, lineHeight: 22 },
  list: { gap: Spacing.xl },
  item: { flexDirection: 'row', gap: Spacing.lg, alignItems: 'center' },
  iconWrap: {
    width: 48, height: 48, borderRadius: BorderRadius.md,
    backgroundColor: Colors.primaryLight, justifyContent: 'center', alignItems: 'center',
  },
  textWrap: { flex: 1 },
  itemTitle: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text },
  itemDesc: { fontSize: FontSize.sm, color: Colors.textSecondary, marginTop: 2 },
  footer: { position: 'absolute', bottom: 40, left: Spacing.xxl, right: Spacing.xxl, gap: Spacing.sm },
});
