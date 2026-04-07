import React from 'react';
import { View, Text, StyleSheet } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Button from '../../components/Button';
import Header from '../../components/Header';

// Screen #27: Location Arrival Guide
export default function ArrivalGuideScreen({ navigation, route }: any) {
  return (
    <SafeAreaView style={styles.container}>
      <Header title="Hướng dẫn đến nơi" canGoBack onBack={() => navigation.goBack()} />
      <View style={styles.content}>
        <View style={styles.step}>
          <View style={styles.stepNum}><Text style={styles.stepNumText}>1</Text></View>
          <View style={styles.stepBody}>
            <Text style={styles.stepTitle}>Lối vào chính</Text>
            <Text style={styles.stepDesc}>Đi vào cổng chính mặt đường Trần Duy Hưng.</Text>
          </View>
        </View>
        <View style={styles.step}>
          <View style={styles.stepNum}><Text style={styles.stepNumText}>2</Text></View>
          <View style={styles.stepBody}>
            <Text style={styles.stepTitle}>Tầng 1</Text>
            <Text style={styles.stepDesc}>Đi thẳng vào trong, khu vực check-in bên phải quầy bar.</Text>
          </View>
        </View>
        <View style={styles.step}>
          <View style={styles.stepNum}><Text style={styles.stepNumText}>3</Text></View>
          <View style={styles.stepBody}>
            <Text style={styles.stepTitle}>Khu vực check-in</Text>
            <Text style={styles.stepDesc}>Quét mã QR tại bàn hoặc nhờ staff hỗ trợ.</Text>
          </View>
        </View>

        <View style={styles.note}>
          <Ionicons name="information-circle" size={20} color={Colors.primary} />
          <Text style={styles.noteText}>Nếu không tìm được khu vực, hãy hỏi nhân viên quán hoặc liên hệ hỗ trợ.</Text>
        </View>
      </View>

      <View style={styles.bottomBar}>
        <Button title="Tôi đã đến" onPress={() => navigation.navigate('ArrivalCheckin', { bookingId: 'b1' })} style={{ flex: 1 }} />
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { flex: 1, padding: Spacing.lg, gap: Spacing.xl },
  step: { flexDirection: 'row', gap: Spacing.lg },
  stepNum: { width: 32, height: 32, borderRadius: 16, backgroundColor: Colors.primary, justifyContent: 'center', alignItems: 'center' },
  stepNumText: { color: '#fff', fontWeight: '700', fontSize: FontSize.md },
  stepBody: { flex: 1 },
  stepTitle: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text },
  stepDesc: { fontSize: FontSize.sm, color: Colors.textSecondary, marginTop: 4, lineHeight: 20 },
  note: { flexDirection: 'row', backgroundColor: Colors.primaryLight, borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.md, alignItems: 'center', marginTop: Spacing.lg },
  noteText: { flex: 1, fontSize: FontSize.sm, color: Colors.primary, lineHeight: 20 },
  bottomBar: { flexDirection: 'row', padding: Spacing.lg, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border },
});
