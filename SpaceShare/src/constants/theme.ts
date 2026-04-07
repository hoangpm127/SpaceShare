export const Colors = {
  primary: '#4F46E5', // Indigo Violet
  primaryDark: '#3730A3',
  primaryLight: '#EEF2FF',
  secondary: '#F59E0B',
  secondaryLight: '#FEF3C7',
  success: '#10B981', // Emerald Green
  successLight: '#D1FAE5',
  warning: '#F59E0B', // Amber
  warningLight: '#FEF3C7',
  error: '#EF4444', // Red
  errorLight: '#FEE2E2',
  background: '#F8FAFC', // Slate 50
  surface: '#FFFFFF', // White
  surfaceVariant: '#F1F5F9',
  border: '#E2E8F0',
  borderLight: '#F8FAFC',
  text: '#0F172A', // Slate 900
  textSecondary: '#64748B', // Slate 500
  textTertiary: '#94A3B8',
  textMuted: '#94A3B8', // alias for textTertiary
  textInverse: '#FFFFFF',
  overlay: 'rgba(15, 23, 42, 0.5)',
  shadow: 'rgba(79, 70, 229, 0.25)', // Primary shadow
  available: '#10B981', // Emerald Green
  busy: '#EF4444', // Red (or #9CA3AF)
  waiting: '#F59E0B', // Amber
  closed: '#9CA3AF', // Muted Gray
  streak: '#F59E0B',
  wallet: '#4F46E5',
};

export const Spacing = {
  xs: 4,
  sm: 8,
  md: 12,
  lg: 16,
  xl: 20,
  xxl: 24,
  xxxl: 32,
  section: 40,
};

export const FontSize = {
  xs: 12,    // Micro text
  sm: 14,
  md: 16,    // Body text
  lg: 18,    // Heading 2
  xl: 20,
  xxl: 24,   // Heading 1
  xxxl: 32,  // Display
  hero: 40,
};

export const BorderRadius = {
  sm: 8,
  md: 12,
  lg: 16, // Squircle / Card
  xl: 20, // Bottom sheet
  full: 999, // Pill shape
};

export const Shadow = {
  sm: {
    shadowColor: '#4F46E5',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.15,
    shadowRadius: 4,
    elevation: 2,
  },
  md: {
    shadowColor: '#4F46E5',
    shadowOffset: { width: 0, height: 4 },
    shadowOpacity: 0.25,
    shadowRadius: 12, // 0px 4px 12px rgba(79, 70, 229, 0.25)
    elevation: 4,
  },
  lg: {
    shadowColor: '#4F46E5',
    shadowOffset: { width: 0, height: 8 },
    shadowOpacity: 0.25,
    shadowRadius: 16,
    elevation: 8,
  },
};

export const StatusColors: Record<string, string> = {
  available: Colors.available,
  busy: Colors.busy,
  waiting: Colors.waiting,
  closed: Colors.closed,
};

export const StatusLabels: Record<string, string> = {
  available: 'Còn chỗ',
  busy: 'Hết chỗ',
  waiting: 'Chờ',
  closed: 'Đóng cửa',
};

export const AmenityIcons: Record<string, string> = {
  wifi: 'wifi',
  power: 'flash',
  quiet: 'volume-off',
  smoking: 'smoking-rooms',
  pet_friendly: 'pets',
  group: 'people',
  private: 'lock',
  '24h': 'schedule',
  parking: 'local-parking',
  ac: 'ac-unit',
};

export const VibeOptions = [
  'Yên tĩnh', 'Cà phê chill', 'Năng động', 'Thiên nhiên',
  'Tối giản', 'Ấm cúng', 'Hiện đại', 'Vintage',
];

export const GoalOptions = [
  'Deep work', 'Học bài', 'Họp online', 'Sáng tạo',
  'Brainstorm nhóm', 'Gặp đối tác', 'Đọc sách', 'Code',
];

export const AmenityOptions = [
  'Wifi mạnh', 'Ổ điện', 'Yên tĩnh', 'Hút thuốc',
  'Pet-friendly', 'Phòng nhóm', 'Riêng tư', '24/7',
  'Bãi xe', 'Điều hoà', 'Ánh sáng tốt', 'Bàn lớn',
];
