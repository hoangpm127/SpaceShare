import React, { useState } from 'react';
import { View, Text, StyleSheet, FlatList, TouchableOpacity } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import { mockNotifications } from '../../data/mockData';
import Header from '../../components/Header';
import EmptyState from '../../components/EmptyState';

const NOTIF_ICONS: Record<string, { name: string; bg: string; color: string }> = {
  booking: { name: 'calendar', bg: Colors.primaryLight, color: Colors.primary },
  session: { name: 'time', bg: '#E8F5E9', color: '#4caf50' },
  promotion: { name: 'gift', bg: '#FFF3E0', color: Colors.secondary },
  system: { name: 'settings', bg: '#F3E5F5', color: '#9C27B0' },
  reminder: { name: 'alarm', bg: '#FFF8E1', color: '#F9A825' },
  ai_suggestion: { name: 'sparkles', bg: '#EDE7F6', color: '#7B1FA2' },
  favorite_update: { name: 'heart', bg: '#FCE4EC', color: '#E91E63' },
  payment: { name: 'card', bg: '#E8F5E9', color: '#388E3C' },
};

// Screen #41: Notifications Inbox
export default function NotificationsInboxScreen({ navigation }: any) {
  const [notifications, setNotifications] = useState(mockNotifications);

  const markAllRead = () => {
    setNotifications(prev => prev.map(n => ({ ...n, read_at: new Date().toISOString() })));
  };

  const unreadCount = notifications.filter(n => !n.read_at).length;

  return (
    <SafeAreaView style={styles.container}>
      <Header
        title="Thông báo"
        rightAction={unreadCount > 0 ? (
          <TouchableOpacity onPress={markAllRead}>
            <Text style={styles.markAll}>Đọc hết</Text>
          </TouchableOpacity>
        ) : undefined}
      />
      <FlatList
        data={notifications}
        keyExtractor={item => item.notification_id}
        contentContainerStyle={styles.list}
        renderItem={({ item }) => {
          const iconCfg = NOTIF_ICONS[item.type] || NOTIF_ICONS.system;
          const isUnread = !item.read_at;
          return (
            <TouchableOpacity
              style={[styles.card, isUnread && styles.unread]}
              onPress={() => navigation.navigate('NotificationDetail', { notification: item })}
            >
              <View style={[styles.iconCircle, { backgroundColor: iconCfg.bg }]}>
                <Ionicons name={iconCfg.name as any} size={20} color={iconCfg.color} />
              </View>
              <View style={styles.body}>
                <Text style={[styles.title, isUnread && styles.titleUnread]} numberOfLines={1}>{item.title}</Text>
                <Text style={styles.message} numberOfLines={2}>{item.body}</Text>
                <Text style={styles.time}>{new Date(item.created_at).toLocaleDateString('vi-VN')}</Text>
              </View>
              {isUnread && <View style={styles.dot} />}
            </TouchableOpacity>
          );
        }}
        ListEmptyComponent={<EmptyState icon="notifications-off-outline" title="Chưa có thông báo" message="Các thông báo mới sẽ hiển thị tại đây." />}
      />
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  list: { padding: Spacing.md, gap: Spacing.sm, flexGrow: 1 },
  markAll: { fontSize: FontSize.sm, color: Colors.primary, fontWeight: '600' },
  card: { flexDirection: 'row', alignItems: 'center', backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.md },
  unread: { backgroundColor: Colors.primaryLight },
  iconCircle: { width: 44, height: 44, borderRadius: 22, justifyContent: 'center', alignItems: 'center' },
  body: { flex: 1, gap: 2 },
  title: { fontSize: FontSize.sm, fontWeight: '600', color: Colors.text },
  titleUnread: { fontWeight: '700' },
  message: { fontSize: FontSize.xs, color: Colors.textSecondary, lineHeight: 18 },
  time: { fontSize: FontSize.xs, color: Colors.textMuted, marginTop: 2 },
  dot: { width: 10, height: 10, borderRadius: 5, backgroundColor: Colors.primary },
});
