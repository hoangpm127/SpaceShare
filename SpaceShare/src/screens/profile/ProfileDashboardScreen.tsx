import React from 'react';
import { View, Text, StyleSheet, ScrollView, TouchableOpacity, Image } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import { mockUser, formatCurrency, mockWallet } from '../../data/mockData';
import Header from '../../components/Header';

const MENU_SECTIONS = [
  {
    title: 'Hoạt động',
    items: [
      { icon: 'location-outline', label: 'Nơi bạn đã ngồi', screen: 'PlacesYouSat' },
      { icon: 'heart-outline', label: 'Yêu thích', screen: 'Favorites' },
      { icon: 'options-outline', label: 'Sở thích của tôi', screen: 'MyPreferences' },
      { icon: 'flame-outline', label: 'Chuỗi thói quen', screen: 'HabitStreak' },
      { icon: 'star-outline', label: 'Đánh giá của tôi', screen: 'MyReviews' },
    ],
  },
  {
    title: 'Tài khoản',
    items: [
      { icon: 'wallet-outline', label: 'Ví', screen: 'WalletEntry' },
      { icon: 'person-outline', label: 'Thông tin tài khoản', screen: 'AccountInfo' },
      { icon: 'bookmark-outline', label: 'Địa điểm đã lưu', screen: 'SavedLocations' },
    ],
  },
  {
    title: 'Cài đặt',
    items: [
      { icon: 'shield-outline', label: 'Quyền riêng tư & AI', screen: 'PrivacyAI' },
      { icon: 'settings-outline', label: 'Cài đặt ứng dụng', screen: 'AppSettings' },
    ],
  },
];

// Screen #44: Profile Dashboard
export default function ProfileDashboardScreen({ navigation }: any) {
  return (
    <SafeAreaView style={styles.container}>
      <Header title="Tôi" />
      <ScrollView contentContainerStyle={styles.content}>
        {/* Profile card */}
        <View style={styles.profileCard}>
          <Image source={{ uri: mockUser.avatar }} style={styles.avatar} />
          <View style={styles.profileInfo}>
            <Text style={styles.name}>{mockUser.name}</Text>
            <Text style={styles.phone}>{mockUser.phone}</Text>
          </View>
          <TouchableOpacity onPress={() => navigation.navigate('AccountInfo')}>
            <Ionicons name="chevron-forward" size={20} color={Colors.textMuted} />
          </TouchableOpacity>
        </View>

        {/* Wallet quick */}
        <TouchableOpacity style={styles.walletCard} onPress={() => navigation.navigate('WalletEntry')}>
          <Ionicons name="wallet" size={24} color={Colors.primary} />
          <View style={styles.walletInfo}>
            <Text style={styles.walletLabel}>Số dư ví</Text>
            <Text style={styles.walletBalance}>{formatCurrency(mockWallet.balance)}</Text>
          </View>
          <Ionicons name="chevron-forward" size={18} color={Colors.textMuted} />
        </TouchableOpacity>

        {/* Menu sections */}
        {MENU_SECTIONS.map(section => (
          <View key={section.title}>
            <Text style={styles.sectionTitle}>{section.title}</Text>
            <View style={styles.menuCard}>
              {section.items.map((item, idx) => (
                <TouchableOpacity
                  key={item.screen}
                  style={[styles.menuItem, idx < section.items.length - 1 && styles.menuItemBorder]}
                  onPress={() => navigation.navigate(item.screen)}
                >
                  <Ionicons name={item.icon as any} size={20} color={Colors.textSecondary} />
                  <Text style={styles.menuLabel}>{item.label}</Text>
                  <Ionicons name="chevron-forward" size={16} color={Colors.textMuted} />
                </TouchableOpacity>
              ))}
            </View>
          </View>
        ))}
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  content: { padding: Spacing.lg, gap: Spacing.lg, paddingBottom: 40 },
  profileCard: { flexDirection: 'row', alignItems: 'center', backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.md },
  avatar: { width: 56, height: 56, borderRadius: 28, backgroundColor: Colors.border },
  profileInfo: { flex: 1 },
  name: { fontSize: FontSize.lg, fontWeight: '700', color: Colors.text },
  phone: { fontSize: FontSize.sm, color: Colors.textSecondary },
  walletCard: { flexDirection: 'row', alignItems: 'center', backgroundColor: Colors.primaryLight, borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.md },
  walletInfo: { flex: 1 },
  walletLabel: { fontSize: FontSize.xs, color: Colors.textSecondary },
  walletBalance: { fontSize: FontSize.lg, fontWeight: '700', color: Colors.primary },
  sectionTitle: { fontSize: FontSize.xs, fontWeight: '700', color: Colors.textMuted, textTransform: 'uppercase', marginBottom: Spacing.sm },
  menuCard: { backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, overflow: 'hidden' },
  menuItem: { flexDirection: 'row', alignItems: 'center', padding: Spacing.lg, gap: Spacing.md },
  menuItemBorder: { borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: Colors.border },
  menuLabel: { flex: 1, fontSize: FontSize.md, color: Colors.text },
});
