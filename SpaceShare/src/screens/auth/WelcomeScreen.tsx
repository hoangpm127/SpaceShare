import React, { useState } from 'react';
import { View, Text, StyleSheet, ScrollView, Dimensions } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Colors, FontSize, Spacing } from '../../constants/theme';
import Button from '../../components/Button';

const { width } = Dimensions.get('window');

const slides = [
  { icon: '🔍', title: 'Tìm chỗ ngồi realtime', desc: 'Xem số chỗ trống theo thời gian thực tại hàng trăm địa điểm.' },
  { icon: '📡', title: 'AI gợi ý đúng gu', desc: 'Camera AI đo occupancy, AI gợi ý chỗ phù hợp nhất với bạn.' },
  { icon: '⚡', title: 'Đặt & đổi chỗ mượt', desc: 'Đặt trước hoặc walk-in, đổi chỗ linh hoạt trong phiên.' },
];

// Screen #2: Welcome / Intro
export default function WelcomeScreen({ navigation }: any) {
  const [page, setPage] = useState(0);

  return (
    <SafeAreaView style={styles.container}>
      <ScrollView
        horizontal pagingEnabled showsHorizontalScrollIndicator={false}
        onMomentumScrollEnd={e => setPage(Math.round(e.nativeEvent.contentOffset.x / width))}
      >
        {slides.map((s, i) => (
          <View key={i} style={styles.slide}>
            <Text style={styles.icon}>{s.icon}</Text>
            <Text style={styles.title}>{s.title}</Text>
            <Text style={styles.desc}>{s.desc}</Text>
          </View>
        ))}
      </ScrollView>
      <View style={styles.dots}>
        {slides.map((_, i) => (
          <View key={i} style={[styles.dot, page === i && styles.dotActive]} />
        ))}
      </View>
      <View style={styles.footer}>
        <Button title="Bắt đầu" onPress={() => navigation.replace('PermissionIntro')} size="lg" />
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  slide: { width, justifyContent: 'center', alignItems: 'center', paddingHorizontal: Spacing.xxxl },
  icon: { fontSize: 72, marginBottom: Spacing.xxl },
  title: { fontSize: FontSize.xxl, fontWeight: '800', color: Colors.text, textAlign: 'center', marginBottom: Spacing.md },
  desc: { fontSize: FontSize.md, color: Colors.textSecondary, textAlign: 'center', lineHeight: 24 },
  dots: { flexDirection: 'row', justifyContent: 'center', gap: 8, marginBottom: Spacing.xxl },
  dot: { width: 8, height: 8, borderRadius: 4, backgroundColor: Colors.border },
  dotActive: { backgroundColor: Colors.primary, width: 24 },
  footer: { paddingHorizontal: Spacing.xxl, paddingBottom: Spacing.xxl },
});
