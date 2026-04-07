import React from 'react';
import { View, Text, StyleSheet, FlatList, TouchableOpacity } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import Header from '../../components/Header';
import Button from '../../components/Button';

const SAVED = [
  { id: '1', type: 'home', label: 'Nhà', address: '123 Nguyễn Trãi, Q1, TP.HCM', icon: 'home' },
  { id: '2', type: 'work', label: 'Công ty', address: '456 Trần Duy Hưng, Cầu Giấy, HN', icon: 'briefcase' },
  { id: '3', type: 'school', label: 'Trường', address: '789 Đại Cồ Việt, Hai Bà Trưng, HN', icon: 'school' },
];

// Screen #52: Saved Locations
export default function SavedLocationsScreen({ navigation }: any) {
  return (
    <SafeAreaView style={styles.container}>
      <Header title="Địa điểm đã lưu" canGoBack onBack={() => navigation.goBack()} />
      <FlatList
        data={SAVED}
        keyExtractor={item => item.id}
        contentContainerStyle={styles.list}
        renderItem={({ item }) => (
          <View style={styles.card}>
            <View style={styles.iconCircle}>
              <Ionicons name={item.icon as any} size={20} color={Colors.primary} />
            </View>
            <View style={styles.info}>
              <Text style={styles.label}>{item.label}</Text>
              <Text style={styles.address}>{item.address}</Text>
            </View>
            <TouchableOpacity>
              <Ionicons name="create-outline" size={20} color={Colors.textMuted} />
            </TouchableOpacity>
          </View>
        )}
        ListFooterComponent={
          <Button title="+ Thêm địa điểm" variant="outline" onPress={() => {}} />
        }
      />
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  list: { padding: Spacing.lg, gap: Spacing.md },
  card: { flexDirection: 'row', alignItems: 'center', backgroundColor: Colors.surface, borderRadius: BorderRadius.lg, padding: Spacing.lg, gap: Spacing.md },
  iconCircle: { width: 44, height: 44, borderRadius: 22, backgroundColor: Colors.primaryLight, justifyContent: 'center', alignItems: 'center' },
  info: { flex: 1, gap: 2 },
  label: { fontSize: FontSize.md, fontWeight: '600', color: Colors.text },
  address: { fontSize: FontSize.sm, color: Colors.textSecondary },
});
