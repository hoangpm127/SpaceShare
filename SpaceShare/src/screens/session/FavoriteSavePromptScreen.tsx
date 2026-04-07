import React from 'react';
import { View, Text, StyleSheet } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Button from '../../components/Button';

// Screen #39: Favorite Save Prompt
export default function FavoriteSavePromptScreen({ navigation, route }: any) {
  return (
    <SafeAreaView style={styles.container}>
      <View style={styles.content}>
        <View style={styles.iconWrap}>
          <Ionicons name="heart" size={60} color={Colors.error} />
        </View>
        <Text style={styles.title}>Lưu vào yêu thích?</Text>
        <Text style={styles.desc}>
          Bạn có muốn lưu chỗ ngồi này vào danh sách yêu thích để dễ dàng đặt lại lần sau?
        </Text>

        <View style={styles.seatPreview}>
          <View style={styles.previewIcon}>
            <Ionicons name="location" size={24} color={Colors.primary} />
          </View>
          <View>
            <Text style={styles.previewName}>A-03 • The Workshop Cafe</Text>
            <Text style={styles.previewMeta}>Quiet Zone • Tầng 1</Text>
          </View>
        </View>
      </View>

      <View style={styles.bottomBar}>
        <Button title="Bỏ qua" variant="ghost" onPress={() => navigation.navigate('SessionSummary', { sessionId: route.params?.sessionId })} style={{ flex: 1 }} />
        <Button title="Lưu yêu thích" onPress={() => navigation.navigate('SessionSummary', { sessionId: route.params?.sessionId })} style={{ flex: 1 }} />
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { flex: 1, justifyContent: 'center', alignItems: 'center', padding: Spacing.xl },
  iconWrap: { width: 120, height: 120, borderRadius: 60, backgroundColor: '#FFEBEE', justifyContent: 'center', alignItems: 'center', marginBottom: Spacing.xl },
  title: { fontSize: FontSize.xl, fontWeight: '700', color: Colors.text, marginBottom: Spacing.sm },
  desc: { fontSize: FontSize.sm, color: Colors.textSecondary, textAlign: 'center', lineHeight: 22, marginBottom: Spacing.xl },
  seatPreview: { flexDirection: 'row', alignItems: 'center', gap: Spacing.md, backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, width: '100%' },
  previewIcon: { width: 48, height: 48, borderRadius: 24, backgroundColor: Colors.primaryLight, justifyContent: 'center', alignItems: 'center' },
  previewName: { fontSize: FontSize.md, fontWeight: '600', color: Colors.text },
  previewMeta: { fontSize: FontSize.sm, color: Colors.textSecondary },
  bottomBar: { flexDirection: 'row', padding: Spacing.lg, gap: Spacing.md, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border },
});
