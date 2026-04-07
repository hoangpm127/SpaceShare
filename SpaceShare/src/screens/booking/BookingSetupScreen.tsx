import React, { useState } from 'react';
import { View, Text, StyleSheet, ScrollView, TouchableOpacity } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import { mockClusters, mockLocations, formatCurrency } from '../../data/mockData';
import Button from '../../components/Button';
import Header from '../../components/Header';

const timeSlots = ['08:00', '09:00', '10:00', '11:00', '13:00', '14:00', '15:00', '16:00', '17:00', '18:00', '19:00', '20:00'];
const durations = [1, 2, 3, 4];

// Screen #21: Booking Setup
export default function BookingSetupScreen({ navigation, route }: any) {
  const clusterId = route?.params?.clusterId || 'cl1';
  const cluster = mockClusters.find(c => c.cluster_id === clusterId) || mockClusters[0];
  const location = mockLocations.find(l => l.location_id === cluster.location_id) || mockLocations[0];
  const [date, setDate] = useState('Hôm nay');
  const [startTime, setStartTime] = useState('14:00');
  const [duration, setDuration] = useState(2);
  const [people, setPeople] = useState(1);
  const total = cluster.price_per_hour * duration;

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Đặt chỗ" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        {/* Summary card */}
        <View style={styles.summaryCard}>
          <Text style={styles.clusterName}>{cluster.display_name}</Text>
          <Text style={styles.locName}>{location.name}</Text>
        </View>

        {/* Date */}
        <Text style={styles.label}>Ngày đặt</Text>
        <View style={styles.dateRow}>
          {['Hôm nay', 'Ngày mai', 'Chọn ngày'].map(d => (
            <TouchableOpacity key={d} style={[styles.dateBtn, date === d && styles.dateBtnActive]}
              onPress={() => setDate(d)}>
              <Text style={[styles.dateBtnText, date === d && styles.dateBtnTextActive]}>{d}</Text>
            </TouchableOpacity>
          ))}
        </View>

        {/* Time */}
        <Text style={styles.label}>Khung giờ bắt đầu</Text>
        <View style={styles.timesRow}>
          {timeSlots.map(t => (
            <TouchableOpacity key={t} style={[styles.timeChip, startTime === t && styles.timeChipActive]}
              onPress={() => setStartTime(t)}>
              <Text style={[styles.timeText, startTime === t && styles.timeTextActive]}>{t}</Text>
            </TouchableOpacity>
          ))}
        </View>

        {/* Duration */}
        <Text style={styles.label}>Thời lượng (giờ)</Text>
        <View style={styles.durRow}>
          {durations.map(d => (
            <TouchableOpacity key={d} style={[styles.durBtn, duration === d && styles.durBtnActive]}
              onPress={() => setDuration(d)}>
              <Text style={[styles.durText, duration === d && styles.durTextActive]}>{d}h</Text>
            </TouchableOpacity>
          ))}
        </View>

        {/* People */}
        <Text style={styles.label}>Số người</Text>
        <View style={styles.peopleRow}>
          <TouchableOpacity style={styles.pmBtn} onPress={() => setPeople(Math.max(1, people - 1))}>
            <Ionicons name="remove" size={20} color={Colors.primary} />
          </TouchableOpacity>
          <Text style={styles.peopleCount}>{people}</Text>
          <TouchableOpacity style={styles.pmBtn} onPress={() => setPeople(people + 1)}>
            <Ionicons name="add" size={20} color={Colors.primary} />
          </TouchableOpacity>
        </View>

        {/* Price estimate */}
        <View style={styles.priceRow}>
          <Text style={styles.priceLabel}>Giá dự kiến</Text>
          <Text style={styles.priceValue}>{formatCurrency(total)}</Text>
        </View>
      </ScrollView>

      <View style={styles.bottomBar}>
        <Button title="Tiếp tục" onPress={() => navigation.navigate('BookingReview', {
          bookingDraft: { cluster_id: clusterId, location_id: cluster.location_id, start_time: startTime, duration, people, total_amount: total }
        })} style={{ flex: 1 }} />
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { padding: Spacing.lg },
  summaryCard: { backgroundColor: Colors.primaryLight, borderRadius: BorderRadius.lg, padding: Spacing.lg, marginBottom: Spacing.xl },
  clusterName: { fontSize: FontSize.lg, fontWeight: '700', color: Colors.primary },
  locName: { fontSize: FontSize.sm, color: Colors.primary, marginTop: 2 },
  label: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text, marginBottom: Spacing.sm, marginTop: Spacing.lg },
  dateRow: { flexDirection: 'row', gap: Spacing.sm },
  dateBtn: { flex: 1, paddingVertical: Spacing.md, borderRadius: BorderRadius.md, borderWidth: 1, borderColor: Colors.border, alignItems: 'center' },
  dateBtnActive: { borderColor: Colors.primary, backgroundColor: Colors.primaryLight },
  dateBtnText: { fontSize: FontSize.sm, color: Colors.textSecondary },
  dateBtnTextActive: { color: Colors.primary, fontWeight: '600' },
  timesRow: { flexDirection: 'row', flexWrap: 'wrap', gap: Spacing.sm },
  timeChip: { paddingHorizontal: Spacing.md, paddingVertical: Spacing.sm, borderRadius: BorderRadius.full, backgroundColor: Colors.surfaceVariant },
  timeChipActive: { backgroundColor: Colors.primary },
  timeText: { fontSize: FontSize.sm, color: Colors.textSecondary },
  timeTextActive: { color: '#fff', fontWeight: '600' },
  durRow: { flexDirection: 'row', gap: Spacing.sm },
  durBtn: { flex: 1, paddingVertical: Spacing.md, borderRadius: BorderRadius.md, borderWidth: 1, borderColor: Colors.border, alignItems: 'center' },
  durBtnActive: { borderColor: Colors.primary, backgroundColor: Colors.primary },
  durText: { fontSize: FontSize.md, fontWeight: '600', color: Colors.textSecondary },
  durTextActive: { color: '#fff' },
  peopleRow: { flexDirection: 'row', alignItems: 'center', gap: Spacing.xl },
  pmBtn: { width: 40, height: 40, borderRadius: 20, borderWidth: 1, borderColor: Colors.primary, justifyContent: 'center', alignItems: 'center' },
  peopleCount: { fontSize: FontSize.xxl, fontWeight: '700', color: Colors.text },
  priceRow: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center', marginTop: Spacing.xxl, paddingTop: Spacing.lg, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border },
  priceLabel: { fontSize: FontSize.md, color: Colors.textSecondary },
  priceValue: { fontSize: FontSize.xl, fontWeight: '800', color: Colors.primary },
  bottomBar: { flexDirection: 'row', padding: Spacing.lg, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border },
});
