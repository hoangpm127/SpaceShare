import React, { useState } from 'react';
import { View, Text, StyleSheet, ScrollView, Switch } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import { ChipGroup } from '../../components/Chip';
import { VibeOptions } from '../../constants/theme';
import Button from '../../components/Button';
import Header from '../../components/Header';

// Screen #12: Map Filter Bottom Sheet
export default function MapFilterSheet({ navigation }: any) {
  const [wifi, setWifi] = useState(false);
  const [quiet, setQuiet] = useState(false);
  const [smoking, setSmoking] = useState(false);
  const [open24, setOpen24] = useState(false);
  const [power, setPower] = useState(false);
  const [group, setGroup] = useState(false);
  const [priv, setPriv] = useState(false);
  const [petFriendly, setPetFriendly] = useState(false);
  const [vibes, setVibes] = useState<string[]>([]);
  const [radius, setRadius] = useState(3);

  const toggleArr = (item: string) =>
    setVibes(vibes.includes(item) ? vibes.filter(v => v !== item) : [...vibes, item]);

  const filters = [
    { label: 'Wifi mạnh', value: wifi, set: setWifi },
    { label: 'Yên tĩnh', value: quiet, set: setQuiet },
    { label: 'Hút thuốc', value: smoking, set: setSmoking },
    { label: '24/7', value: open24, set: setOpen24 },
    { label: 'Ổ điện', value: power, set: setPower },
    { label: 'Phòng nhóm', value: group, set: setGroup },
    { label: 'Riêng tư', value: priv, set: setPriv },
    { label: 'Pet-friendly', value: petFriendly, set: setPetFriendly },
  ];

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Bộ lọc nâng cao" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        <Text style={styles.section}>Tiện ích</Text>
        {filters.map(f => (
          <View key={f.label} style={styles.row}>
            <Text style={styles.rowLabel}>{f.label}</Text>
            <Switch
              value={f.value} onValueChange={f.set}
              trackColor={{ true: Colors.primary, false: Colors.border }}
            />
          </View>
        ))}

        <Text style={styles.section}>Vibe</Text>
        <ChipGroup items={VibeOptions} selected={vibes} onToggle={toggleArr} />

        <Text style={styles.section}>Bán kính ({radius} km)</Text>
        <View style={styles.radiusRow}>
          {[1, 2, 3, 5, 10].map(r => (
            <Button
              key={r} title={`${r}km`} size="sm"
              variant={radius === r ? 'primary' : 'outline'}
              onPress={() => setRadius(r)}
            />
          ))}
        </View>
      </ScrollView>
      <View style={styles.footer}>
        <Button title="Đặt lại" variant="outline" onPress={() => {
          filters.forEach(f => f.set(false));
          setVibes([]);
          setRadius(3);
        }} style={{ flex: 1 }} />
        <Button title="Áp dụng lọc" onPress={() => navigation.goBack()} style={{ flex: 2 }} />
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { padding: Spacing.lg },
  section: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text, marginTop: Spacing.xl, marginBottom: Spacing.md },
  row: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center', paddingVertical: Spacing.sm },
  rowLabel: { fontSize: FontSize.md, color: Colors.text },
  radiusRow: { flexDirection: 'row', gap: Spacing.sm },
  footer: { flexDirection: 'row', gap: Spacing.md, padding: Spacing.lg, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border },
});
