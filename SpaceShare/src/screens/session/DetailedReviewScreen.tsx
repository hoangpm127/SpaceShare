import React, { useState } from 'react';
import { View, Text, StyleSheet, ScrollView, TextInput, TouchableOpacity, Image } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Button from '../../components/Button';
import Header from '../../components/Header';
import { Chip } from '../../components/Chip';

const TAGS = ['Yên tĩnh', 'View đẹp', 'Wifi nhanh', 'Đồ uống ngon', 'Nhân viên thân thiện', 'Giá hợp lý', 'Sạch sẽ', 'Ổ cắm tiện'];

// Screen #38: Detailed Review
export default function DetailedReviewScreen({ navigation, route }: any) {
  const [text, setText] = useState('');
  const [selectedTags, setSelectedTags] = useState<string[]>([]);
  const [photos, setPhotos] = useState<string[]>([]);

  const toggleTag = (tag: string) => {
    setSelectedTags(prev => prev.includes(tag) ? prev.filter(t => t !== tag) : [...prev, tag]);
  };

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Viết đánh giá" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        <Text style={styles.sectionTitle}>Gắn thẻ (tuỳ chọn)</Text>
        <View style={styles.tags}>
          {TAGS.map(tag => (
            <Chip key={tag} label={tag} selected={selectedTags.includes(tag)} onPress={() => toggleTag(tag)} />
          ))}
        </View>

        <Text style={styles.sectionTitle}>Nhận xét</Text>
        <TextInput
          style={styles.textInput}
          placeholder="Chia sẻ trải nghiệm của bạn..."
          placeholderTextColor={Colors.textMuted}
          multiline
          numberOfLines={5}
          value={text}
          onChangeText={setText}
          maxLength={500}
        />
        <Text style={styles.charCount}>{text.length}/500</Text>

        <Text style={styles.sectionTitle}>Ảnh (tuỳ chọn)</Text>
        <View style={styles.photoRow}>
          <TouchableOpacity style={styles.addPhoto}>
            <Ionicons name="camera-outline" size={28} color={Colors.textMuted} />
            <Text style={styles.addPhotoText}>Thêm ảnh</Text>
          </TouchableOpacity>
          {photos.map((uri, i) => (
            <Image key={i} source={{ uri }} style={styles.photo} />
          ))}
        </View>
      </ScrollView>

      <View style={styles.bottomBar}>
        <Button
          title="Gửi đánh giá"
          onPress={() => navigation.navigate('FavoriteSavePrompt', { sessionId: route.params?.sessionId })}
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
  tags: { flexDirection: 'row', flexWrap: 'wrap', gap: Spacing.sm },
  textInput: { backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, fontSize: FontSize.md, color: Colors.text, minHeight: 120, textAlignVertical: 'top' },
  charCount: { fontSize: FontSize.xs, color: Colors.textMuted, textAlign: 'right' },
  photoRow: { flexDirection: 'row', gap: Spacing.md },
  addPhoto: { width: 80, height: 80, borderRadius: BorderRadius.lg, borderWidth: 1, borderColor: Colors.border, borderStyle: 'dashed', justifyContent: 'center', alignItems: 'center', gap: 4 },
  addPhotoText: { fontSize: FontSize.xs, color: Colors.textMuted },
  photo: { width: 80, height: 80, borderRadius: BorderRadius.lg },
  bottomBar: { flexDirection: 'row', padding: Spacing.lg, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border },
});
