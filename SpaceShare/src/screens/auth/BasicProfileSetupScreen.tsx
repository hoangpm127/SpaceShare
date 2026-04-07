import React, { useState } from 'react';
import { View, Text, StyleSheet, TextInput, TouchableOpacity } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Button from '../../components/Button';

// Screen #6: Basic Profile Setup
export default function BasicProfileSetupScreen({ navigation }: any) {
  const [name, setName] = useState('');
  const [email, setEmail] = useState('');

  return (
    <SafeAreaView style={styles.container}>
      <Text style={styles.title}>Thiết lập hồ sơ</Text>
      <Text style={styles.subtitle}>Giúp chúng tôi biết thêm về bạn.</Text>

      <TouchableOpacity style={styles.avatar}>
        <Ionicons name="person-circle-outline" size={80} color={Colors.primary} />
        <Text style={styles.avatarText}>Thêm ảnh</Text>
      </TouchableOpacity>

      <View style={styles.field}>
        <Text style={styles.label}>Tên hiển thị</Text>
        <TextInput
          style={styles.input} placeholder="Nhập tên của bạn"
          value={name} onChangeText={setName}
          placeholderTextColor={Colors.textTertiary}
        />
      </View>
      <View style={styles.field}>
        <Text style={styles.label}>Email</Text>
        <TextInput
          style={styles.input} placeholder="email@example.com"
          keyboardType="email-address" value={email} onChangeText={setEmail}
          autoCapitalize="none" placeholderTextColor={Colors.textTertiary}
        />
      </View>

      <View style={{ flex: 1 }} />
      <Button
        title="Tiếp tục"
        onPress={() => navigation.navigate('PreferenceOnboarding')}
        size="lg" disabled={!name}
      />
      <View style={{ height: Spacing.xxl }} />
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background, paddingHorizontal: Spacing.xxl, paddingTop: Spacing.xxxl },
  title: { fontSize: FontSize.xxl, fontWeight: '800', color: Colors.text, marginBottom: Spacing.sm },
  subtitle: { fontSize: FontSize.md, color: Colors.textSecondary, marginBottom: Spacing.xxl },
  avatar: { alignItems: 'center', marginBottom: Spacing.xxl },
  avatarText: { fontSize: FontSize.sm, color: Colors.primary, marginTop: Spacing.xs },
  field: { marginBottom: Spacing.lg },
  label: { fontSize: FontSize.sm, fontWeight: '600', color: Colors.text, marginBottom: Spacing.sm },
  input: {
    borderWidth: 1, borderColor: Colors.border, borderRadius: BorderRadius.md,
    paddingHorizontal: Spacing.lg, paddingVertical: Spacing.md, fontSize: FontSize.md, color: Colors.text,
  },
});
