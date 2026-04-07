import React, { useState } from 'react';
import { View, Text, StyleSheet, TextInput, TouchableOpacity } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Button from '../../components/Button';

// Screen #4: Sign Up / Login Entry
export default function LoginScreen({ navigation }: any) {
  const [phone, setPhone] = useState('');

  return (
    <SafeAreaView style={styles.container}>
      <Text style={styles.title}>Chào mừng đến{'\n'}Space Share</Text>
      <Text style={styles.subtitle}>Đăng nhập để tìm chỗ ngồi phù hợp nhất.</Text>

      <View style={styles.phoneRow}>
        <View style={styles.prefix}>
          <Text style={styles.prefixText}>🇻🇳 +84</Text>
        </View>
        <TextInput
          style={styles.input}
          placeholder="Số điện thoại"
          keyboardType="phone-pad"
          value={phone}
          onChangeText={setPhone}
          placeholderTextColor={Colors.textTertiary}
        />
      </View>

      <Button
        title="Tiếp tục"
        onPress={() => navigation.navigate('OTPVerification', { phone })}
        size="lg"
        disabled={phone.length < 9}
      />

      <View style={styles.divider}>
        <View style={styles.line} />
        <Text style={styles.divText}>hoặc</Text>
        <View style={styles.line} />
      </View>

      <View style={styles.socialBtns}>
        <TouchableOpacity style={styles.socialBtn}>
          <Ionicons name="logo-google" size={20} color={Colors.text} />
          <Text style={styles.socialText}>Google</Text>
        </TouchableOpacity>
        <TouchableOpacity style={styles.socialBtn}>
          <Ionicons name="logo-apple" size={20} color={Colors.text} />
          <Text style={styles.socialText}>Apple</Text>
        </TouchableOpacity>
      </View>

      <Text style={styles.terms}>
        Bằng việc tiếp tục, bạn đồng ý với Điều khoản sử dụng và Chính sách bảo mật.
      </Text>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background, paddingHorizontal: Spacing.xxl, paddingTop: Spacing.section },
  title: { fontSize: FontSize.xxxl, fontWeight: '800', color: Colors.text, marginBottom: Spacing.sm },
  subtitle: { fontSize: FontSize.md, color: Colors.textSecondary, marginBottom: Spacing.xxxl },
  phoneRow: { flexDirection: 'row', marginBottom: Spacing.lg, gap: Spacing.sm },
  prefix: {
    paddingHorizontal: Spacing.md, justifyContent: 'center',
    backgroundColor: Colors.surfaceVariant, borderRadius: BorderRadius.md,
  },
  prefixText: { fontSize: FontSize.md, color: Colors.text },
  input: {
    flex: 1, borderWidth: 1, borderColor: Colors.border, borderRadius: BorderRadius.md,
    paddingHorizontal: Spacing.lg, paddingVertical: Spacing.md, fontSize: FontSize.lg, color: Colors.text,
  },
  divider: { flexDirection: 'row', alignItems: 'center', marginVertical: Spacing.xxl },
  line: { flex: 1, height: 1, backgroundColor: Colors.border },
  divText: { marginHorizontal: Spacing.lg, color: Colors.textSecondary, fontSize: FontSize.sm },
  socialBtns: { flexDirection: 'row', gap: Spacing.md },
  socialBtn: {
    flex: 1, flexDirection: 'row', alignItems: 'center', justifyContent: 'center',
    paddingVertical: Spacing.md, borderWidth: 1, borderColor: Colors.border,
    borderRadius: BorderRadius.md, gap: Spacing.sm,
  },
  socialText: { fontSize: FontSize.md, fontWeight: '600', color: Colors.text },
  terms: { fontSize: FontSize.xs, color: Colors.textTertiary, textAlign: 'center', marginTop: Spacing.xxl, lineHeight: 18 },
});
