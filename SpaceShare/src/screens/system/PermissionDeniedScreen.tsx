import React from 'react';
import { View, Text, StyleSheet, Linking } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Button from '../../components/Button';

// Screen #63: Permission Denied
export default function PermissionDeniedScreen({ navigation, route }: any) {
  const permission = route.params?.permission || 'location';
  const permInfo: Record<string, { icon: string; title: string; desc: string }> = {
    location: {
      icon: 'location',
      title: 'Cần quyền vị trí',
      desc: 'Space Share cần quyền truy cập vị trí để tìm những chỗ ngồi gần bạn nhất.',
    },
    camera: {
      icon: 'camera',
      title: 'Cần quyền camera',
      desc: 'Space Share cần quyền camera để quét mã QR khi check-in.',
    },
    notification: {
      icon: 'notifications',
      title: 'Cần quyền thông báo',
      desc: 'Space Share cần quyền thông báo để nhắc nhở bạn về các booking sắp tới.',
    },
  };

  const info = permInfo[permission] || permInfo.location;

  return (
    <SafeAreaView style={styles.container}>
      <View style={styles.content}>
        <View style={styles.iconWrap}>
          <Ionicons name={info.icon as any} size={60} color={Colors.textMuted} />
          <View style={styles.lockBadge}>
            <Ionicons name="lock-closed" size={20} color="#fff" />
          </View>
        </View>
        <Text style={styles.title}>{info.title}</Text>
        <Text style={styles.desc}>{info.desc}</Text>
      </View>

      <View style={styles.bottomBar}>
        <Button title="Mở Cài đặt" onPress={() => Linking.openSettings()} style={{ flex: 1 }} />
        <Button title="Bỏ qua" variant="ghost" onPress={() => navigation.goBack()} style={{ flex: 1 }} />
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { flex: 1, justifyContent: 'center', alignItems: 'center', padding: Spacing.xl },
  iconWrap: { width: 120, height: 120, borderRadius: 60, backgroundColor: Colors.surface, justifyContent: 'center', alignItems: 'center', marginBottom: Spacing.xl },
  lockBadge: { position: 'absolute', bottom: 4, right: 4, width: 32, height: 32, borderRadius: 16, backgroundColor: Colors.error, justifyContent: 'center', alignItems: 'center' },
  title: { fontSize: FontSize.xl, fontWeight: '700', color: Colors.text, marginBottom: Spacing.sm },
  desc: { fontSize: FontSize.sm, color: Colors.textSecondary, textAlign: 'center', lineHeight: 22 },
  bottomBar: { flexDirection: 'row', padding: Spacing.lg, gap: Spacing.md, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border },
});
