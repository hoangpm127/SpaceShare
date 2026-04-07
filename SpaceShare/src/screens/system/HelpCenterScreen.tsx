import React, { useState } from 'react';
import { View, Text, StyleSheet, FlatList, TouchableOpacity, TextInput } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Header from '../../components/Header';

const FAQ = [
  { id: '1', q: 'Làm sao để đặt chỗ?', a: 'Bạn có thể tìm chỗ qua tab "Tìm Chỗ", chọn chỗ phù hợp và nhấn "Đặt chỗ".' },
  { id: '2', q: 'Huỷ booking có bị phí không?', a: 'Nếu huỷ trước 2 giờ, bạn được hoàn 100%. Huỷ trong vòng 2 giờ sẽ bị tính 50% phí.' },
  { id: '3', q: 'Làm sao để nạp tiền vào ví?', a: 'Vào Ví → Nạp tiền → Chọn số tiền và phương thức thanh toán.' },
  { id: '4', q: 'Có thể đổi chỗ giữa phiên không?', a: 'Có, bạn có thể đổi chỗ trong phiên từ màn hình "Phiên đang diễn ra" → "Đổi chỗ".' },
  { id: '5', q: 'Walk-in là gì?', a: 'Walk-in là khi bạn đến trực tiếp và quét mã QR để bắt đầu phiên mà không cần đặt trước.' },
  { id: '6', q: 'AI gợi ý hoạt động thế nào?', a: 'AI phân tích thói quen, sở thích và lịch sử của bạn để đề xuất chỗ ngồi phù hợp nhất.' },
];

// Screen #60: Help Center
export default function HelpCenterScreen({ navigation }: any) {
  const [search, setSearch] = useState('');
  const [expandedId, setExpandedId] = useState<string | null>(null);

  const filtered = search ? FAQ.filter(f => f.q.toLowerCase().includes(search.toLowerCase())) : FAQ;

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Trung tâm trợ giúp" canGoBack onBack={() => navigation.goBack()} />
      <View style={styles.searchWrap}>
        <Ionicons name="search" size={18} color={Colors.textMuted} />
        <TextInput
          style={styles.searchInput}
          placeholder="Tìm câu hỏi..."
          placeholderTextColor={Colors.textMuted}
          value={search}
          onChangeText={setSearch}
        />
      </View>
      <FlatList
        data={filtered}
        keyExtractor={item => item.id}
        contentContainerStyle={styles.list}
        renderItem={({ item }) => (
          <TouchableOpacity style={styles.faqCard} onPress={() => setExpandedId(expandedId === item.id ? null : item.id)}>
            <View style={styles.faqHeader}>
              <Text style={styles.faqQuestion}>{item.q}</Text>
              <Ionicons name={expandedId === item.id ? 'chevron-up' : 'chevron-down'} size={18} color={Colors.textMuted} />
            </View>
            {expandedId === item.id && <Text style={styles.faqAnswer}>{item.a}</Text>}
          </TouchableOpacity>
        )}
        ListFooterComponent={
          <TouchableOpacity style={styles.contactCard} onPress={() => navigation.navigate('ContactSupport')}>
            <Ionicons name="chatbubble-ellipses" size={24} color={Colors.primary} />
            <View style={styles.contactInfo}>
              <Text style={styles.contactTitle}>Không tìm thấy câu trả lời?</Text>
              <Text style={styles.contactSub}>Liên hệ hỗ trợ trực tiếp</Text>
            </View>
            <Ionicons name="chevron-forward" size={18} color={Colors.textMuted} />
          </TouchableOpacity>
        }
      />
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  searchWrap: { flexDirection: 'row', alignItems: 'center', backgroundColor: Colors.surface, margin: Spacing.lg, borderRadius: BorderRadius.lg, paddingHorizontal: Spacing.lg, gap: Spacing.sm },
  searchInput: { flex: 1, paddingVertical: Spacing.md, fontSize: FontSize.md, color: Colors.text },
  list: { padding: Spacing.lg, paddingTop: 0, gap: Spacing.sm },
  faqCard: { backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.sm },
  faqHeader: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center' },
  faqQuestion: { flex: 1, fontSize: FontSize.md, fontWeight: '600', color: Colors.text },
  faqAnswer: { fontSize: FontSize.sm, color: Colors.textSecondary, lineHeight: 22 },
  contactCard: { flexDirection: 'row', alignItems: 'center', backgroundColor: Colors.primaryLight, borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.md, marginTop: Spacing.lg },
  contactInfo: { flex: 1, gap: 2 },
  contactTitle: { fontSize: FontSize.md, fontWeight: '600', color: Colors.text },
  contactSub: { fontSize: FontSize.sm, color: Colors.primary },
});
