import React from 'react';
import { View, Text, StyleSheet, ScrollView, TouchableOpacity } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius, Shadow } from '../../constants/theme';
import { mockUser, mockClusters, mockWallet, formatCurrency } from '../../data/mockData';
import SeatClusterCard from '../../components/SeatClusterCard';
import Card from '../../components/Card';

// Screen #9: Home Screen
export default function HomeScreen({ navigation }: any) {
  const recentClusters = mockClusters.slice(0, 3);
  const aiClusters = mockClusters.filter(c => (c.fit_score || 0) > 80);

  return (
    <SafeAreaView style={styles.container} edges={['top']}>
      <ScrollView showsVerticalScrollIndicator={false} contentContainerStyle={styles.content}>
        {/* Greeting */}
        <View style={styles.greetingRow}>
          <View style={styles.greetingLeft}>
            <Text style={styles.greeting}>Chào {mockUser.name} 👋</Text>
            <Text style={styles.greetingSub}>Hôm nay bạn muốn ngồi ở đâu?</Text>
          </View>
          <TouchableOpacity style={styles.avatarBtn}>
            <Ionicons name="person-circle" size={40} color={Colors.primary} />
          </TouchableOpacity>
        </View>

        {/* Hero Cards */}
        <View style={styles.heroRow}>
          <Card style={styles.heroCard}>
            <View style={styles.heroInner}>
              <Ionicons name="flame" size={22} color={Colors.streak} />
              <Text style={styles.heroValue}>7</Text>
              <Text style={styles.heroLabel}>Streak ngày</Text>
            </View>
          </Card>
          <Card style={styles.heroCard} onPress={() => navigation.navigate('ProfileTab', { screen: 'WalletEntry' })}>
            <View style={styles.heroInner}>
              <Ionicons name="wallet" size={22} color={Colors.wallet} />
              <Text style={styles.heroValue}>{formatCurrency(mockWallet.balance)}</Text>
              <Text style={styles.heroLabel}>Số dư ví</Text>
            </View>
          </Card>
          <Card style={styles.heroCard} onPress={() => navigation.navigate('ProfileTab', { screen: 'Favorites' })}>
            <View style={styles.heroInner}>
              <Ionicons name="heart" size={22} color={Colors.error} />
              <Text style={styles.heroValue}>2</Text>
              <Text style={styles.heroLabel}>Yêu thích</Text>
            </View>
          </Card>
        </View>

        {/* Shortcuts */}
        <View style={styles.shortcuts}>
          <TouchableOpacity style={styles.shortcut} onPress={() => navigation.navigate('SearchTab')}>
            <View style={[styles.shortcutIcon, { backgroundColor: Colors.primaryLight }]}>
              <Ionicons name="location" size={24} color={Colors.primary} />
            </View>
            <Text style={styles.shortcutText}>Quanh đây</Text>
          </TouchableOpacity>
          <TouchableOpacity style={styles.shortcut} onPress={() => navigation.navigate('SearchTab')}>
            <View style={[styles.shortcutIcon, { backgroundColor: Colors.secondaryLight }]}>
              <Ionicons name="search" size={24} color={Colors.secondary} />
            </View>
            <Text style={styles.shortcutText}>Tìm Chỗ</Text>
          </TouchableOpacity>
          <TouchableOpacity style={styles.shortcut} onPress={() => navigation.navigate('SessionTab')}>
            <View style={[styles.shortcutIcon, { backgroundColor: Colors.successLight }]}>
              <Ionicons name="time" size={24} color={Colors.success} />
            </View>
            <Text style={styles.shortcutText}>Phiên của tôi</Text>
          </TouchableOpacity>
        </View>

        {/* AI Suggestions */}
        <Text style={styles.sectionTitle}>Gợi ý cho bạn</Text>
        {aiClusters.map(c => (
          <SeatClusterCard
            key={c.cluster_id}
            cluster={c}
            onPress={() => navigation.navigate('SearchTab', { screen: 'SeatDetail', params: { clusterId: c.cluster_id } })}
          />
        ))}

        {/* Recent */}
        <Text style={styles.sectionTitle}>Chỗ đã ngồi gần đây</Text>
        {recentClusters.map(c => (
          <SeatClusterCard
            key={c.cluster_id}
            cluster={c}
            compact
            onPress={() => navigation.navigate('SearchTab', { screen: 'SeatDetail', params: { clusterId: c.cluster_id } })}
          />
        ))}

        <View style={{ height: Spacing.section }} />
      </ScrollView>
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.surface },
  content: { paddingHorizontal: Spacing.lg },
  greetingRow: { flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center', marginTop: Spacing.lg, marginBottom: Spacing.xl },
  greetingLeft: { flex: 1 },
  greeting: { fontSize: FontSize.xxl, fontWeight: '800', color: Colors.text },
  greetingSub: { fontSize: FontSize.md, color: Colors.textSecondary, marginTop: 4 },
  avatarBtn: { marginLeft: Spacing.sm },
  heroRow: { flexDirection: 'row', gap: Spacing.sm, marginBottom: Spacing.xl },
  heroCard: { flex: 1, padding: Spacing.md },
  heroInner: { alignItems: 'center', gap: 4 },
  heroValue: { fontSize: FontSize.lg, fontWeight: '800', color: Colors.text },
  heroLabel: { fontSize: FontSize.xs, color: Colors.textSecondary, textAlign: 'center' },
  shortcuts: { flexDirection: 'row', gap: Spacing.md, marginBottom: Spacing.xxl },
  shortcut: { flex: 1, alignItems: 'center', gap: Spacing.sm },
  shortcutIcon: {
    width: 56, height: 56, borderRadius: BorderRadius.lg,
    justifyContent: 'center', alignItems: 'center',
  },
  shortcutText: { fontSize: FontSize.sm, fontWeight: '600', color: Colors.text },
  sectionTitle: { fontSize: FontSize.lg, fontWeight: '700', color: Colors.text, marginBottom: Spacing.md, marginTop: Spacing.sm },
});
