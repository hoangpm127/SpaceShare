import React, { useState } from 'react';
import { View, Text, StyleSheet, FlatList, TouchableOpacity } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius, StatusColors, StatusLabels } from '../../constants/theme';
import { mockBookings, mockSessions } from '../../data/mockData';
import Header from '../../components/Header';
import { Chip } from '../../components/Chip';
import EmptyState from '../../components/EmptyState';

type Tab = 'active' | 'upcoming' | 'past';

// Screen #29: Sessions Hub
export default function SessionsHubScreen({ navigation }: any) {
  const [tab, setTab] = useState<Tab>('active');

  const activeSessions = mockSessions.filter(s => s.status === 'active');
  const upcomingBookings = mockBookings.filter(b => b.status === 'confirmed');
  const pastSessions = mockSessions.filter(s => s.status === 'completed');

  const renderActiveItem = ({ item }: any) => (
    <TouchableOpacity style={styles.card} onPress={() => navigation.navigate('ActiveSession', { sessionId: item.id })}>
      <View style={styles.cardHeader}>
        <View style={[styles.statusBadge, { backgroundColor: StatusColors[item.status] + '20' }]}>
          <View style={[styles.dot, { backgroundColor: StatusColors[item.status] }]} />
          <Text style={[styles.statusText, { color: StatusColors[item.status] }]}>{StatusLabels[item.status]}</Text>
        </View>
        <Text style={styles.duration}>{Math.floor((Date.now() - new Date(item.startTime).getTime()) / 60000)} phút</Text>
      </View>
      <Text style={styles.clusterName}>{item.seatLabel}</Text>
      <Text style={styles.location}>Check-in: {new Date(item.startTime).toLocaleTimeString('vi-VN', { hour: '2-digit', minute: '2-digit' })}</Text>
    </TouchableOpacity>
  );

  const renderUpcomingItem = ({ item }: any) => (
    <TouchableOpacity style={styles.card} onPress={() => navigation.navigate('UpcomingSession', { bookingId: item.id })}>
      <View style={styles.cardHeader}>
        <View style={[styles.statusBadge, { backgroundColor: Colors.primaryLight }]}>
          <Ionicons name="calendar" size={14} color={Colors.primary} />
          <Text style={[styles.statusText, { color: Colors.primary }]}>Sắp tới</Text>
        </View>
        <Text style={styles.duration}>{item.duration} phút</Text>
      </View>
      <Text style={styles.clusterName}>{item.clusterName}</Text>
      <Text style={styles.location}>{new Date(item.date).toLocaleDateString('vi-VN')} • {item.startTime}</Text>
    </TouchableOpacity>
  );

  const renderPastItem = ({ item }: any) => (
    <TouchableOpacity style={styles.card} onPress={() => navigation.navigate('SessionSummary', { sessionId: item.id })}>
      <View style={styles.cardHeader}>
        <View style={[styles.statusBadge, { backgroundColor: '#e8f5e9' }]}>
          <Ionicons name="checkmark-circle" size={14} color="#4caf50" />
          <Text style={[styles.statusText, { color: '#4caf50' }]}>Hoàn thành</Text>
        </View>
        <Text style={styles.duration}>{item.totalCost?.toLocaleString()}đ</Text>
      </View>
      <Text style={styles.clusterName}>{item.seatLabel}</Text>
      <Text style={styles.location}>{new Date(item.startTime).toLocaleDateString('vi-VN')}</Text>
    </TouchableOpacity>
  );

  const tabs: { key: Tab; label: string }[] = [
    { key: 'active', label: 'Đang diễn ra' },
    { key: 'upcoming', label: 'Sắp tới' },
    { key: 'past', label: 'Đã qua' },
  ];

  const data: any[] = tab === 'active' ? activeSessions : tab === 'upcoming' ? upcomingBookings : pastSessions;
  const renderItem = tab === 'active' ? renderActiveItem : tab === 'upcoming' ? renderUpcomingItem : renderPastItem;

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Phiên làm việc" />
      <View style={styles.tabRow}>
        {tabs.map(t => (
          <Chip key={t.key} label={t.label} selected={tab === t.key} onPress={() => setTab(t.key)} />
        ))}
      </View>
      <FlatList
        data={data}
        renderItem={renderItem}
        keyExtractor={(item: any) => item.session_id ?? item.booking_id ?? ''}
        contentContainerStyle={styles.list}
        ListEmptyComponent={<EmptyState icon="layers-outline" title="Chưa có phiên nào" message={tab === 'active' ? 'Bạn chưa có phiên làm việc đang diễn ra.' : tab === 'upcoming' ? 'Chưa có booking nào sắp tới.' : 'Bạn chưa hoàn thành phiên nào.'} />}
      />
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  tabRow: { flexDirection: 'row', paddingHorizontal: Spacing.lg, paddingVertical: Spacing.md, gap: Spacing.sm },
  list: { padding: Spacing.lg, gap: Spacing.md, flexGrow: 1 },
  card: { backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.xs },
  cardHeader: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center' },
  statusBadge: { flexDirection: 'row', alignItems: 'center', gap: 6, paddingHorizontal: 10, paddingVertical: 4, borderRadius: 12 },
  dot: { width: 8, height: 8, borderRadius: 4 },
  statusText: { fontSize: FontSize.xs, fontWeight: '600' },
  duration: { fontSize: FontSize.sm, color: Colors.textSecondary },
  clusterName: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text },
  location: { fontSize: FontSize.sm, color: Colors.textSecondary },
});
