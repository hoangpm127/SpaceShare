import React from 'react';
import { View, Text, StyleSheet, TouchableOpacity, ScrollView } from 'react-native';
import { Colors, BorderRadius, FontSize, Spacing } from '../constants/theme';

interface ChipProps {
  label: string;
  selected?: boolean;
  onPress?: () => void;
  icon?: React.ReactNode;
  size?: 'sm' | 'md';
}

export function Chip({ label, selected, onPress, icon, size = 'md' }: ChipProps) {
  return (
    <TouchableOpacity
      style={[styles.chip, selected && styles.chipSelected, size === 'sm' && styles.chipSm]}
      onPress={onPress}
      activeOpacity={0.7}
    >
      {icon}
      <Text style={[styles.chipText, selected && styles.chipTextSelected, size === 'sm' && styles.chipTextSm]}>
        {label}
      </Text>
    </TouchableOpacity>
  );
}

interface ChipGroupProps {
  items: string[];
  selected: string[];
  onToggle: (item: string) => void;
  scrollable?: boolean;
}

export function ChipGroup({ items, selected, onToggle, scrollable }: ChipGroupProps) {
  const content = (
    <View style={[styles.chipGroup, scrollable && styles.chipGroupRow]}>
      {items.map(item => (
        <Chip
          key={item}
          label={item}
          selected={selected.includes(item)}
          onPress={() => onToggle(item)}
        />
      ))}
    </View>
  );

  if (scrollable) {
    return (
      <ScrollView horizontal showsHorizontalScrollIndicator={false}>
        {content}
      </ScrollView>
    );
  }
  return content;
}

const styles = StyleSheet.create({
  chip: {
    flexDirection: 'row',
    alignItems: 'center',
    paddingHorizontal: 12,
    paddingVertical: 6,
    borderRadius: BorderRadius.full,
    backgroundColor: Colors.surfaceVariant,
    gap: Spacing.xs,
  },
  chipSm: {
    paddingHorizontal: 8,
    paddingVertical: 4,
  },
  chipSelected: {
    backgroundColor: Colors.primaryLight,
    borderWidth: 1,
    borderColor: Colors.primary,
  },
  chipText: {
    fontSize: FontSize.sm,
    color: Colors.textSecondary,
  },
  chipTextSm: { fontSize: FontSize.xs },
  chipTextSelected: { color: Colors.primary, fontWeight: '600' },
  chipGroup: {
    flexDirection: 'row',
    flexWrap: 'wrap',
    gap: Spacing.sm,
  },
  chipGroupRow: {
    flexWrap: 'nowrap',
  },
});
