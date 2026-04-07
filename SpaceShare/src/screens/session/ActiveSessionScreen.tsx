import React, { useState, useEffect, useRef } from 'react';
import { View, Text, StyleSheet, ScrollView, Alert } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import { mockSessions } from '../../data/mockData';
import Button from '../../components/Button';
import Header from '../../components/Header';

// Screen #30: Active Session
export default function ActiveSessionScreen({ navigation, route }: any) {
  const session = mockSessions[0];
  const [elapsed, setElapsed] = useState(0);

  const intervalRef = useRef<ReturnType<typeof setInterval> | null>(null);
  useEffect(() => {
    const start = new Date(session.checkin_at).getTime();
    intervalRef.current = setInterval(() => setElapsed(Math.floor((Date.now() - start) / 1000)), 1000);
    return () => { if (intervalRef.current) clearInterval(intervalRef.current); };
  }, []);

  const hours = Math.floor(elapsed / 3600);
  const mins = Math.floor((elapsed % 3600) / 60);
  const secs = elapsed % 60;
  const pad = (n: number) => n.toString().padStart(2, '0');

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Phiên đang diễn ra" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        <View style={styles.timerCard}>
          <Text style={styles.timerLabel}>Thời gian đã ngồi</Text>
          <Text style={styles.timer}>{pad(hours)}:{pad(mins)}:{pad(secs)}</Text>
          <View style={styles.timerMeta}>
            <Text style={styles.metaText}>Bắt đầu: {new Date(session.checkin_at).toLocaleTimeString('vi-VN', { hour: '2-digit', minute: '2-digit' })}</Text>
            <Text style={styles.metaDot}>•</Text>
            <Text style={styles.metaText}>Chi phí: ~{((elapsed / 3600) * 30000).toFixed(0).replace(/\B(?=(\d{3})+(?!\d))/g, ',')}đ</Text>
          </View>
        </View>

        <View style={styles.seatInfo}>
          <Text style={styles.sectionTitle}>Vị trí hiện tại</Text>
          <View style={styles.infoRow}>
            <Ionicons name="location" size={18} color={Colors.primary} />
            <Text style={styles.infoText}>{session.cluster?.display_name || session.current_cluster_id}</Text>
          </View>
        </View>

        <View style={styles.actions}>
          <Button title="Gia hạn thêm" variant="outline" onPress={() => navigation.navigate('ExtendSession', { sessionId: session.session_id })} />
          <Button title="Đổi chỗ" variant="outline" onPress={() => navigation.navigate('SeatSwitchReason', { sessionId: session.session_id })} />
          <Button title="Kết thúc phiên" variant="danger" onPress={() =>
            Alert.alert('Kết thúc phiên?', 'Bạn có chắc muốn kết thúc phiên này?', [
              { text: 'Huỷ', style: 'cancel' },
              { text: 'Kết thúc', style: 'destructive', onPress: () => navigation.navigate('SessionCheckout', { sessionId: session.session_id }) },
            ])
          } />
        </View>
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { padding: Spacing.lg, gap: Spacing.xl },
  timerCard: { backgroundColor: Colors.primary, borderRadius: BorderRadius.xl, padding: Spacing.xl, alignItems: 'center' },
  timerLabel: { color: 'rgba(255,255,255,0.8)', fontSize: FontSize.sm, marginBottom: Spacing.sm },
  timer: { color: '#fff', fontSize: 48, fontWeight: '700', fontVariant: ['tabular-nums'] },
  timerMeta: { flexDirection: 'row', marginTop: Spacing.md, gap: Spacing.sm },
  metaText: { color: 'rgba(255,255,255,0.7)', fontSize: FontSize.xs },
  metaDot: { color: 'rgba(255,255,255,0.5)' },
  seatInfo: { gap: Spacing.md },
  sectionTitle: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text },
  infoRow: { flexDirection: 'row', alignItems: 'center', gap: Spacing.sm, backgroundColor: Colors.surface, padding: Spacing.lg, borderRadius: BorderRadius.lg },
  infoText: { fontSize: FontSize.md, color: Colors.text },
  actions: { gap: Spacing.md },
});
