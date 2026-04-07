import React, { useEffect } from 'react';
import { View, Text, StyleSheet } from 'react-native';
import { Colors, FontSize } from '../../constants/theme';

// Screen #1: Splash Screen
export default function SplashScreen({ navigation }: any) {
  useEffect(() => {
    const timer = setTimeout(() => navigation.replace('Welcome'), 2000);
    return () => clearTimeout(timer);
  }, []);

  return (
    <View style={styles.container}>
      <View style={styles.logoCircle}>
        <Text style={styles.logoText}>S</Text>
      </View>
      <Text style={styles.appName}>Space Share</Text>
      <Text style={styles.tagline}>Tìm chỗ ngồi — Đặt ngay — Làm việc</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1, backgroundColor: Colors.primary,
    justifyContent: 'center', alignItems: 'center',
  },
  logoCircle: {
    width: 100, height: 100, borderRadius: 50,
    backgroundColor: 'rgba(255,255,255,0.2)',
    justifyContent: 'center', alignItems: 'center', marginBottom: 20,
  },
  logoText: { fontSize: 48, fontWeight: '900', color: '#fff' },
  appName: { fontSize: FontSize.xxxl, fontWeight: '800', color: '#fff', marginBottom: 8 },
  tagline: { fontSize: FontSize.md, color: 'rgba(255,255,255,0.8)' },
});
