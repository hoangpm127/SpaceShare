import React, { useState } from 'react';
import { View, Text, StyleSheet, ScrollView } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Colors, FontSize, Spacing } from '../../constants/theme';
import Button from '../../components/Button';
import { ChipGroup } from '../../components/Chip';
import { GoalOptions, AmenityOptions, VibeOptions } from '../../constants/theme';

// Screen #7: Preference Onboarding
export default function PreferenceOnboardingScreen({ navigation }: any) {
  const [goals, setGoals] = useState<string[]>([]);
  const [amenities, setAmenities] = useState<string[]>([]);
  const [vibes, setVibes] = useState<string[]>([]);

  const toggle = (arr: string[], setter: (v: string[]) => void, item: string) => {
    setter(arr.includes(item) ? arr.filter(a => a !== item) : [...arr, item]);
  };

  return (
    <SafeAreaView style={styles.container}>
      <ScrollView showsVerticalScrollIndicator={false}>
        <Text style={styles.title}>Sở thích ngồi của bạn</Text>
        <Text style={styles.subtitle}>Giúp AI gợi ý chỗ phù hợp nhất.</Text>

        <Text style={styles.section}>Mục tiêu khi đến quán</Text>
        <ChipGroup items={GoalOptions} selected={goals} onToggle={i => toggle(goals, setGoals, i)} />

        <Text style={styles.section}>Tiện ích quan trọng</Text>
        <ChipGroup items={AmenityOptions} selected={amenities} onToggle={i => toggle(amenities, setAmenities, i)} />

        <Text style={styles.section}>Vibe yêu thích</Text>
        <ChipGroup items={VibeOptions} selected={vibes} onToggle={i => toggle(vibes, setVibes, i)} />

        <View style={{ height: Spacing.xxl }} />
      </ScrollView>
      <View style={styles.footer}>
        <Button
          title="Lưu sở thích"
          onPress={() => navigation.navigate('HomeLocationSetup')}
          size="lg"
        />
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background, paddingHorizontal: Spacing.xxl, paddingTop: Spacing.xxxl },
  title: { fontSize: FontSize.xxl, fontWeight: '800', color: Colors.text, marginBottom: Spacing.sm },
  subtitle: { fontSize: FontSize.md, color: Colors.textSecondary, marginBottom: Spacing.xxl },
  section: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text, marginTop: Spacing.xxl, marginBottom: Spacing.md },
  footer: { paddingVertical: Spacing.lg },
});
