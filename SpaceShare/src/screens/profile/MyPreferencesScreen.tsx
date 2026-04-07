import React, { useState } from 'react';
import { View, Text, StyleSheet, ScrollView } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Colors, FontSize, Spacing, BorderRadius, VibeOptions, GoalOptions, AmenityOptions } from '../../constants/theme';
import Header from '../../components/Header';
import Button from '../../components/Button';
import { Chip } from '../../components/Chip';

// Screen #47: My Preferences
export default function MyPreferencesScreen({ navigation }: any) {
  const [goals, setGoals] = useState<string[]>([]);
  const [vibes, setVibes] = useState<string[]>([]);
  const [amenities, setAmenities] = useState<string[]>([]);

  const toggle = (arr: string[], setter: Function, val: string) => {
    setter(arr.includes(val) ? arr.filter((x: string) => x !== val) : [...arr, val]);
  };

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Sở thích của tôi" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        <Text style={styles.sectionTitle}>Mục tiêu làm việc</Text>
        <View style={styles.chips}>
          {GoalOptions.map(g => (
            <Chip key={g} label={g} selected={goals.includes(g)} onPress={() => toggle(goals, setGoals, g)} />
          ))}
        </View>

        <Text style={styles.sectionTitle}>Không gian yêu thích</Text>
        <View style={styles.chips}>
          {VibeOptions.map(v => (
            <Chip key={v} label={v} selected={vibes.includes(v)} onPress={() => toggle(vibes, setVibes, v)} />
          ))}
        </View>

        <Text style={styles.sectionTitle}>Tiện ích cần thiết</Text>
        <View style={styles.chips}>
          {AmenityOptions.map(a => (
            <Chip key={a} label={a} selected={amenities.includes(a)} onPress={() => toggle(amenities, setAmenities, a)} />
          ))}
        </View>
      </ScrollView>

      <View style={styles.bottomBar}>
        <Button title="Lưu thay đổi" onPress={() => navigation.goBack()} style={{ flex: 1 }} />
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { padding: Spacing.lg, gap: Spacing.lg },
  sectionTitle: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text },
  chips: { flexDirection: 'row', flexWrap: 'wrap', gap: Spacing.sm },
  bottomBar: { flexDirection: 'row', padding: Spacing.lg, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border },
});
