import React, { useState } from 'react';
import { View, Text, StyleSheet, ScrollView, TextInput } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Button from '../../components/Button';
import Header from '../../components/Header';
import { Chip } from '../../components/Chip';

const REASONS = [
  'Quá ồn',
  'Ánh sáng kém',
  'Wifi yếu',
  'Quá nóng / lạnh',
  'Gần nhà vệ sinh',
  'Muốn thay đổi',
  'Khác',
];

// Screen #33: Seat Switch Reason
export default function SeatSwitchReasonScreen({ navigation, route }: any) {
  const [selected, setSelected] = useState<string[]>([]);
  const [note, setNote] = useState('');

  const toggle = (r: string) => {
    setSelected(prev => prev.includes(r) ? prev.filter(x => x !== r) : [...prev, r]);
  };

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Lý do đổi chỗ" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        <Text style={styles.question}>Tại sao bạn muốn đổi chỗ?</Text>
        <Text style={styles.hint}>Chọn 1 hoặc nhiều lý do để chúng tôi gợi ý chỗ phù hợp hơn.</Text>

        <View style={styles.chips}>
          {REASONS.map(r => (
            <Chip key={r} label={r} selected={selected.includes(r)} onPress={() => toggle(r)} />
          ))}
        </View>

        <Text style={styles.label}>Ghi chú thêm (tuỳ chọn)</Text>
        <TextInput
          style={styles.input}
          placeholder="Ví dụ: Muốn chỗ gần cửa sổ hơn..."
          placeholderTextColor={Colors.textMuted}
          multiline
          numberOfLines={3}
          value={note}
          onChangeText={setNote}
        />
      </ScrollView>

      <View style={styles.bottomBar}>
        <Button
          title="Xem chỗ đề xuất"
          onPress={() => navigation.navigate('SeatSwitchOptions', { reasons: selected, note })}
          disabled={selected.length === 0}
          style={{ flex: 1 }}
        />
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { padding: Spacing.lg, gap: Spacing.lg },
  question: { fontSize: FontSize.lg, fontWeight: '700', color: Colors.text },
  hint: { fontSize: FontSize.sm, color: Colors.textSecondary, lineHeight: 20 },
  chips: { flexDirection: 'row', flexWrap: 'wrap', gap: Spacing.sm },
  label: { fontSize: FontSize.sm, fontWeight: '600', color: Colors.text, marginTop: Spacing.md },
  input: { backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, fontSize: FontSize.md, color: Colors.text, minHeight: 80, textAlignVertical: 'top' },
  bottomBar: { flexDirection: 'row', padding: Spacing.lg, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border },
});
