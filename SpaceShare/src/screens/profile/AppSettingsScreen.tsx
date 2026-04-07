import React, { useState } from 'react';
import { View, Text, StyleSheet, ScrollView, Switch, TouchableOpacity } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Header from '../../components/Header';

// Screen #54: App Settings
export default function AppSettingsScreen({ navigation }: any) {
  const [darkMode, setDarkMode] = useState(false);
  const [language, setLanguage] = useState('vi');
  const [haptic, setHaptic] = useState(true);
  const [autoCheckin, setAutoCheckin] = useState(false);

  return (
    <SafeAreaView style={styles.container}>
      <Header title="Cài đặt ứng dụng" canGoBack onBack={() => navigation.goBack()} />
      <ScrollView contentContainerStyle={styles.content}>
        <Text style={styles.sectionTitle}>Giao diện</Text>
        <View style={styles.card}>
          <View style={styles.row}>
            <Ionicons name="moon-outline" size={20} color={Colors.textSecondary} />
            <Text style={styles.label}>Chế độ tối</Text>
            <Switch value={darkMode} onValueChange={setDarkMode} trackColor={{ false: Colors.border, true: Colors.primary }} thumbColor="#fff" />
          </View>
          <TouchableOpacity style={styles.row}>
            <Ionicons name="language-outline" size={20} color={Colors.textSecondary} />
            <Text style={styles.label}>Ngôn ngữ</Text>
            <Text style={styles.value}>{language === 'vi' ? 'Tiếng Việt' : 'English'}</Text>
            <Ionicons name="chevron-forward" size={16} color={Colors.textMuted} />
          </TouchableOpacity>
        </View>

        <Text style={styles.sectionTitle}>Trải nghiệm</Text>
        <View style={styles.card}>
          <View style={styles.row}>
            <Ionicons name="phone-portrait-outline" size={20} color={Colors.textSecondary} />
            <Text style={styles.label}>Rung phản hồi</Text>
            <Switch value={haptic} onValueChange={setHaptic} trackColor={{ false: Colors.border, true: Colors.primary }} thumbColor="#fff" />
          </View>
          <View style={styles.row}>
            <Ionicons name="location-outline" size={20} color={Colors.textSecondary} />
            <Text style={styles.label}>Tự động check-in</Text>
            <Switch value={autoCheckin} onValueChange={setAutoCheckin} trackColor={{ false: Colors.border, true: Colors.primary }} thumbColor="#fff" />
          </View>
        </View>

        <Text style={styles.sectionTitle}>Thông tin</Text>
        <View style={styles.card}>
          <TouchableOpacity style={styles.row} onPress={() => navigation.navigate('HelpCenter')}>
            <Ionicons name="help-circle-outline" size={20} color={Colors.textSecondary} />
            <Text style={styles.label}>Trung tâm trợ giúp</Text>
            <Ionicons name="chevron-forward" size={16} color={Colors.textMuted} />
          </TouchableOpacity>
          <View style={styles.row}>
            <Ionicons name="information-circle-outline" size={20} color={Colors.textSecondary} />
            <Text style={styles.label}>Phiên bản</Text>
            <Text style={styles.value}>1.0.0</Text>
          </View>
        </View>
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { padding: Spacing.lg, gap: Spacing.md },
  sectionTitle: { fontSize: FontSize.xs, fontWeight: '700', color: Colors.textMuted, textTransform: 'uppercase', marginTop: Spacing.md },
  card: { backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, overflow: 'hidden' },
  row: { flexDirection: 'row', alignItems: 'center', padding: Spacing.lg, gap: Spacing.md, borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: Colors.border },
  label: { flex: 1, fontSize: FontSize.md, color: Colors.text },
  value: { fontSize: FontSize.sm, color: Colors.textSecondary },
});
