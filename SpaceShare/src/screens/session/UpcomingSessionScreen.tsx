import React from 'react';
import { View, Text, StyleSheet, ScrollView, Alert } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import { mockBookings, formatCurrency } from '../../data/mockData';
import Button from '../../components/Button';
import Header from '../../components/Header';

// Screen #31: Upcoming Session
export default function UpcomingSessionScreen({ navigation, route }: any) {
  const booking = mockBookings.find(b => b.booking_id === route.params?.bookingId) || mockBookings[0];

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Booking sắp tới" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        <View style={styles.hero}>
          <View style={styles.iconCircle}>
            <Ionicons name="calendar" size={40} color={Colors.primary} />
          </View>
          <Text style={styles.clusterName}>{booking.cluster?.display_name || booking.cluster_id}</Text>
          <Text style={styles.locationName}>{booking.location?.name || booking.location_id}</Text>
        </View>

        <View style={styles.detailsCard}>
          <DetailRow icon="calendar-outline" label="Ngày" value={new Date(booking.booking_date).toLocaleDateString('vi-VN')} />
          <DetailRow icon="time-outline" label="Giờ bắt đầu" value={booking.start_time} />
          <DetailRow icon="hourglass-outline" label="Giờ kết thúc" value={booking.end_time || '--'} />
          <DetailRow icon="cash-outline" label="Tổng tiền" value={formatCurrency(booking.total_amount)} />
        </View>

        <View style={styles.actions}>
          <Button title="Bắt đầu điều hướng" onPress={() => navigation.navigate('NavigationPreview', { locationId: 'loc1' })} />
          <Button title="Huỷ booking" variant="danger" onPress={() =>
            Alert.alert('Huỷ booking?', 'Bạn có chắc muốn huỷ booking này?', [
              { text: 'Không', style: 'cancel' },
              { text: 'Huỷ booking', style: 'destructive', onPress: () => navigation.goBack() },
            ])
          } />
        </View>
      </ScrollView>
    </SafeAreaView>
  );
}

function DetailRow({ icon, label, value }: { icon: string; label: string; value: string }) {
  return (
    <View style={styles.detailRow}>
      <Ionicons name={icon as any} size={18} color={Colors.textSecondary} />
      <Text style={styles.detailLabel}>{label}</Text>
      <Text style={styles.detailValue}>{value}</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { padding: Spacing.lg, gap: Spacing.xl },
  hero: { alignItems: 'center', gap: Spacing.sm },
  iconCircle: { width: 80, height: 80, borderRadius: 40, backgroundColor: Colors.primaryLight, justifyContent: 'center', alignItems: 'center' },
  clusterName: { fontSize: FontSize.xl, fontWeight: '700', color: Colors.text },
  locationName: { fontSize: FontSize.sm, color: Colors.textSecondary },
  detailsCard: { backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.lg },
  detailRow: { flexDirection: 'row', alignItems: 'center', gap: Spacing.md },
  detailLabel: { flex: 1, fontSize: FontSize.sm, color: Colors.textSecondary },
  detailValue: { fontSize: FontSize.md, fontWeight: '600', color: Colors.text },
  actions: { gap: Spacing.md },
});
