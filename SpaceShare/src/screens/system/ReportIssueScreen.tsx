import React, { useState } from 'react';
import { View, Text, StyleSheet, ScrollView, TextInput, Alert } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Header from '../../components/Header';
import Button from '../../components/Button';
import { Chip } from '../../components/Chip';

const ISSUE_TYPES = ['Chỗ ngồi', 'Thanh toán', 'Ứng dụng', 'Nhân viên', 'Tiện ích', 'Khác'];

// Screen #62: Report Issue
export default function ReportIssueScreen({ navigation }: any) {
  const [issueType, setIssueType] = useState('');
  const [description, setDescription] = useState('');

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Báo cáo sự cố" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        <Text style={styles.sectionTitle}>Loại sự cố</Text>
        <View style={styles.chips}>
          {ISSUE_TYPES.map(t => (
            <Chip key={t} label={t} selected={issueType === t} onPress={() => setIssueType(t)} />
          ))}
        </View>

        <Text style={styles.sectionTitle}>Mô tả chi tiết</Text>
        <TextInput
          style={styles.textArea}
          placeholder="Mô tả sự cố bạn gặp phải..."
          placeholderTextColor={Colors.textMuted}
          multiline
          numberOfLines={5}
          value={description}
          onChangeText={setDescription}
          maxLength={1000}
        />
        <Text style={styles.charCount}>{description.length}/1000</Text>

        <View style={styles.noteCard}>
          <Ionicons name="information-circle" size={20} color={Colors.primary} />
          <Text style={styles.noteText}>Báo cáo được gửi ẩn danh. Chúng tôi sẽ xem xét và phản hồi trong vòng 24 giờ.</Text>
        </View>
      </ScrollView>

      <View style={styles.bottomBar}>
        <Button
          title="Gửi báo cáo"
          onPress={() => Alert.alert('Đã gửi!', 'Cảm ơn bạn đã báo cáo. Chúng tôi sẽ xử lý sớm nhất.', [
            { text: 'OK', onPress: () => navigation.goBack() },
          ])}
          disabled={!issueType || description.length < 10}
          style={{ flex: 1 }}
        />
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { padding: Spacing.lg, gap: Spacing.lg },
  sectionTitle: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text },
  chips: { flexDirection: 'row', flexWrap: 'wrap', gap: Spacing.sm },
  textArea: { backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, fontSize: FontSize.md, color: Colors.text, minHeight: 120, textAlignVertical: 'top' },
  charCount: { fontSize: FontSize.xs, color: Colors.textMuted, textAlign: 'right' },
  noteCard: { flexDirection: 'row', alignItems: 'center', gap: Spacing.md, backgroundColor: Colors.primaryLight, borderRadius: BorderRadius.lg, padding: Spacing.lg },
  noteText: { flex: 1, fontSize: FontSize.sm, color: Colors.primary, lineHeight: 20 },
  bottomBar: { flexDirection: 'row', padding: Spacing.lg, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border },
});
