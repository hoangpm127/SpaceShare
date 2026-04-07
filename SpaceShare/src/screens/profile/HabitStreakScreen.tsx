import React from 'react';
import { View, Text, StyleSheet, ScrollView } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Header from '../../components/Header';

const STREAK_DATA = {
  current: 5,
  longest: 12,
  thisWeek: [true, true, true, true, true, false, false],
  thisMonth: 18,
  totalSessions: 67,
};

const DAYS = ['T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'CN'];

// Screen #48: Habit Streak
export default function HabitStreakScreen({ navigation }: any) {
  return (
    <SafeAreaView style={styles.container}>
      <Header title="Chuỗi thói quen" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        <View style={styles.heroCard}>
          <Ionicons name="flame" size={56} color="#FF6D00" />
          <Text style={styles.streakNum}>{STREAK_DATA.current}</Text>
          <Text style={styles.streakLabel}>ngày liên tiếp</Text>
        </View>

        <View style={styles.statsRow}>
          <View style={styles.statBox}>
            <Text style={styles.statNum}>{STREAK_DATA.longest}</Text>
            <Text style={styles.statLabel}>Kỷ lục</Text>
          </View>
          <View style={styles.statBox}>
            <Text style={styles.statNum}>{STREAK_DATA.thisMonth}</Text>
            <Text style={styles.statLabel}>Tháng này</Text>
          </View>
          <View style={styles.statBox}>
            <Text style={styles.statNum}>{STREAK_DATA.totalSessions}</Text>
            <Text style={styles.statLabel}>Tổng phiên</Text>
          </View>
        </View>

        <Text style={styles.sectionTitle}>Tuần này</Text>
        <View style={styles.weekRow}>
          {DAYS.map((day, i) => (
            <View key={day} style={styles.dayCol}>
              <View style={[styles.dayCircle, STREAK_DATA.thisWeek[i] ? styles.dayActive : styles.dayInactive]}>
                {STREAK_DATA.thisWeek[i] ? (
                  <Ionicons name="checkmark" size={16} color="#fff" />
                ) : (
                  <Text style={styles.dayInactiveText}>–</Text>
                )}
              </View>
              <Text style={styles.dayLabel}>{day}</Text>
            </View>
          ))}
        </View>

        <View style={styles.motivationCard}>
          <Ionicons name="trophy" size={24} color="#FFB300" />
          <Text style={styles.motivationText}>Còn 7 ngày nữa để phá kỷ lục! Cố lên! 💪</Text>
        </View>
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { padding: Spacing.lg, gap: Spacing.xl },
  heroCard: { alignItems: 'center', backgroundColor: '#FFF3E0', borderRadius: BorderRadius.xl, padding: Spacing.xl, gap: Spacing.xs },
  streakNum: { fontSize: 56, fontWeight: '800', color: '#FF6D00' },
  streakLabel: { fontSize: FontSize.md, color: Colors.textSecondary },
  statsRow: { flexDirection: 'row', gap: Spacing.md },
  statBox: { flex: 1, backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, alignItems: 'center', gap: 4 },
  statNum: { fontSize: FontSize.xl, fontWeight: '700', color: Colors.text },
  statLabel: { fontSize: FontSize.xs, color: Colors.textSecondary },
  sectionTitle: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text },
  weekRow: { flexDirection: 'row', justifyContent: 'space-between' },
  dayCol: { alignItems: 'center', gap: 6 },
  dayCircle: { width: 36, height: 36, borderRadius: 18, justifyContent: 'center', alignItems: 'center' },
  dayActive: { backgroundColor: Colors.primary },
  dayInactive: { backgroundColor: Colors.border },
  dayInactiveText: { color: Colors.textMuted, fontWeight: '600' },
  dayLabel: { fontSize: FontSize.xs, color: Colors.textSecondary },
  motivationCard: { flexDirection: 'row', alignItems: 'center', gap: Spacing.md, backgroundColor: '#FFFDE7', borderRadius: BorderRadius.lg, padding: Spacing.lg },
  motivationText: { flex: 1, fontSize: FontSize.sm, color: Colors.text, lineHeight: 20 },
});
