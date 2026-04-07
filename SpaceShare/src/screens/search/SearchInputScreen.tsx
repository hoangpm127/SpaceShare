import React, { useState } from 'react';
import { View, Text, StyleSheet, TextInput, TouchableOpacity, FlatList } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ionicons } from '@expo/vector-icons';
import { Colors, FontSize, Spacing, BorderRadius } from '../../constants/theme';
import { mockLocations } from '../../data/mockData';

const recentSearches = ['Deep work gần nhà', 'Cộng Cà Phê', 'Phòng nhóm 4 người'];

// Screen #10: Search Input
export default function SearchInputScreen({ navigation }: any) {
  const [query, setQuery] = useState('');
  const filtered = mockLocations.filter(l =>
    l.name.toLowerCase().includes(query.toLowerCase()) ||
    l.address.toLowerCase().includes(query.toLowerCase())
  );

  return (
    <SafeAreaView style={styles.container}>
      <View style={styles.searchRow}>
        <TouchableOpacity onPress={() => navigation.goBack()}>
          <Ionicons name="chevron-back" size={24} color={Colors.text} />
        </TouchableOpacity>
        <TextInput
          style={styles.input}
          placeholder="Tìm theo tên, địa điểm, khu vực..."
          value={query} onChangeText={setQuery}
          autoFocus placeholderTextColor={Colors.textTertiary}
        />
        {query.length > 0 && (
          <TouchableOpacity onPress={() => setQuery('')}>
            <Ionicons name="close-circle" size={20} color={Colors.textTertiary} />
          </TouchableOpacity>
        )}
      </View>

      {query.length === 0 ? (
        <View style={styles.section}>
          <Text style={styles.sectionTitle}>Tìm kiếm gần đây</Text>
          {recentSearches.map((s, i) => (
            <TouchableOpacity key={i} style={styles.recentItem} onPress={() => setQuery(s)}>
              <Ionicons name="time-outline" size={18} color={Colors.textTertiary} />
              <Text style={styles.recentText}>{s}</Text>
            </TouchableOpacity>
          ))}
        </View>
      ) : (
        <FlatList
          data={filtered}
          keyExtractor={item => item.location_id}
          renderItem={({ item }) => (
            <TouchableOpacity
              style={styles.resultItem}
              onPress={() => navigation.navigate('SeatDetail', { clusterId: 'cl1' })}
            >
              <Ionicons name="location-outline" size={20} color={Colors.primary} />
              <View style={styles.resultText}>
                <Text style={styles.resultName}>{item.name}</Text>
                <Text style={styles.resultAddr}>{item.address}</Text>
              </View>
            </TouchableOpacity>
          )}
        />
      )}
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
  searchRow: {
    flexDirection: 'row', alignItems: 'center',
    paddingHorizontal: Spacing.lg, paddingVertical: Spacing.sm,
    borderBottomWidth: StyleSheet.hairlineWidth, borderBottomColor: Colors.border,
    gap: Spacing.sm,
  },
  input: { flex: 1, fontSize: FontSize.md, color: Colors.text, paddingVertical: Spacing.sm },
  section: { paddingHorizontal: Spacing.lg, paddingTop: Spacing.lg },
  sectionTitle: { fontSize: FontSize.sm, fontWeight: '600', color: Colors.textSecondary, marginBottom: Spacing.md },
  recentItem: { flexDirection: 'row', alignItems: 'center', gap: Spacing.sm, paddingVertical: Spacing.md },
  recentText: { fontSize: FontSize.md, color: Colors.text },
  resultItem: { flexDirection: 'row', alignItems: 'center', gap: Spacing.md, paddingHorizontal: Spacing.lg, paddingVertical: Spacing.md },
  resultText: { flex: 1 },
  resultName: { fontSize: FontSize.md, fontWeight: '600', color: Colors.text },
  resultAddr: { fontSize: FontSize.sm, color: Colors.textSecondary, marginTop: 2 },
});
