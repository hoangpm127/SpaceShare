import React from 'react';
import { View, Text, StyleSheet, ScrollView } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Header from '../../components/Header';
import Button from '../../components/Button';

// Screen #42: Notification Detail
export default function NotificationDetailScreen({ navigation, route }: any) {
  const notification = route.params?.notification || {
    notification_id: 'n1',
    type: 'session',
    title: 'Booking đã xác nhận',
    body: 'Booking #B001 tại The Workshop Cafe ngày 15/01/2025 đã được xác nhận. Hãy đến đúng giờ!',
    created_at: '2025-01-14T10:00:00Z',
    read_at: null,
    payload: {},
  };

  const iconMap: Record<string, string> = {
    booking: 'calendar',
    session: 'time',
    promotion: 'gift',
    system: 'settings',
    reminder: 'alarm',
    ai_suggestion: 'sparkles',
    favorite_update: 'heart',
    payment: 'card',
  };

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Chi tiết thông báo" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        <View style={styles.header}>
          <View style={styles.iconCircle}>
            <Ionicons name={(iconMap[notification.type] || 'notifications') as any} size={32} color={Colors.primary} />
          </View>
          <Text style={styles.title}>{notification.title}</Text>
          <Text style={styles.time}>{new Date(notification.created_at).toLocaleString('vi-VN')}</Text>
        </View>

        <View style={styles.messageCard}>
          <Text style={styles.messageText}>{notification.body}</Text>
        </View>

        {notification.type === 'booking' && (
          <Button title="Xem booking" variant="outline" onPress={() => navigation.navigate('SessionTab')} />
        )}
        {notification.type === 'promotion' && (
          <Button title="Xem ưu đãi" variant="outline" onPress={() => navigation.navigate('SearchTab')} />
        )}
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { padding: Spacing.lg, gap: Spacing.xl },
  header: { alignItems: 'center', gap: Spacing.sm },
  iconCircle: { width: 72, height: 72, borderRadius: 36, backgroundColor: Colors.primaryLight, justifyContent: 'center', alignItems: 'center' },
  title: { fontSize: FontSize.lg, fontWeight: '700', color: Colors.text, textAlign: 'center' },
  time: { fontSize: FontSize.xs, color: Colors.textMuted },
  messageCard: { backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg },
  messageText: { fontSize: FontSize.md, color: Colors.text, lineHeight: 24 },
});
