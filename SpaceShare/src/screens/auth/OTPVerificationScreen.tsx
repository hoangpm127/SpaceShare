import React, { useState, useRef } from 'react';
import { View, Text, StyleSheet, TextInput } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Button from '../../components/Button';

// Screen #5: OTP Verification
export default function OTPVerificationScreen({ navigation, route }: any) {
  const phone = route?.params?.phone || '0901234567';
  const [otp, setOtp] = useState(['', '', '', '', '', '']);
  const inputs = useRef<TextInput[]>([]);

  const handleChange = (text: string, index: number) => {
    const newOtp = [...otp];
    newOtp[index] = text;
    setOtp(newOtp);
    if (text && index < 5) inputs.current[index + 1]?.focus();
  };

  const isComplete = otp.every(d => d.length === 1);

  return (
    <SafeAreaView style={styles.container}>
      <Text style={styles.title}>Xác thực OTP</Text>
      <Text style={styles.subtitle}>Mã xác thực đã được gửi tới {phone}</Text>

      <View style={styles.otpRow}>
        {otp.map((digit, i) => (
          <TextInput
            key={i}
            ref={r => { if (r) inputs.current[i] = r; }}
            style={[styles.otpBox, digit && styles.otpBoxFilled]}
            keyboardType="number-pad"
            maxLength={1}
            value={digit}
            onChangeText={t => handleChange(t, i)}
            placeholderTextColor={Colors.textTertiary}
          />
        ))}
      </View>

      <Button
        title="Xác nhận"
        onPress={() => navigation.replace('BasicProfileSetup')}
        size="lg" disabled={!isComplete}
      />
      <Button
        title="Gửi lại mã (30s)"
        onPress={() => {}} variant="ghost"
        style={{ marginTop: Spacing.md }}
      />
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background, paddingHorizontal: Spacing.xxl, paddingTop: Spacing.section },
  title: { fontSize: FontSize.xxl, fontWeight: '800', color: Colors.text, marginBottom: Spacing.sm },
  subtitle: { fontSize: FontSize.md, color: Colors.textSecondary, marginBottom: Spacing.xxxl },
  otpRow: { flexDirection: 'row', justifyContent: 'center', gap: Spacing.sm, marginBottom: Spacing.xxxl },
  otpBox: {
    width: 48, height: 56, borderWidth: 1.5, borderColor: Colors.border,
    borderRadius: BorderRadius.md, textAlign: 'center', fontSize: FontSize.xxl,
    fontWeight: '700', color: Colors.text,
  },
  otpBoxFilled: { borderColor: Colors.primary },
});
