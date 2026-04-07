import { create } from 'zustand';
import { User, Booking, Session, Wallet, Notification, Favorite, FilterState } from '../types';
import { mockUser, mockBookings, mockSessions, mockWallet, mockNotifications, mockFavorites } from '../data/mockData';

interface AppState {
  // Auth
  isAuthenticated: boolean;
  user: User | null;
  login: (phone: string) => void;
  logout: () => void;
  updateUser: (data: Partial<User>) => void;

  // Bookings
  bookings: Booking[];
  addBooking: (booking: Booking) => void;
  cancelBooking: (id: string) => void;

  // Sessions
  sessions: Session[];
  activeSession: Session | null;
  startSession: (session: Session) => void;
  endSession: (id: string) => void;

  // Wallet
  wallet: Wallet;
  topUp: (amount: number) => void;

  // Notifications
  notifications: Notification[];
  markNotificationRead: (id: string) => void;
  markAllRead: () => void;

  // Favorites
  favorites: Favorite[];
  toggleFavorite: (clusterId: string) => void;

  // Search
  filters: FilterState;
  setFilters: (filters: Partial<FilterState>) => void;
  resetFilters: () => void;
}

const defaultFilters: FilterState = {
  wifi: false,
  quiet: false,
  smoking: false,
  open_24h: false,
  power_outlet: false,
  group_friendly: false,
  private: false,
  pet_friendly: false,
  vibe: [],
  price_range: [0, 100000],
  radius_km: 5,
};

export const useAppStore = create<AppState>((set, get) => ({
  // Auth
  isAuthenticated: false,
  user: null,
  login: () => set({ isAuthenticated: true, user: mockUser }),
  logout: () => set({ isAuthenticated: false, user: null }),
  updateUser: (data) => set((s) => ({ user: s.user ? { ...s.user, ...data } : null })),

  // Bookings
  bookings: mockBookings,
  addBooking: (booking) => set((s) => ({ bookings: [...s.bookings, booking] })),
  cancelBooking: (id) => set((s) => ({ bookings: s.bookings.map(b => b.booking_id === id ? { ...b, status: 'cancelled' as const } : b) })),

  // Sessions
  sessions: mockSessions,
  activeSession: mockSessions.find(s => s.status === 'active') || null,
  startSession: (session) => set((s) => ({ sessions: [...s.sessions, session], activeSession: session })),
  endSession: (id) => set((s) => ({
    sessions: s.sessions.map(ses => ses.session_id === id ? { ...ses, status: 'completed' as const } : ses),
    activeSession: s.activeSession?.session_id === id ? null : s.activeSession,
  })),

  // Wallet
  wallet: mockWallet,
  topUp: (amount) => set((s) => ({ wallet: { ...s.wallet, balance: s.wallet.balance + amount } })),

  // Notifications
  notifications: mockNotifications,
  markNotificationRead: (id) => set((s) => ({ notifications: s.notifications.map(n => n.notification_id === id ? { ...n, read_at: new Date().toISOString() } : n) })),
  markAllRead: () => set((s) => ({ notifications: s.notifications.map(n => ({ ...n, read_at: new Date().toISOString() })) })),

  // Favorites
  favorites: mockFavorites,
  toggleFavorite: (clusterId) => set((s) => {
    const exists = s.favorites.find(f => f.cluster_id === clusterId);
    return {
      favorites: exists
        ? s.favorites.filter(f => f.cluster_id !== clusterId)
        : [...s.favorites, { favorite_id: `fav-${Date.now()}`, user_id: s.user?.user_id || '', location_id: '', cluster_id: clusterId, purpose_tag: '' }],
    };
  }),

  // Search
  filters: defaultFilters,
  setFilters: (filters) => set((s) => ({ filters: { ...s.filters, ...filters } })),
  resetFilters: () => set({ filters: defaultFilters }),
}));
