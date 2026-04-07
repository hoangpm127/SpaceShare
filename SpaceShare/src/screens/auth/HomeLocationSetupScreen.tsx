import React, { useState } from 'react';
import { View, Text, StyleSheet, TextInput, TouchableOpacity } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius, Shadow } from '../../constants/theme';
import Button from '../../components/Button';

const presets = ['🏠 Nhà', '🏢 Công ty', '🏫 Trường'];

// Screen #8: Home Location Setup
export default function HomeLocationSetupScreen({ navigation }: any) {
  const [selected, setSelected] = useState<number | null>(null);
  const [address, setAddress] = useState('');

  return (
    <SafeAreaView style={styles.container}>
      <Text style={styles.title}>Vị trí thường dùng</Text>
      <Text style={styles.subtitle}>Giúp tìm chỗ ngồi gần bạn nhanh hơn.</Text>

      <View style={styles.presets}>
        {presets.map((p, i) => (
          <TouchableOpacity
            key={i}
            style={[styles.preset, selected === i && styles.presetSelected]}
            onPress={() => setSelected(i)}
          >
            <Text style={[styles.presetText, selected === i && styles.presetTextSelected]}>{p}</Text>
          </TouchableOpacity>
        ))}
      </View>

      <View style={styles.searchRow}>
        <Ionicons name="search-outline" size={20} color={Colors.textTertiary} />
        <TextInput
          style={styles.input} placeholder="Nhập địa chỉ hoặc tìm trên bản đồ"
          value={address} onChangeText={setAddress}
          placeholderTextColor={Colors.textTertiary}
        />
      </View>

      <View style={styles.mapPlaceholder}>
        <Ionicons name="map-outline" size={48} color={Colors.textTertiary} />
        <Text style={styles.mapText}>Chọn vị trí trên bản đồ</Text>
      </View>

      <View style={{ flex: 1 }} />
      <Button title="Hoàn tất" onPress={() => navigation.replace('Main')} size="lg" />
      <Button title="Bỏ qua" onPress={() => navigation.replace('Main')} variant="ghost" style={{ marginTop: Spacing.sm }} />
      <View style={{ height: Spacing.xxl }} />
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background, paddingHorizontal: Spacing.xxl, paddingTop: Spacing.xxxl },
  title: { fontSize: FontSize.xxl, fontWeight: '800', color: Colors.text, marginBottom: Spacing.sm },
  subtitle: { fontSize: FontSize.md, color: Colors.textSecondary, marginBottom: Spacing.xxl },
  presets: { flexDirection: 'row', gap: Spacing.md, marginBottom: Spacing.xl },
  preset: {
    flex: 1, paddingVertical: Spacing.md, borderRadius: BorderRadius.md,
    borderWidth: 1.5, borderColor: Colors.border, alignItems: 'center',
  },
  presetSelected: { borderColor: Colors.primary, backgroundColor: Colors.primaryLight },
  presetText: { fontSize: FontSize.md, color: Colors.textSecondary },
  presetTextSelected: { color: Colors.primary, fontWeight: '600' },
  searchRow: {
    flexDirection: 'row', alignItems: 'center', borderWidth: 1, borderColor: Colors.border,
    borderRadius: BorderRadius.md, paddingHorizontal: Spacing.md, gap: Spacing.sm, marginBottom: Spacing.lg,
  },
  input: { flex: 1, paddingVertical: Spacing.md, fontSize: FontSize.md, color: Colors.text },
  mapPlaceholder: {
    height: 200, borderRadius: BorderRadius.lg, backgroundColor: Colors.surfaceVariant,
    justifyContent: 'center', alignItems: 'center', ...Shadow.sm,
  },
  mapText: { fontSize: FontSize.sm, color: Colors.textTertiary, marginTop: Spacing.sm },
});
