import React, { useState } from 'react';
import { View, Text, StyleSheet, ScrollView, Switch } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Colors, FontSize, Spacing } from '../../constants/theme';
import { ChipGroup } from '../../components/Chip';
import { VibeOptions } from '../../constants/theme';
import Button from '../../components/Button';
import Header from '../../components/Header';

// Screen #15: List Filter
export default function ListFilterScreen({ navigation }: any) {
  const [wifi, setWifi] = useState(false);
  const [quiet, setQuiet] = useState(false);
  const [power, setPower] = useState(false);
  const [group, setGroup] = useState(false);
  const [priv, setPriv] = useState(false);
  const [vibes, setVibes] = useState<string[]>([]);

  const filters = [
    { label: 'Wifi mạnh', value: wifi, set: setWifi },
    { label: 'Yên tĩnh', value: quiet, set: setQuiet },
    { label: 'Ổ điện', value: power, set: setPower },
    { label: 'Phòng nhóm', value: group, set: setGroup },
    { label: 'Riêng tư', value: priv, set: setPriv },
  ];

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Lọc danh sách" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        <Text style={styles.section}>Tiện ích</Text>
        {filters.map(f => (
          <View key={f.label} style={styles.row}>
            <Text style={styles.rowLabel}>{f.label}</Text>
            <Switch value={f.value} onValueChange={f.set} trackColor={{ true: Colors.primary, false: Colors.border }} />
          </View>
        ))}
        <Text style={styles.section}>Vibe</Text>
        <ChipGroup items={VibeOptions} selected={vibes} onToggle={v => setVibes(vibes.includes(v) ? vibes.filter(x => x !== v) : [...vibes, v])} />
      </ScrollView>
      <View style={styles.footer}>
        <Button title="Áp dụng" onPress={() => navigation.goBack()} style={{ flex: 1 }} />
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
  footer: { flexDirection: 'row', padding: Spacing.lg, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border },
});
