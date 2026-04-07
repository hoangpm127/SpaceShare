import React from 'react';
import { SafeAreaView, StyleSheet } from 'react-native';
import { Colors } from '../../constants/theme';
import EmptyState from '../../components/EmptyState';

// Screen #17: Search Empty State
export default function SearchEmptyScreen({ navigation }: any) {
  return (
    <SafeAreaView style={styles.container}>
      <EmptyState
        icon="search-outline"
        title="Không tìm thấy kết quả"
        message="Thử mở rộng bán kính tìm kiếm, bỏ bớt bộ lọc hoặc đổi sang chế độ Map/List."
        actionLabel="Thử lại"
        onAction={() => navigation.goBack()}
      />
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: Colors.background },
});
