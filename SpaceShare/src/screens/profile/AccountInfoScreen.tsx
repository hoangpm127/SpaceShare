import React, { useState } from 'react';
import { View, Text, StyleSheet, ScrollView, TextInput, Image, TouchableOpacity } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import { mockUser } from '../../data/mockData';
import Header from '../../components/Header';
import Button from '../../components/Button';

// Screen #51: Account Info
export default function AccountInfoScreen({ navigation }: any) {
  const [name, setName] = useState(mockUser.name);
  const [email, setEmail] = useState(mockUser.email);

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Thông tin tài khoản" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        <View style={styles.avatarSection}>
          <Image source={{ uri: mockUser.avatar }} style={styles.avatar} />
          <TouchableOpacity style={styles.changeAvatar}>
            <Ionicons name="camera" size={16} color="#fff" />
          </TouchableOpacity>
        </View>

        <View style={styles.field}>
          <Text style={styles.label}>Họ và tên</Text>
          <TextInput style={styles.input} value={name} onChangeText={setName} />
        </View>

        <View style={styles.field}>
          <Text style={styles.label}>Số điện thoại</Text>
          <TextInput style={[styles.input, styles.disabled]} value={mockUser.phone} editable={false} />
          <Text style={styles.hint}>Không thể thay đổi số điện thoại</Text>
        </View>

        <View style={styles.field}>
          <Text style={styles.label}>Email</Text>
          <TextInput style={styles.input} value={email} onChangeText={setEmail} keyboardType="email-address" autoCapitalize="none" />
        </View>

        <Button title="Đăng xuất" variant="danger" onPress={() => navigation.navigate('Auth')} />
      </ScrollView>

      <View style={styles.bottomBar}>
        <Button title="Lưu thay đổi" onPress={() => navigation.goBack()} style={{ flex: 1 }} />
      </View>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { padding: Spacing.lg, gap: Spacing.lg },
  avatarSection: { alignItems: 'center', marginVertical: Spacing.md },
  avatar: { width: 96, height: 96, borderRadius: 48, backgroundColor: Colors.border },
  changeAvatar: { position: 'absolute', bottom: 0, right: '35%', width: 32, height: 32, borderRadius: 16, backgroundColor: Colors.primary, justifyContent: 'center', alignItems: 'center' },
  field: { gap: 6 },
  label: { fontSize: FontSize.sm, fontWeight: '600', color: Colors.text },
  input: { backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, fontSize: FontSize.md, color: Colors.text },
  disabled: { opacity: 0.6 },
  hint: { fontSize: FontSize.xs, color: Colors.textMuted },
  bottomBar: { flexDirection: 'row', padding: Spacing.lg, borderTopWidth: StyleSheet.hairlineWidth, borderTopColor: Colors.border },
});
