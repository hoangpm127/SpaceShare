import React from 'react';
import { View, Text, StyleSheet } from 'react-native';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../constants/theme';

interface Props {
  label: string;
  score: number;
  maxScore?: number;
  icon: keyof typeof Ionicons.glyphMap;
}

export default function RatingBar({ label, score, maxScore = 5, icon }: Props) {
  const pct = (score / maxScore) * 100;
  return (
    <View style={styles.row}>
      <Ionicons name={icon} size={16} color={Colors.textSecondary} />
      <Text style={styles.label}>{label}</Text>
      <View style={styles.barBg}>
        <View style={[styles.barFill, { width: `${pct}%` }]} />
      </View>
      <Text style={styles.score}>{score}</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  row: { flexDirection: 'row', alignItems: 'center', gap: Spacing.sm, marginBottom: Spacing.sm },
  label: { fontSize: FontSize.sm, color: Colors.textSecondary, width: 70 },
  barBg: { flex: 1, height: 6, backgroundColor: Colors.surfaceVariant, borderRadius: 3 },
  barFill: { height: 6, backgroundColor: Colors.primary, borderRadius: 3 },
  score: { fontSize: FontSize.sm, fontWeight: '600', color: Colors.text, width: 20, textAlign: 'right' },
});
