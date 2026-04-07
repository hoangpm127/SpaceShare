import {
  User, Location, Zone, SeatCluster, Booking, Session,
  Wallet, WalletLedger, Review, Favorite, Notification, SeatSwitchRequest,
} from '../types';

export const mockUser: User = {
  user_id: 'u1',
  name: 'Minh Anh',
  phone: '0901234567',
  email: 'minhanh@email.com',
  avatar: '',
  persona: 'freelancer',
  home_location: { id: 'sl1', label: 'Nhà', address: '12 Trần Duy Hưng, Cầu Giấy', lat: 21.0085, lng: 105.7942 },
  work_location: { id: 'sl2', label: 'Công ty', address: '1 Hoàng Đạo Thuý, Thanh Xuân', lat: 21.0025, lng: 105.8012 },
  preference_profile_id: 'pp1',
};

export const mockLocations: Location[] = [
  {
    location_id: 'loc1', partner_id: 'p1', name: 'The Coffee House - Trần Duy Hưng',
    address: '45 Trần Duy Hưng, Cầu Giấy, Hà Nội', lat: 21.0080, lng: 105.7960,
    open_hours: '07:00 - 23:00', rules: ['Không mang đồ ăn ngoài', 'Giữ yên tĩnh khu Deep Work'],
    amenities: ['wifi', 'power', 'ac', 'quiet'], images: [], rating: 4.5, review_count: 128, distance_km: 0.5, eta_minutes: 5,
  },
  {
    location_id: 'loc2', partner_id: 'p2', name: 'Highlands Coffee - Láng Hạ',
    address: '68 Láng Hạ, Đống Đa, Hà Nội', lat: 21.0150, lng: 105.8180,
    open_hours: '06:30 - 22:30', rules: ['Không hút thuốc trong nhà'],
    amenities: ['wifi', 'power', 'parking'], images: [], rating: 4.2, review_count: 95, distance_km: 1.2, eta_minutes: 10,
  },
  {
    location_id: 'loc3', partner_id: 'p3', name: 'Cộng Cà Phê - Nguyễn Chí Thanh',
    address: '32 Nguyễn Chí Thanh, Đống Đa, Hà Nội', lat: 21.0230, lng: 105.8100,
    open_hours: '07:00 - 23:30', rules: [],
    amenities: ['wifi', 'power', 'smoking', 'pet_friendly'], images: [], rating: 4.3, review_count: 210, distance_km: 1.8, eta_minutes: 14,
  },
  {
    location_id: 'loc4', partner_id: 'p4', name: 'Phúc Long - Cầu Giấy',
    address: '10 Cầu Giấy, Hà Nội', lat: 21.0310, lng: 105.7920,
    open_hours: '07:00 - 22:00', rules: [],
    amenities: ['wifi', 'power', 'ac', 'group'], images: [], rating: 4.0, review_count: 67, distance_km: 2.3, eta_minutes: 18,
  },
  {
    location_id: 'loc5', partner_id: 'p5', name: 'Tranquil Workspace',
    address: '5 Nguyễn Thái Học, Ba Đình, Hà Nội', lat: 21.0340, lng: 105.8350,
    open_hours: '00:00 - 23:59', rules: ['Giữ yên tĩnh', 'Không gọi điện trong open space'],
    amenities: ['wifi', 'power', 'quiet', 'private', '24h'], images: [], rating: 4.7, review_count: 55, distance_km: 3.0, eta_minutes: 22,
  },
];

export const mockZones: Zone[] = [
  { zone_id: 'z1', location_id: 'loc1', name: 'Open Space', type: 'open', capacity: 30, noise_profile: 'moderate' },
  { zone_id: 'z2', location_id: 'loc1', name: 'Deep Work Corner', type: 'semi_private', capacity: 10, noise_profile: 'quiet' },
  { zone_id: 'z3', location_id: 'loc1', name: 'Phòng họp nhóm', type: 'group_room', capacity: 8, noise_profile: 'moderate' },
  { zone_id: 'z4', location_id: 'loc2', name: 'Tầng 1 - Mở', type: 'open', capacity: 25, noise_profile: 'lively' },
  { zone_id: 'z5', location_id: 'loc2', name: 'Tầng 2 - Yên tĩnh', type: 'semi_private', capacity: 15, noise_profile: 'quiet' },
];

export const mockClusters: SeatCluster[] = [
  {
    cluster_id: 'cl1', zone_id: 'z1', location_id: 'loc1', display_name: 'Bàn cá nhân cửa sổ',
    capacity_total: 8, available_count: 5, busy_count: 2, waiting_count: 1,
    amenity_tags: ['wifi', 'power', 'quiet'], vibe_tags: ['Yên tĩnh', 'Ánh sáng tự nhiên'],
    map_lat: 21.0081, map_lng: 105.7961, price_per_hour: 25000, status: 'available', fit_score: 92,
  },
  {
    cluster_id: 'cl2', zone_id: 'z2', location_id: 'loc1', display_name: 'Deep Work Pod',
    capacity_total: 6, available_count: 2, busy_count: 4, waiting_count: 0,
    amenity_tags: ['wifi', 'power', 'quiet', 'private'], vibe_tags: ['Tối giản', 'Tập trung'],
    map_lat: 21.0082, map_lng: 105.7963, price_per_hour: 35000, status: 'available', fit_score: 88,
  },
  {
    cluster_id: 'cl3', zone_id: 'z3', location_id: 'loc1', display_name: 'Phòng nhóm 4-8 người',
    capacity_total: 2, available_count: 1, busy_count: 1, waiting_count: 0,
    amenity_tags: ['wifi', 'power', 'group'], vibe_tags: ['Brainstorm', 'Họp nhóm'],
    map_lat: 21.0079, map_lng: 105.7959, price_per_hour: 80000, status: 'available', fit_score: 70,
  },
  {
    cluster_id: 'cl4', zone_id: 'z4', location_id: 'loc2', display_name: 'Bàn dài chung',
    capacity_total: 12, available_count: 7, busy_count: 3, waiting_count: 2,
    amenity_tags: ['wifi', 'power'], vibe_tags: ['Năng động', 'Xã hội'],
    map_lat: 21.0151, map_lng: 105.8181, price_per_hour: 20000, status: 'available', fit_score: 75,
  },
  {
    cluster_id: 'cl5', zone_id: 'z5', location_id: 'loc2', display_name: 'Ghế sofa yên tĩnh T2',
    capacity_total: 6, available_count: 0, busy_count: 6, waiting_count: 0,
    amenity_tags: ['wifi', 'quiet'], vibe_tags: ['Ấm cúng', 'Yên tĩnh'],
    map_lat: 21.0152, map_lng: 105.8182, price_per_hour: 30000, status: 'busy', fit_score: 85,
  },
  {
    cluster_id: 'cl6', zone_id: 'z4', location_id: 'loc3', display_name: 'Bàn vintage gần cửa',
    capacity_total: 10, available_count: 4, busy_count: 5, waiting_count: 1,
    amenity_tags: ['wifi', 'power', 'smoking'], vibe_tags: ['Vintage', 'Cà phê chill'],
    map_lat: 21.0231, map_lng: 105.8101, price_per_hour: 22000, status: 'available', fit_score: 80,
  },
  {
    cluster_id: 'cl7', zone_id: 'z4', location_id: 'loc4', display_name: 'Bàn nhóm rộng',
    capacity_total: 4, available_count: 2, busy_count: 2, waiting_count: 0,
    amenity_tags: ['wifi', 'power', 'group', 'ac'], vibe_tags: ['Hiện đại'],
    map_lat: 21.0311, map_lng: 105.7921, price_per_hour: 60000, status: 'available', fit_score: 65,
  },
  {
    cluster_id: 'cl8', zone_id: 'z4', location_id: 'loc5', display_name: 'Private Booth 24/7',
    capacity_total: 5, available_count: 3, busy_count: 2, waiting_count: 0,
    amenity_tags: ['wifi', 'power', 'quiet', 'private', '24h'], vibe_tags: ['Tối giản', 'Tập trung'],
    map_lat: 21.0341, map_lng: 105.8351, price_per_hour: 45000, status: 'available', fit_score: 95,
  },
];

export const mockBookings: Booking[] = [
  {
    booking_id: 'b1', user_id: 'u1', location_id: 'loc1', cluster_id: 'cl1',
    booking_date: '2026-03-10', start_time: '14:00', end_time: '17:00',
    status: 'confirmed', payment_status: 'paid', total_amount: 75000,
    location: mockLocations[0], cluster: mockClusters[0],
  },
  {
    booking_id: 'b2', user_id: 'u1', location_id: 'loc2', cluster_id: 'cl4',
    booking_date: '2026-03-11', start_time: '09:00', end_time: '12:00',
    status: 'confirmed', payment_status: 'paid', total_amount: 60000,
    location: mockLocations[1], cluster: mockClusters[3],
  },
];

export const mockSessions: Session[] = [
  {
    session_id: 's1', booking_id: 'b1', user_id: 'u1', current_cluster_id: 'cl1',
    checkin_at: '2026-03-10T14:05:00', switch_count: 0, status: 'active',
    location: mockLocations[0], cluster: mockClusters[0], duration_minutes: 120, total_cost: 75000,
  },
];

export const mockWallet: Wallet = {
  wallet_id: 'w1', user_id: 'u1', balance: 250000, status: 'active',
};

export const mockLedger: WalletLedger[] = [
  { ledger_id: 'l1', wallet_id: 'w1', type: 'top_up', amount: 200000, created_at: '2026-03-08T10:00:00', description: 'Nạp tiền vào ví' },
  { ledger_id: 'l2', wallet_id: 'w1', type: 'payment', amount: -75000, related_booking_id: 'b1', created_at: '2026-03-10T14:00:00', description: 'Thanh toán booking #b1' },
  { ledger_id: 'l3', wallet_id: 'w1', type: 'top_up', amount: 300000, created_at: '2026-03-09T15:00:00', description: 'Nạp tiền vào ví' },
  { ledger_id: 'l4', wallet_id: 'w1', type: 'refund', amount: 25000, related_session_id: 's1', created_at: '2026-03-07T18:00:00', description: 'Hoàn tiền đổi chỗ' },
  { ledger_id: 'l5', wallet_id: 'w1', type: 'payment', amount: -60000, related_booking_id: 'b2', created_at: '2026-03-06T09:00:00', description: 'Thanh toán booking #b2' },
];

export const mockReviews: Review[] = [
  {
    review_id: 'r1', user_id: 'u2', location_id: 'loc1', cluster_id: 'cl1',
    wifi_score: 5, noise_score: 4, seat_score: 5, privacy_score: 3, comment: 'Wifi rất mạnh, chỗ ngồi thoải mái, ánh sáng đẹp.',
    created_at: '2026-03-08', user_name: 'Thanh Hà', user_avatar: '',
  },
  {
    review_id: 'r2', user_id: 'u3', location_id: 'loc1', cluster_id: 'cl2',
    wifi_score: 5, noise_score: 5, seat_score: 4, privacy_score: 5, comment: 'Deep work pod rất yên tĩnh, phù hợp code cả ngày.',
    created_at: '2026-03-07', user_name: 'Văn Tùng', user_avatar: '',
  },
  {
    review_id: 'r3', user_id: 'u4', location_id: 'loc2', cluster_id: 'cl4',
    wifi_score: 4, noise_score: 3, seat_score: 4, privacy_score: 2, comment: 'Không gian mở, hơi ồn nhưng tiện lợi.',
    created_at: '2026-03-05', user_name: 'Phương Linh', user_avatar: '',
  },
];

export const mockFavorites: Favorite[] = [
  { favorite_id: 'f1', user_id: 'u1', location_id: 'loc1', cluster_id: 'cl1', purpose_tag: 'Deep work', location: mockLocations[0], cluster: mockClusters[0] },
  { favorite_id: 'f2', user_id: 'u1', location_id: 'loc5', cluster_id: 'cl8', purpose_tag: 'Làm đêm', location: mockLocations[4], cluster: mockClusters[7] },
];

export const mockNotifications: Notification[] = [
  {
    notification_id: 'n1', user_id: 'u1', type: 'session', title: 'Phiên sắp kết thúc',
    body: 'Phiên của bạn tại The Coffee House còn 15 phút. Bạn muốn gia hạn?',
    payload: { session_id: 's1' }, created_at: '2026-03-10T16:45:00',
  },
  {
    notification_id: 'n2', user_id: 'u1', type: 'ai_suggestion', title: 'Gợi ý cho bạn',
    body: 'Deep Work Pod tại The Coffee House đang có 2 chỗ trống, phù hợp 92% với bạn.',
    payload: { cluster_id: 'cl2' }, created_at: '2026-03-10T08:00:00',
  },
  {
    notification_id: 'n3', user_id: 'u1', type: 'favorite_update', title: 'Chỗ yêu thích còn trống',
    body: 'Private Booth 24/7 tại Tranquil Workspace đang có 3 chỗ.',
    payload: { cluster_id: 'cl8' }, created_at: '2026-03-09T20:00:00',
  },
  {
    notification_id: 'n4', user_id: 'u1', type: 'payment', title: 'Thanh toán thành công',
    body: 'Bạn đã thanh toán 75.000đ cho booking #b1.',
    payload: { booking_id: 'b1' }, created_at: '2026-03-10T14:00:00',
  },
  {
    notification_id: 'n5', user_id: 'u1', type: 'promotion', title: 'Ưu đãi cuối tuần',
    body: 'Giảm 20% cho tất cả Deep Work Pod vào Chủ nhật!',
    payload: {}, created_at: '2026-03-08T10:00:00',
  },
  {
    notification_id: 'n6', user_id: 'u1', type: 'system', title: 'Cập nhật ứng dụng',
    body: 'Phiên bản mới 1.1 đã ra mắt với nhiều cải tiến.',
    payload: {}, created_at: '2026-03-07T12:00:00',
  },
];

export const mockSwitchOptions: SeatCluster[] = [
  { ...mockClusters[1], fit_score: 90 },
  { ...mockClusters[2], fit_score: 72 },
];

export const mockSwitchRequest: SeatSwitchRequest = {
  switch_request_id: 'sw1', session_id: 's1', from_cluster_id: 'cl1', to_cluster_id: 'cl2',
  delta_amount: 10000, status: 'pending', confirmation_deadline: '2026-03-10T17:00:00',
  from_cluster: mockClusters[0], to_cluster: mockClusters[1],
};

export function formatCurrency(amount: number): string {
  return amount.toLocaleString('vi-VN') + 'đ';
}

export function formatTime(isoString: string): string {
  const d = new Date(isoString);
  return d.toLocaleTimeString('vi-VN', { hour: '2-digit', minute: '2-digit' });
}

export function formatDate(isoString: string): string {
  const d = new Date(isoString);
  return d.toLocaleDateString('vi-VN', { day: '2-digit', month: '2-digit', year: 'numeric' });
}
