import React from 'react';
import { View, Text, StyleSheet, TouchableOpacity, ViewStyle } from 'react-native';
import { Colors, BorderRadius, FontSize, Spacing, Shadow } from '../constants/theme';

interface Props {
  children: React.ReactNode;
  title?: string;
  subtitle?: string;
  onPress?: () => void;
  style?: ViewStyle;
  padded?: boolean;
}

export default function Card({ children, title, subtitle, onPress, style, padded = true }: Props) {
  const Container = onPress ? TouchableOpacity : View;
  return (
    <Container
      style={[styles.card, padded && styles.padded, style]}
      onPress={onPress}
      activeOpacity={0.7}
    >
      {(title || subtitle) && (
        <View style={styles.header}>
          {title && <Text style={styles.title}>{title}</Text>}
          {subtitle && <Text style={styles.subtitle}>{subtitle}</Text>}
        </View>
      )}
      {children}
    </Container>
  );
}

const styles = StyleSheet.create({
  card: {
    backgroundColor: Colors.surface, // Surface is white
    borderRadius: BorderRadius.xl, // 20px for cards
    borderWidth: 1,
    borderColor: Colors.border, // 1px solid #E2E8F0
  },
  padded: { padding: Spacing.lg },
  header: { marginBottom: Spacing.md },
  title: { fontSize: FontSize.lg, fontWeight: '700', color: Colors.text },
  subtitle: { fontSize: FontSize.sm, color: Colors.textSecondary, marginTop: 2 },
});
