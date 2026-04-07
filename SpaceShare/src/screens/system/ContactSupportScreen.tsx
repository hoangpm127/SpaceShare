import React, { useState } from 'react';
import { View, Text, StyleSheet, ScrollView, TextInput, TouchableOpacity, Alert } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Header from '../../components/Header';
import Button from '../../components/Button';

const CHANNELS = [
  { id: 'chat', icon: 'chatbubble', label: 'Chat trực tuyến', desc: 'Phản hồi trong 5 phút' },
  { id: 'email', icon: 'mail', label: 'Email', desc: 'Phản hồi trong 24 giờ' },
  { id: 'phone', icon: 'call', label: 'Gọi điện', desc: 'Hỗ trợ 8:00 - 22:00' },
];

// Screen #61: Contact Support
export default function ContactSupportScreen({ navigation }: any) {
  const [message, setMessage] = useState('');

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Liên hệ hỗ trợ" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        <Text style={styles.sectionTitle}>Chọn kênh liên hệ</Text>
        {CHANNELS.map(ch => (
          <TouchableOpacity key={ch.id} style={styles.channelCard}>
            <View style={styles.channelIcon}>
              <Ionicons name={ch.icon as any} size={22} color={Colors.primary} />
            </View>
            <View style={styles.channelInfo}>
              <Text style={styles.channelLabel}>{ch.label}</Text>
              <Text style={styles.channelDesc}>{ch.desc}</Text>
            </View>
            <Ionicons name="chevron-forward" size={18} color={Colors.textMuted} />
          </TouchableOpacity>
        ))}

        <Text style={styles.sectionTitle}>Hoặc gửi tin nhắn</Text>
        <TextInput
          style={styles.textArea}
          placeholder="Mô tả vấn đề bạn gặp phải..."
          placeholderTextColor={Colors.textMuted}
          multiline
          numberOfLines={5}
          value={message}
          onChangeText={setMessage}
          maxLength={1000}
        />
        <Button
          title="Gửi tin nhắn"
          onPress={() => Alert.alert('Đã gửi!', 'Chúng tôi sẽ phản hồi sớm nhất có thể.')}
          disabled={message.length < 10}
        />
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { padding: Spacing.lg, gap: Spacing.md },
  sectionTitle: { fontSize: FontSize.md, fontWeight: '700', color: Colors.text, marginTop: Spacing.md },
  channelCard: { flexDirection: 'row', alignItems: 'center', backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.md },
  channelIcon: { width: 44, height: 44, borderRadius: 22, backgroundColor: Colors.primaryLight, justifyContent: 'center', alignItems: 'center' },
  channelInfo: { flex: 1, gap: 2 },
  channelLabel: { fontSize: FontSize.md, fontWeight: '600', color: Colors.text },
  channelDesc: { fontSize: FontSize.xs, color: Colors.textSecondary },
  textArea: { backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, fontSize: FontSize.md, color: Colors.text, minHeight: 120, textAlignVertical: 'top' },
});
