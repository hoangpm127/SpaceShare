import '../models/models.dart';

// ==================== Mock Locations ====================
final mockLocations = [
  // ── Hoàn Kiếm (dense center) ──
  const LocationModel(
    locationId: 'loc1', name: 'The Coffee House - Đinh Tiên Hoàng',
    address: '45 Đinh Tiên Hoàng, Hoàn Kiếm, Hà Nội',
    lat: 21.0285, lng: 105.8542, openHours: '07:00 - 23:00',
    amenities: ['wifi', 'power', 'pet_friendly'],
    images: [], rating: 4.6, reviewCount: 238, distanceKm: 1.2, etaMinutes: 8,
  ),
  // ── Hai Bà Trưng ──
  const LocationModel(
    locationId: 'loc2', name: 'Cộng Cà Phê - Triệu Việt Vương',
    address: '12 Triệu Việt Vương, Hai Bà Trưng, Hà Nội',
    lat: 21.0198, lng: 105.8498, openHours: '07:30 - 22:30',
    amenities: ['wifi', 'quiet'], images: [], rating: 4.4, reviewCount: 184,
    distanceKm: 2.1, etaMinutes: 13,
  ),
  // ── Tây Hồ ──
  const LocationModel(
    locationId: 'loc3', name: 'Toong Coworking - Tây Hồ',
    address: '106 Xuân Diệu, Tây Hồ, Hà Nội',
    lat: 21.0489, lng: 105.8426, openHours: '08:00 - 21:00',
    amenities: ['wifi', 'power', 'group', 'private'],
    images: [], rating: 4.8, reviewCount: 312, distanceKm: 3.5, etaMinutes: 20,
  ),
  // ── Hai Bà Trưng ──
  const LocationModel(
    locationId: 'loc4', name: 'Highlands Coffee - Vincom',
    address: '191 Bà Triệu, Hai Bà Trưng, Hà Nội',
    lat: 21.0117, lng: 105.8481, openHours: '07:00 - 22:00',
    amenities: ['wifi', 'ac'], images: [], rating: 4.2, reviewCount: 95,
    distanceKm: 2.8, etaMinutes: 16,
  ),
  // ── Nam Từ Liêm ──
  const LocationModel(
    locationId: 'loc5', name: 'FPT Polytechnic Library – đêm',
    address: '13 Trịnh Văn Bô, Nam Từ Liêm, Hà Nội',
    lat: 21.0246, lng: 105.7764, openHours: '00:00 - 23:59',
    amenities: ['wifi', 'power', 'quiet', '24h'],
    images: [], rating: 4.5, reviewCount: 421, distanceKm: 5.3, etaMinutes: 28,
  ),
  // ── Cầu Giấy ──
  const LocationModel(
    locationId: 'loc6', name: 'Work+ Coworking - Cầu Giấy',
    address: '24 Hoàng Quốc Việt, Cầu Giấy, Hà Nội',
    lat: 21.0402, lng: 105.7983, openHours: '07:00 - 22:00',
    amenities: ['wifi', 'power', 'group', 'ac', 'quiet'],
    images: [], rating: 4.7, reviewCount: 519, distanceKm: 4.1, etaMinutes: 22,
  ),
  // ── Ba Đình ──
  const LocationModel(
    locationId: 'loc7', name: 'Dreamplex Hanoi - Ba Đình',
    address: '6 Đặng Dung, Ba Đình, Hà Nội',
    lat: 21.0351, lng: 105.8353, openHours: '08:00 - 22:00',
    amenities: ['wifi', 'power', 'private', 'group', 'ac'],
    images: [], rating: 4.9, reviewCount: 647, distanceKm: 2.3, etaMinutes: 14,
  ),
  // ── Đống Đa ──
  const LocationModel(
    locationId: 'loc8', name: 'Urban Station - Hoàng Cầu',
    address: '4 Hoàng Cầu, Đống Đa, Hà Nội',
    lat: 21.0241, lng: 105.8308, openHours: '07:00 - 23:00',
    amenities: ['wifi', 'power', 'pet_friendly'],
    images: [], rating: 4.3, reviewCount: 203, distanceKm: 2.0, etaMinutes: 12,
  ),
  // ── Cầu Giấy ──
  const LocationModel(
    locationId: 'loc9', name: 'BEWORK - Duy Tân',
    address: '11 Duy Tân, Cầu Giấy, Hà Nội',
    lat: 21.0338, lng: 105.7864, openHours: '07:00 - 22:00',
    amenities: ['wifi', 'power', 'group', 'ac', 'quiet', 'private'],
    images: [], rating: 4.6, reviewCount: 380, distanceKm: 4.8, etaMinutes: 27,
  ),
  // ── Ba Đình ──
  const LocationModel(
    locationId: 'loc10', name: 'MindX Space - Kim Mã',
    address: '137 Nguyễn Thái Học, Ba Đình, Hà Nội',
    lat: 21.0318, lng: 105.8412, openHours: '08:00 - 21:30',
    amenities: ['wifi', 'power', 'quiet', 'ac'],
    images: [], rating: 4.5, reviewCount: 291, distanceKm: 1.8, etaMinutes: 11,
  ),
  // ── Hoàn Kiếm – thêm ──
  const LocationModel(
    locationId: 'loc11', name: 'Nestcoffee - Tràng Tiền',
    address: '28 Tràng Tiền, Hoàn Kiếm, Hà Nội',
    lat: 21.0312, lng: 105.8568, openHours: '07:30 - 22:00',
    amenities: ['wifi', 'ac', 'quiet'],
    images: [], rating: 4.5, reviewCount: 176, distanceKm: 1.4, etaMinutes: 9,
  ),
  const LocationModel(
    locationId: 'loc12', name: 'Runam Café - Lý Thái Tổ',
    address: '6 Lý Thái Tổ, Hoàn Kiếm, Hà Nội',
    lat: 21.0265, lng: 105.8518, openHours: '07:00 - 22:30',
    amenities: ['wifi', 'ac', 'pet_friendly'],
    images: [], rating: 4.4, reviewCount: 210, distanceKm: 1.0, etaMinutes: 7,
  ),
  const LocationModel(
    locationId: 'loc13', name: 'The Hive Workspace - Hàng Bài',
    address: '11 Hàng Bài, Hoàn Kiếm, Hà Nội',
    lat: 21.0291, lng: 105.8477, openHours: '08:00 - 21:00',
    amenities: ['wifi', 'power', 'quiet', 'ac', 'private'],
    images: [], rating: 4.7, reviewCount: 145, distanceKm: 1.1, etaMinutes: 7,
  ),
  const LocationModel(
    locationId: 'loc14', name: 'Cà Phê Phố Cổ - Hàng Gai',
    address: '33 Hàng Gai, Hoàn Kiếm, Hà Nội',
    lat: 21.0348, lng: 105.8503, openHours: '07:00 - 23:00',
    amenities: ['wifi', 'pet_friendly'],
    images: [], rating: 4.3, reviewCount: 308, distanceKm: 1.5, etaMinutes: 10,
  ),
  // ── Đống Đa – thêm ──
  const LocationModel(
    locationId: 'loc15', name: 'Workshop Café - Tây Sơn',
    address: '62 Tây Sơn, Đống Đa, Hà Nội',
    lat: 21.0178, lng: 105.8348, openHours: '07:00 - 22:00',
    amenities: ['wifi', 'power', 'ac'],
    images: [], rating: 4.2, reviewCount: 127, distanceKm: 2.5, etaMinutes: 15,
  ),
  const LocationModel(
    locationId: 'loc16', name: 'GreenHub Café - Xã Đàn',
    address: '18 Xã Đàn, Đống Đa, Hà Nội',
    lat: 21.0212, lng: 105.8378, openHours: '07:30 - 22:00',
    amenities: ['wifi', 'ac', 'quiet'],
    images: [], rating: 4.3, reviewCount: 98, distanceKm: 2.2, etaMinutes: 14,
  ),
  const LocationModel(
    locationId: 'loc17', name: 'MocaWork - Ô Chợ Dừa',
    address: '9 Ô Chợ Dừa, Đống Đa, Hà Nội',
    lat: 21.0248, lng: 105.8368, openHours: '07:00 - 22:00',
    amenities: ['wifi', 'power', 'group', 'ac'],
    images: [], rating: 4.5, reviewCount: 162, distanceKm: 1.9, etaMinutes: 12,
  ),
  const LocationModel(
    locationId: 'loc18', name: 'Round Square - Đặng Văn Ngữ',
    address: '35 Đặng Văn Ngữ, Đống Đa, Hà Nội',
    lat: 21.0148, lng: 105.8272, openHours: '08:00 - 22:00',
    amenities: ['wifi', 'ac', 'pet_friendly'],
    images: [], rating: 4.1, reviewCount: 84, distanceKm: 3.2, etaMinutes: 19,
  ),
  const LocationModel(
    locationId: 'loc19', name: 'Book & Brew - Văn Miếu',
    address: '78 Quốc Tử Giám, Đống Đa, Hà Nội',
    lat: 21.0232, lng: 105.8438, openHours: '08:00 - 21:00',
    amenities: ['wifi', 'quiet', 'ac'],
    images: [], rating: 4.6, reviewCount: 215, distanceKm: 1.7, etaMinutes: 11,
  ),
  // ── Ba Đình – thêm ──
  const LocationModel(
    locationId: 'loc20', name: 'Seoul Garden Workspace - Liễu Giai',
    address: '24 Liễu Giai, Ba Đình, Hà Nội',
    lat: 21.0382, lng: 105.8302, openHours: '08:00 - 22:00',
    amenities: ['wifi', 'power', 'ac', 'quiet'],
    images: [], rating: 4.5, reviewCount: 134, distanceKm: 2.6, etaMinutes: 15,
  ),
  const LocationModel(
    locationId: 'loc21', name: 'Workspace79 - Kim Mã',
    address: '79 Kim Mã, Ba Đình, Hà Nội',
    lat: 21.0331, lng: 105.8358, openHours: '07:00 - 21:30',
    amenities: ['wifi', 'power', 'group', 'ac', 'private'],
    images: [], rating: 4.6, reviewCount: 271, distanceKm: 2.1, etaMinutes: 13,
  ),
  const LocationModel(
    locationId: 'loc22', name: 'Giảng Võ Hub',
    address: '140 Giảng Võ, Ba Đình, Hà Nội',
    lat: 21.0362, lng: 105.8452, openHours: '07:30 - 22:00',
    amenities: ['wifi', 'power', 'ac'],
    images: [], rating: 4.3, reviewCount: 109, distanceKm: 1.6, etaMinutes: 10,
  ),
  // ── Tây Hồ – thêm ──
  const LocationModel(
    locationId: 'loc23', name: 'Westlake Coffee - Quảng An',
    address: '8 Quảng An, Tây Hồ, Hà Nội',
    lat: 21.0612, lng: 105.8382, openHours: '07:00 - 23:00',
    amenities: ['wifi', 'ac', 'pet_friendly'],
    images: [], rating: 4.7, reviewCount: 492, distanceKm: 4.8, etaMinutes: 26,
  ),
  const LocationModel(
    locationId: 'loc24', name: 'Hồ Tây Hub - Xuân Diệu',
    address: '52 Xuân Diệu, Tây Hồ, Hà Nội',
    lat: 21.0462, lng: 105.8471, openHours: '08:00 - 22:00',
    amenities: ['wifi', 'power', 'group', 'ac'],
    images: [], rating: 4.6, reviewCount: 231, distanceKm: 3.8, etaMinutes: 21,
  ),
  const LocationModel(
    locationId: 'loc25', name: 'Nghi Tàm Garden Café',
    address: '22 Nghi Tàm, Tây Hồ, Hà Nội',
    lat: 21.0532, lng: 105.8482, openHours: '07:00 - 22:00',
    amenities: ['wifi', 'pet_friendly', 'ac'],
    images: [], rating: 4.4, reviewCount: 167, distanceKm: 4.2, etaMinutes: 23,
  ),
  const LocationModel(
    locationId: 'loc26', name: 'Nhật Tân Workspace',
    address: '15 Nhật Tân, Tây Hồ, Hà Nội',
    lat: 21.0681, lng: 105.8302, openHours: '08:00 - 21:00',
    amenities: ['wifi', 'power', 'quiet', 'ac'],
    images: [], rating: 4.4, reviewCount: 88, distanceKm: 5.5, etaMinutes: 30,
  ),
  // ── Cầu Giấy – thêm ──
  const LocationModel(
    locationId: 'loc27', name: 'SkyWork - Trần Thái Tông',
    address: '15 Trần Thái Tông, Cầu Giấy, Hà Nội',
    lat: 21.0352, lng: 105.8058, openHours: '07:00 - 22:00',
    amenities: ['wifi', 'power', 'group', 'ac', 'quiet'],
    images: [], rating: 4.5, reviewCount: 318, distanceKm: 3.9, etaMinutes: 22,
  ),
  const LocationModel(
    locationId: 'loc28', name: 'Cộng Cà Phê - Cầu Giấy',
    address: '40 Cầu Giấy, Cầu Giấy, Hà Nội',
    lat: 21.0282, lng: 105.8008, openHours: '07:30 - 22:30',
    amenities: ['wifi', 'ac'],
    images: [], rating: 4.3, reviewCount: 143, distanceKm: 4.5, etaMinutes: 25,
  ),
  const LocationModel(
    locationId: 'loc29', name: 'Hub Center - Dịch Vọng',
    address: '5 Dịch Vọng Hậu, Cầu Giấy, Hà Nội',
    lat: 21.0441, lng: 105.7921, openHours: '08:00 - 22:00',
    amenities: ['wifi', 'power', 'group', 'ac', 'private'],
    images: [], rating: 4.7, reviewCount: 406, distanceKm: 4.3, etaMinutes: 24,
  ),
  // ── Nam Từ Liêm – thêm ──
  const LocationModel(
    locationId: 'loc30', name: 'Vinhomes Office Space - Mỹ Đình',
    address: '72 Mỹ Đình, Nam Từ Liêm, Hà Nội',
    lat: 21.0188, lng: 105.7702, openHours: '08:00 - 21:00',
    amenities: ['wifi', 'power', 'group', 'ac', 'private', 'quiet'],
    images: [], rating: 4.7, reviewCount: 356, distanceKm: 6.2, etaMinutes: 34,
  ),
  const LocationModel(
    locationId: 'loc31', name: 'StudyBox - Mỹ Đình',
    address: '4 Lê Đức Thọ, Nam Từ Liêm, Hà Nội',
    lat: 21.0302, lng: 105.7828, openHours: '07:00 - 23:00',
    amenities: ['wifi', 'power', 'quiet', 'ac'],
    images: [], rating: 4.4, reviewCount: 198, distanceKm: 5.0, etaMinutes: 28,
  ),
  const LocationModel(
    locationId: 'loc32', name: 'MediaCity Work - Mễ Trì',
    address: '2 Mễ Trì Thượng, Nam Từ Liêm, Hà Nội',
    lat: 21.0222, lng: 105.7862, openHours: '08:00 - 22:00',
    amenities: ['wifi', 'power', 'ac'],
    images: [], rating: 4.3, reviewCount: 121, distanceKm: 5.5, etaMinutes: 30,
  ),
  // ── Bắc Từ Liêm ──
  const LocationModel(
    locationId: 'loc33', name: 'Hub North - Cổ Nhuế',
    address: '68 Cổ Nhuế, Bắc Từ Liêm, Hà Nội',
    lat: 21.0602, lng: 105.7858, openHours: '07:00 - 22:00',
    amenities: ['wifi', 'power', 'group', 'ac', 'quiet'],
    images: [], rating: 4.5, reviewCount: 173, distanceKm: 5.8, etaMinutes: 32,
  ),
  const LocationModel(
    locationId: 'loc34', name: 'Worktime - Phạm Văn Đồng',
    address: '36 Phạm Văn Đồng, Bắc Từ Liêm, Hà Nội',
    lat: 21.0552, lng: 105.8062, openHours: '07:00 - 22:00',
    amenities: ['wifi', 'power', 'ac'],
    images: [], rating: 4.2, reviewCount: 94, distanceKm: 4.9, etaMinutes: 27,
  ),
  const LocationModel(
    locationId: 'loc35', name: 'Minh Khai Café',
    address: '15 Minh Khai, Bắc Từ Liêm, Hà Nội',
    lat: 21.0631, lng: 105.7961, openHours: '07:00 - 22:30',
    amenities: ['wifi', 'ac'],
    images: [], rating: 4.1, reviewCount: 72, distanceKm: 6.0, etaMinutes: 33,
  ),
  // ── Long Biên ──
  const LocationModel(
    locationId: 'loc36', name: 'NewWork - Long Biên',
    address: '23 Nguyễn Văn Cừ, Long Biên, Hà Nội',
    lat: 21.0401, lng: 105.8908, openHours: '07:00 - 22:00',
    amenities: ['wifi', 'power', 'group', 'ac', 'quiet'],
    images: [], rating: 4.4, reviewCount: 189, distanceKm: 4.8, etaMinutes: 27,
  ),
  const LocationModel(
    locationId: 'loc37', name: 'Sunrise Café - Sài Đồng',
    address: '8 Sài Đồng, Long Biên, Hà Nội',
    lat: 21.0258, lng: 105.8858, openHours: '06:30 - 22:00',
    amenities: ['wifi', 'ac'],
    images: [], rating: 4.2, reviewCount: 115, distanceKm: 5.2, etaMinutes: 30,
  ),
  const LocationModel(
    locationId: 'loc38', name: 'The Garden - Long Biên',
    address: '3 Phúc Đồng, Long Biên, Hà Nội',
    lat: 21.0508, lng: 105.8962, openHours: '08:00 - 23:00',
    amenities: ['wifi', 'power', 'pet_friendly', 'ac'],
    images: [], rating: 4.5, reviewCount: 243, distanceKm: 5.6, etaMinutes: 31,
  ),
  const LocationModel(
    locationId: 'loc39', name: 'EastHub - Gia Lâm',
    address: '12 Cổ Bi, Gia Lâm, Hà Nội',
    lat: 21.0182, lng: 105.9002, openHours: '08:00 - 21:00',
    amenities: ['wifi', 'power', 'quiet', 'ac'],
    images: [], rating: 4.3, reviewCount: 76, distanceKm: 5.8, etaMinutes: 32,
  ),
  // ── Hoàng Mai ──
  const LocationModel(
    locationId: 'loc40', name: 'StudyBox - Giải Phóng',
    address: '112 Giải Phóng, Hoàng Mai, Hà Nội',
    lat: 20.9958, lng: 105.8458, openHours: '07:00 - 23:59',
    amenities: ['wifi', 'power', 'quiet', 'ac', '24h'],
    images: [], rating: 4.4, reviewCount: 287, distanceKm: 3.5, etaMinutes: 20,
  ),
  const LocationModel(
    locationId: 'loc41', name: 'Harvest Coffee - Tương Mai',
    address: '56 Tương Mai, Hoàng Mai, Hà Nội',
    lat: 21.0008, lng: 105.8532, openHours: '07:00 - 22:00',
    amenities: ['wifi', 'ac', 'pet_friendly'],
    images: [], rating: 4.3, reviewCount: 148, distanceKm: 3.0, etaMinutes: 18,
  ),
  const LocationModel(
    locationId: 'loc42', name: 'WorkNest - Mai Động',
    address: '8 Mai Động, Hoàng Mai, Hà Nội',
    lat: 21.0092, lng: 105.8692, openHours: '08:00 - 22:00',
    amenities: ['wifi', 'power', 'ac'],
    images: [], rating: 4.2, reviewCount: 93, distanceKm: 4.1, etaMinutes: 23,
  ),
  // ── Thanh Xuân ──
  const LocationModel(
    locationId: 'loc43', name: 'The Path Café - Nguyễn Trãi',
    address: '158 Nguyễn Trãi, Thanh Xuân, Hà Nội',
    lat: 21.0008, lng: 105.8108, openHours: '07:00 - 22:30',
    amenities: ['wifi', 'ac', 'quiet'],
    images: [], rating: 4.4, reviewCount: 224, distanceKm: 4.0, etaMinutes: 23,
  ),
  const LocationModel(
    locationId: 'loc44', name: 'Khương Trung Workspace',
    address: '25 Khương Trung, Thanh Xuân, Hà Nội',
    lat: 20.9878, lng: 105.8208, openHours: '07:00 - 22:00',
    amenities: ['wifi', 'power', 'group', 'ac', 'quiet'],
    images: [], rating: 4.5, reviewCount: 183, distanceKm: 4.8, etaMinutes: 27,
  ),
  const LocationModel(
    locationId: 'loc45', name: 'CoolWork - Thanh Xuân',
    address: '3 Lê Trọng Tấn, Thanh Xuân, Hà Nội',
    lat: 20.9962, lng: 105.8302, openHours: '07:00 - 22:00',
    amenities: ['wifi', 'power', 'ac'],
    images: [], rating: 4.3, reviewCount: 131, distanceKm: 3.8, etaMinutes: 22,
  ),
  // ── Hà Đông ──
  const LocationModel(
    locationId: 'loc46', name: 'CoLab - Hà Đông',
    address: '42 Quang Trung, Hà Đông, Hà Nội',
    lat: 20.9752, lng: 105.7858, openHours: '07:00 - 22:00',
    amenities: ['wifi', 'power', 'group', 'ac', 'quiet'],
    images: [], rating: 4.5, reviewCount: 248, distanceKm: 7.5, etaMinutes: 40,
  ),
  const LocationModel(
    locationId: 'loc47', name: 'Cà Phê Làm Mới - Hà Đông',
    address: '16 Nguyễn Viết Xuân, Hà Đông, Hà Nội',
    lat: 20.9818, lng: 105.7758, openHours: '07:30 - 22:00',
    amenities: ['wifi', 'ac'],
    images: [], rating: 4.0, reviewCount: 89, distanceKm: 7.8, etaMinutes: 42,
  ),
  const LocationModel(
    locationId: 'loc48', name: 'Workspacious - Hà Đông',
    address: '5 Tô Hiệu, Hà Đông, Hà Nội',
    lat: 20.9682, lng: 105.7965, openHours: '08:00 - 21:00',
    amenities: ['wifi', 'power', 'private', 'ac', 'quiet'],
    images: [], rating: 4.4, reviewCount: 162, distanceKm: 8.2, etaMinutes: 44,
  ),
  // ── Đông Anh (ngoại ô) ──
  const LocationModel(
    locationId: 'loc49', name: 'StudyRoom Đông Anh',
    address: '2 Đông Anh, Đông Anh, Hà Nội',
    lat: 21.1402, lng: 105.8548, openHours: '07:00 - 22:00',
    amenities: ['wifi', 'power', 'quiet', 'ac'],
    images: [], rating: 4.2, reviewCount: 67, distanceKm: 12.8, etaMinutes: 35,
  ),
  const LocationModel(
    locationId: 'loc50', name: 'EastCafe - Cổ Loa',
    address: '18 Cổ Loa, Đông Anh, Hà Nội',
    lat: 21.1262, lng: 105.8682, openHours: '07:30 - 21:30',
    amenities: ['wifi', 'ac', 'pet_friendly'],
    images: [], rating: 4.1, reviewCount: 54, distanceKm: 13.5, etaMinutes: 38,
  ),
];

// ==================== Mock Clusters ====================
// Tier A: 6.250đ/h (= 25.000đ/4h) – không gian cao cấp / riêng tư
// Tier B: 5.000đ/h (= 20.000đ/4h) – không gian mở rộng
// Tier C: 3.750đ/h (= 15.000đ/4h) – không gian phổ thông
final mockClusters = [
  // ── loc1: The Coffee House ──
  SeatClusterModel(
    clusterId: 'cl1', zoneId: 'z1', locationId: 'loc1',
    displayName: 'Khu Cửa Sổ Tầng 1', capacityTotal: 8, availableCount: 5,
    busyCount: 2, waitingCount: 1, pricePerHour: 5000, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Ánh sáng tốt'],
    vibeTags: ['Yên tĩnh', 'Tối giản'], fitScore: 95, location: mockLocations[0],
  ),
  SeatClusterModel(
    clusterId: 'cl2', zoneId: 'z1', locationId: 'loc1',
    displayName: 'Deep Work Pod', capacityTotal: 4, availableCount: 2,
    busyCount: 2, waitingCount: 0, pricePerHour: 6250, status: 'available',
    amenityTags: ['Riêng tư', 'Yên tĩnh', 'Ổ điện'],
    vibeTags: ['Tối giản', 'Hiện đại'], fitScore: 88, location: mockLocations[0],
  ),
  SeatClusterModel(
    clusterId: 'cl3', zoneId: 'z2', locationId: 'loc1',
    displayName: 'Bàn Nhóm Tầng 2', capacityTotal: 6, availableCount: 0,
    busyCount: 6, waitingCount: 2, pricePerHour: 3750, status: 'waiting',
    amenityTags: ['Bàn lớn', 'Wifi mạnh'],
    vibeTags: ['Năng động'], fitScore: 72, location: mockLocations[0],
  ),
  // ── loc2: Cộng Cà Phê ──
  SeatClusterModel(
    clusterId: 'cl4', zoneId: 'z3', locationId: 'loc2',
    displayName: 'Góc Retro', capacityTotal: 10, availableCount: 7,
    busyCount: 3, waitingCount: 0, pricePerHour: 5000, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ấm cúng'],
    vibeTags: ['Vintage', 'Cà phê chill'], location: mockLocations[1],
  ),
  // ── loc3: Toong Coworking ──
  SeatClusterModel(
    clusterId: 'cl5', zoneId: 'z4', locationId: 'loc3',
    displayName: 'Phòng Họp Mini', capacityTotal: 6, availableCount: 3,
    busyCount: 3, waitingCount: 0, pricePerHour: 6250, status: 'available',
    amenityTags: ['Riêng tư', 'Bàn lớn', 'Ổ điện', 'Wifi mạnh'],
    vibeTags: ['Hiện đại'], location: mockLocations[2],
  ),
  SeatClusterModel(
    clusterId: 'cl6', zoneId: 'z5', locationId: 'loc3',
    displayName: 'Khu Làm Việc Mở', capacityTotal: 20, availableCount: 0,
    busyCount: 20, waitingCount: 5, pricePerHour: 5000, status: 'busy',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Năng động', 'Hiện đại'], location: mockLocations[2],
  ),
  // ── loc4: Highlands Coffee ──
  SeatClusterModel(
    clusterId: 'cl7', zoneId: 'z6', locationId: 'loc4',
    displayName: 'Tầng Trệt Highlands', capacityTotal: 15, availableCount: 8,
    busyCount: 7, waitingCount: 0, pricePerHour: 3750, status: 'available',
    amenityTags: ['Wifi mạnh', 'Điều hoà'],
    vibeTags: ['Cà phê chill'], location: mockLocations[3],
  ),
  // ── loc5: FPT Library ──
  SeatClusterModel(
    clusterId: 'cl8', zoneId: 'z7', locationId: 'loc5',
    displayName: 'Khu Học Đêm 24/7', capacityTotal: 30, availableCount: 18,
    busyCount: 12, waitingCount: 0, pricePerHour: 3750, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Yên tĩnh', '24/7'],
    vibeTags: ['Yên tĩnh', 'Tối giản'], location: mockLocations[4],
  ),
  // ── loc6: Work+ Coworking ──
  SeatClusterModel(
    clusterId: 'cl9', zoneId: 'z8', locationId: 'loc6',
    displayName: 'Khu Làm Việc Chính', capacityTotal: 120, availableCount: 54,
    busyCount: 66, waitingCount: 0, pricePerHour: 5000, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Điều hoà', 'Yên tĩnh'],
    vibeTags: ['Năng động', 'Hiện đại'], fitScore: 91, location: mockLocations[5],
  ),
  SeatClusterModel(
    clusterId: 'cl10', zoneId: 'z8', locationId: 'loc6',
    displayName: 'Phòng VIP Work+', capacityTotal: 20, availableCount: 12,
    busyCount: 8, waitingCount: 0, pricePerHour: 6250, status: 'available',
    amenityTags: ['Riêng tư', 'Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Hiện đại', 'Tối giản'], fitScore: 97, location: mockLocations[5],
  ),
  // ── loc7: Dreamplex ──
  SeatClusterModel(
    clusterId: 'cl11', zoneId: 'z9', locationId: 'loc7',
    displayName: 'Khu Open Space Tầng 3', capacityTotal: 80, availableCount: 45,
    busyCount: 35, waitingCount: 0, pricePerHour: 6250, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Điều hoà', 'Ánh sáng tốt'],
    vibeTags: ['Hiện đại', 'Năng động'], fitScore: 94, location: mockLocations[6],
  ),
  SeatClusterModel(
    clusterId: 'cl12', zoneId: 'z9', locationId: 'loc7',
    displayName: 'Private Suite Dreamplex', capacityTotal: 10, availableCount: 6,
    busyCount: 4, waitingCount: 0, pricePerHour: 6250, status: 'available',
    amenityTags: ['Riêng tư', 'Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Tối giản', 'Hiện đại'], fitScore: 99, location: mockLocations[6],
  ),
  // ── loc8: Urban Station ──
  SeatClusterModel(
    clusterId: 'cl13', zoneId: 'z10', locationId: 'loc8',
    displayName: 'Tầng 1 - Khu Chill', capacityTotal: 60, availableCount: 42,
    busyCount: 18, waitingCount: 0, pricePerHour: 3750, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Cà phê chill', 'Năng động'], fitScore: 85, location: mockLocations[7],
  ),
  // ── loc9: BEWORK ──
  SeatClusterModel(
    clusterId: 'cl14', zoneId: 'z11', locationId: 'loc9',
    displayName: 'Tầng 2 Open Floor', capacityTotal: 100, availableCount: 68,
    busyCount: 32, waitingCount: 0, pricePerHour: 5000, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Điều hoà', 'Yên tĩnh'],
    vibeTags: ['Năng động', 'Hiện đại'], fitScore: 92, location: mockLocations[8],
  ),
  SeatClusterModel(
    clusterId: 'cl15', zoneId: 'z11', locationId: 'loc9',
    displayName: 'Phòng Kín BEWORK', capacityTotal: 15, availableCount: 9,
    busyCount: 6, waitingCount: 0, pricePerHour: 6250, status: 'available',
    amenityTags: ['Riêng tư', 'Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Tối giản', 'Hiện đại'], fitScore: 96, location: mockLocations[8],
  ),
  // ── loc10: MindX Space ──
  SeatClusterModel(
    clusterId: 'cl16', zoneId: 'z12', locationId: 'loc10',
    displayName: 'Khu Học Tập MindX', capacityTotal: 40, availableCount: 30,
    busyCount: 10, waitingCount: 0, pricePerHour: 3750, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Yên tĩnh', 'Điều hoà'],
    vibeTags: ['Yên tĩnh', 'Tối giản'], fitScore: 89, location: mockLocations[9],
  ),
  SeatClusterModel(
    clusterId: 'cl17', zoneId: 'z12', locationId: 'loc10',
    displayName: 'Studio MindX Tầng 2', capacityTotal: 20, availableCount: 14,
    busyCount: 6, waitingCount: 0, pricePerHour: 6250, status: 'available',
    amenityTags: ['Riêng tư', 'Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Hiện đại', 'Năng động'], fitScore: 95, location: mockLocations[9],
  ),
  // ── loc11: Nestcoffee Tràng Tiền ──
  SeatClusterModel(
    clusterId: 'cl18', zoneId: 'z13', locationId: 'loc11',
    displayName: 'Khu Cửa Sổ Nestcoffee', capacityTotal: 12, availableCount: 8,
    busyCount: 4, waitingCount: 0, pricePerHour: 3750, status: 'available',
    amenityTags: ['Wifi mạnh', 'Điều hoà', 'Ánh sáng tốt'],
    vibeTags: ['Yên tĩnh', 'Cà phê chill'], fitScore: 84, location: mockLocations[10],
  ),
  // ── loc12: Runam Café ──
  SeatClusterModel(
    clusterId: 'cl19', zoneId: 'z14', locationId: 'loc12',
    displayName: 'Tầng 1 Runam', capacityTotal: 20, availableCount: 14,
    busyCount: 6, waitingCount: 0, pricePerHour: 5000, status: 'available',
    amenityTags: ['Wifi mạnh', 'Điều hoà', 'Pet-friendly'],
    vibeTags: ['Cà phê chill', 'Ấm cúng'], fitScore: 80, location: mockLocations[11],
  ),
  // ── loc13: The Hive Workspace ──
  SeatClusterModel(
    clusterId: 'cl20', zoneId: 'z15', locationId: 'loc13',
    displayName: 'Open Floor The Hive', capacityTotal: 20, availableCount: 12,
    busyCount: 8, waitingCount: 0, pricePerHour: 5000, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Yên tĩnh', 'Hiện đại'], fitScore: 88, location: mockLocations[12],
  ),
  SeatClusterModel(
    clusterId: 'cl21', zoneId: 'z15', locationId: 'loc13',
    displayName: 'Private Pod The Hive', capacityTotal: 4, availableCount: 2,
    busyCount: 2, waitingCount: 0, pricePerHour: 6250, status: 'available',
    amenityTags: ['Riêng tư', 'Wifi mạnh', 'Ổ điện', 'Yên tĩnh'],
    vibeTags: ['Tối giản', 'Hiện đại'], fitScore: 93, location: mockLocations[12],
  ),
  // ── loc14: Cà Phê Phố Cổ ──
  SeatClusterModel(
    clusterId: 'cl22', zoneId: 'z16', locationId: 'loc14',
    displayName: 'Tầng 2 Phố Cổ', capacityTotal: 15, availableCount: 0,
    busyCount: 15, waitingCount: 3, pricePerHour: 3750, status: 'busy',
    amenityTags: ['Wifi mạnh', 'Pet-friendly'],
    vibeTags: ['Vintage', 'Ấm cúng'], location: mockLocations[13],
  ),
  // ── loc15: Workshop Café – Tây Sơn ──
  SeatClusterModel(
    clusterId: 'cl23', zoneId: 'z17', locationId: 'loc15',
    displayName: 'Khu Làm Việc Workshop', capacityTotal: 20, availableCount: 9,
    busyCount: 11, waitingCount: 0, pricePerHour: 5000, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Năng động', 'Cà phê chill'], fitScore: 79, location: mockLocations[14],
  ),
  // ── loc16: GreenHub Café ──
  SeatClusterModel(
    clusterId: 'cl24', zoneId: 'z18', locationId: 'loc16',
    displayName: 'Không Gian Xanh GreenHub', capacityTotal: 18, availableCount: 12,
    busyCount: 6, waitingCount: 0, pricePerHour: 3750, status: 'available',
    amenityTags: ['Wifi mạnh', 'Điều hoà', 'Yên tĩnh'],
    vibeTags: ['Thiên nhiên', 'Yên tĩnh'], fitScore: 82, location: mockLocations[15],
  ),
  // ── loc17: MocaWork ──
  SeatClusterModel(
    clusterId: 'cl25', zoneId: 'z19', locationId: 'loc17',
    displayName: 'Tầng 1 MocaWork Open', capacityTotal: 30, availableCount: 20,
    busyCount: 10, waitingCount: 0, pricePerHour: 5000, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Năng động', 'Hiện đại'], fitScore: 86, location: mockLocations[16],
  ),
  SeatClusterModel(
    clusterId: 'cl26', zoneId: 'z19', locationId: 'loc17',
    displayName: 'Phòng Họp MocaWork', capacityTotal: 10, availableCount: 4,
    busyCount: 6, waitingCount: 1, pricePerHour: 6250, status: 'waiting',
    amenityTags: ['Riêng tư', 'Bàn lớn', 'Wifi mạnh', 'Điều hoà'],
    vibeTags: ['Hiện đại'], fitScore: 91, location: mockLocations[16],
  ),
  // ── loc18: Round Square ──
  SeatClusterModel(
    clusterId: 'cl27', zoneId: 'z20', locationId: 'loc18',
    displayName: 'Sân Vườn Round Square', capacityTotal: 16, availableCount: 10,
    busyCount: 6, waitingCount: 0, pricePerHour: 3750, status: 'available',
    amenityTags: ['Wifi mạnh', 'Điều hoà', 'Pet-friendly'],
    vibeTags: ['Thiên nhiên', 'Cà phê chill'], fitScore: 75, location: mockLocations[17],
  ),
  // ── loc19: Book & Brew ──
  SeatClusterModel(
    clusterId: 'cl28', zoneId: 'z21', locationId: 'loc19',
    displayName: 'Khu Đọc Sách Book & Brew', capacityTotal: 12, availableCount: 9,
    busyCount: 3, waitingCount: 0, pricePerHour: 5000, status: 'available',
    amenityTags: ['Yên tĩnh', 'Wifi mạnh', 'Điều hoà'],
    vibeTags: ['Yên tĩnh', 'Tối giản'], fitScore: 90, location: mockLocations[18],
  ),
  // ── loc20: Seoul Garden Workspace ──
  SeatClusterModel(
    clusterId: 'cl29', zoneId: 'z22', locationId: 'loc20',
    displayName: 'Open Area Seoul Garden', capacityTotal: 25, availableCount: 15,
    busyCount: 10, waitingCount: 0, pricePerHour: 5000, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Hiện đại', 'Năng động'], fitScore: 87, location: mockLocations[19],
  ),
  SeatClusterModel(
    clusterId: 'cl30', zoneId: 'z22', locationId: 'loc20',
    displayName: 'Phòng VIP Seoul Garden', capacityTotal: 6, availableCount: 4,
    busyCount: 2, waitingCount: 0, pricePerHour: 6250, status: 'available',
    amenityTags: ['Riêng tư', 'Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Tối giản', 'Hiện đại'], fitScore: 94, location: mockLocations[19],
  ),
  // ── loc21: Workspace79 ──
  SeatClusterModel(
    clusterId: 'cl31', zoneId: 'z23', locationId: 'loc21',
    displayName: 'Tầng 2 Workspace79', capacityTotal: 40, availableCount: 25,
    busyCount: 15, waitingCount: 0, pricePerHour: 5000, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Năng động', 'Hiện đại'], fitScore: 89, location: mockLocations[20],
  ),
  SeatClusterModel(
    clusterId: 'cl32', zoneId: 'z23', locationId: 'loc21',
    displayName: 'Suite Riêng Workspace79', capacityTotal: 12, availableCount: 8,
    busyCount: 4, waitingCount: 0, pricePerHour: 6250, status: 'available',
    amenityTags: ['Riêng tư', 'Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Tối giản', 'Hiện đại'], fitScore: 96, location: mockLocations[20],
  ),
  // ── loc22: Giảng Võ Hub ──
  SeatClusterModel(
    clusterId: 'cl33', zoneId: 'z24', locationId: 'loc22',
    displayName: 'Khu Chính Giảng Võ Hub', capacityTotal: 30, availableCount: 18,
    busyCount: 12, waitingCount: 0, pricePerHour: 5000, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Hiện đại', 'Năng động'], fitScore: 83, location: mockLocations[21],
  ),
  // ── loc23: Westlake Coffee ──
  SeatClusterModel(
    clusterId: 'cl34', zoneId: 'z25', locationId: 'loc23',
    displayName: 'View Hồ Tây Westlake', capacityTotal: 20, availableCount: 14,
    busyCount: 6, waitingCount: 0, pricePerHour: 3750, status: 'available',
    amenityTags: ['Wifi mạnh', 'Điều hoà', 'Pet-friendly', 'Ánh sáng tốt'],
    vibeTags: ['Thiên nhiên', 'Cà phê chill'], fitScore: 88, location: mockLocations[22],
  ),
  // ── loc24: Hồ Tây Hub ──
  SeatClusterModel(
    clusterId: 'cl35', zoneId: 'z26', locationId: 'loc24',
    displayName: 'Khu Làm Việc Hồ Tây Hub', capacityTotal: 35, availableCount: 22,
    busyCount: 13, waitingCount: 0, pricePerHour: 5000, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Năng động', 'Hiện đại'], fitScore: 87, location: mockLocations[23],
  ),
  SeatClusterModel(
    clusterId: 'cl36', zoneId: 'z26', locationId: 'loc24',
    displayName: 'Private Room Hồ Tây Hub', capacityTotal: 8, availableCount: 5,
    busyCount: 3, waitingCount: 0, pricePerHour: 6250, status: 'available',
    amenityTags: ['Riêng tư', 'Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Tối giản', 'Hiện đại'], fitScore: 93, location: mockLocations[23],
  ),
  // ── loc25: Nghi Tàm Garden ──
  SeatClusterModel(
    clusterId: 'cl37', zoneId: 'z27', locationId: 'loc25',
    displayName: 'Sân Vườn Nghi Tàm', capacityTotal: 24, availableCount: 16,
    busyCount: 8, waitingCount: 0, pricePerHour: 3750, status: 'available',
    amenityTags: ['Wifi mạnh', 'Pet-friendly', 'Điều hoà'],
    vibeTags: ['Thiên nhiên', 'Cà phê chill'], fitScore: 79, location: mockLocations[24],
  ),
  // ── loc26: Nhật Tân Workspace ──
  SeatClusterModel(
    clusterId: 'cl38', zoneId: 'z28', locationId: 'loc26',
    displayName: 'Khu Yên Tĩnh Nhật Tân', capacityTotal: 18, availableCount: 12,
    busyCount: 6, waitingCount: 0, pricePerHour: 5000, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Yên tĩnh', 'Điều hoà'],
    vibeTags: ['Yên tĩnh', 'Tối giản'], fitScore: 85, location: mockLocations[25],
  ),
  // ── loc27: SkyWork ──
  SeatClusterModel(
    clusterId: 'cl39', zoneId: 'z29', locationId: 'loc27',
    displayName: 'Open Floor SkyWork', capacityTotal: 50, availableCount: 30,
    busyCount: 20, waitingCount: 0, pricePerHour: 5000, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Điều hoà', 'Yên tĩnh'],
    vibeTags: ['Năng động', 'Hiện đại'], fitScore: 90, location: mockLocations[26],
  ),
  SeatClusterModel(
    clusterId: 'cl40', zoneId: 'z29', locationId: 'loc27',
    displayName: 'Focus Pod SkyWork', capacityTotal: 10, availableCount: 6,
    busyCount: 4, waitingCount: 0, pricePerHour: 6250, status: 'available',
    amenityTags: ['Riêng tư', 'Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Tối giản', 'Hiện đại'], fitScore: 95, location: mockLocations[26],
  ),
  // ── loc28: Cộng Cà Phê Cầu Giấy ──
  SeatClusterModel(
    clusterId: 'cl41', zoneId: 'z30', locationId: 'loc28',
    displayName: 'Khu Retro Cầu Giấy', capacityTotal: 22, availableCount: 0,
    busyCount: 22, waitingCount: 4, pricePerHour: 3750, status: 'busy',
    amenityTags: ['Wifi mạnh', 'Điều hoà'],
    vibeTags: ['Vintage', 'Cà phê chill'], location: mockLocations[27],
  ),
  // ── loc29: Hub Center ──
  SeatClusterModel(
    clusterId: 'cl42', zoneId: 'z31', locationId: 'loc29',
    displayName: 'Open Space Hub Center', capacityTotal: 60, availableCount: 40,
    busyCount: 20, waitingCount: 0, pricePerHour: 5000, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Điều hoà', 'Yên tĩnh'],
    vibeTags: ['Năng động', 'Hiện đại'], fitScore: 91, location: mockLocations[28],
  ),
  SeatClusterModel(
    clusterId: 'cl43', zoneId: 'z31', locationId: 'loc29',
    displayName: 'Suite VIP Hub Center', capacityTotal: 15, availableCount: 10,
    busyCount: 5, waitingCount: 0, pricePerHour: 6250, status: 'available',
    amenityTags: ['Riêng tư', 'Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Tối giản', 'Hiện đại'], fitScore: 96, location: mockLocations[28],
  ),
  // ── loc30: Vinhomes Office Space ──
  SeatClusterModel(
    clusterId: 'cl44', zoneId: 'z32', locationId: 'loc30',
    displayName: 'Main Floor Vinhomes', capacityTotal: 80, availableCount: 50,
    busyCount: 30, waitingCount: 0, pricePerHour: 6250, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Điều hoà', 'Yên tĩnh'],
    vibeTags: ['Hiện đại', 'Năng động'], fitScore: 93, location: mockLocations[29],
  ),
  SeatClusterModel(
    clusterId: 'cl45', zoneId: 'z32', locationId: 'loc30',
    displayName: 'Phòng Riêng Vinhomes', capacityTotal: 20, availableCount: 14,
    busyCount: 6, waitingCount: 0, pricePerHour: 6250, status: 'available',
    amenityTags: ['Riêng tư', 'Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Tối giản', 'Hiện đại'], fitScore: 98, location: mockLocations[29],
  ),
  // ── loc31: StudyBox Mỹ Đình ──
  SeatClusterModel(
    clusterId: 'cl46', zoneId: 'z33', locationId: 'loc31',
    displayName: 'Khu Học Đêm StudyBox', capacityTotal: 30, availableCount: 22,
    busyCount: 8, waitingCount: 0, pricePerHour: 3750, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Yên tĩnh', 'Điều hoà'],
    vibeTags: ['Yên tĩnh', 'Tối giản'], fitScore: 86, location: mockLocations[30],
  ),
  // ── loc32: MediaCity Work ──
  SeatClusterModel(
    clusterId: 'cl47', zoneId: 'z34', locationId: 'loc32',
    displayName: 'Studio MediaCity', capacityTotal: 25, availableCount: 0,
    busyCount: 25, waitingCount: 5, pricePerHour: 5000, status: 'busy',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Năng động', 'Hiện đại'], location: mockLocations[31],
  ),
  // ── loc33: Hub North ──
  SeatClusterModel(
    clusterId: 'cl48', zoneId: 'z35', locationId: 'loc33',
    displayName: 'Khu Chính Hub North', capacityTotal: 40, availableCount: 28,
    busyCount: 12, waitingCount: 0, pricePerHour: 5000, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Điều hoà', 'Yên tĩnh'],
    vibeTags: ['Năng động', 'Tối giản'], fitScore: 84, location: mockLocations[32],
  ),
  // ── loc34: Worktime ──
  SeatClusterModel(
    clusterId: 'cl49', zoneId: 'z36', locationId: 'loc34',
    displayName: 'Open Floor Worktime', capacityTotal: 20, availableCount: 14,
    busyCount: 6, waitingCount: 0, pricePerHour: 5000, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Hiện đại', 'Năng động'], fitScore: 80, location: mockLocations[33],
  ),
  // ── loc35: Minh Khai Café ──
  SeatClusterModel(
    clusterId: 'cl50', zoneId: 'z37', locationId: 'loc35',
    displayName: 'Khu Cà Phê Minh Khai', capacityTotal: 16, availableCount: 10,
    busyCount: 6, waitingCount: 0, pricePerHour: 3750, status: 'available',
    amenityTags: ['Wifi mạnh', 'Điều hoà'],
    vibeTags: ['Cà phê chill', 'Ấm cúng'], fitScore: 74, location: mockLocations[34],
  ),
  // ── loc36: NewWork Long Biên ──
  SeatClusterModel(
    clusterId: 'cl51', zoneId: 'z38', locationId: 'loc36',
    displayName: 'Open Space NewWork', capacityTotal: 35, availableCount: 24,
    busyCount: 11, waitingCount: 0, pricePerHour: 5000, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Điều hoà', 'Yên tĩnh'],
    vibeTags: ['Năng động', 'Hiện đại'], fitScore: 85, location: mockLocations[35],
  ),
  SeatClusterModel(
    clusterId: 'cl52', zoneId: 'z38', locationId: 'loc36',
    displayName: 'Focus Pod NewWork', capacityTotal: 8, availableCount: 5,
    busyCount: 3, waitingCount: 0, pricePerHour: 6250, status: 'available',
    amenityTags: ['Riêng tư', 'Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Tối giản', 'Hiện đại'], fitScore: 91, location: mockLocations[35],
  ),
  // ── loc37: Sunrise Café ──
  SeatClusterModel(
    clusterId: 'cl53', zoneId: 'z39', locationId: 'loc37',
    displayName: 'Khu Sáng Sớm Sunrise', capacityTotal: 20, availableCount: 13,
    busyCount: 7, waitingCount: 0, pricePerHour: 3750, status: 'available',
    amenityTags: ['Wifi mạnh', 'Điều hoà'],
    vibeTags: ['Cà phê chill', 'Thiên nhiên'], fitScore: 77, location: mockLocations[36],
  ),
  // ── loc38: The Garden Long Biên ──
  SeatClusterModel(
    clusterId: 'cl54', zoneId: 'z40', locationId: 'loc38',
    displayName: 'Sân Vườn The Garden', capacityTotal: 28, availableCount: 18,
    busyCount: 10, waitingCount: 0, pricePerHour: 3750, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Pet-friendly', 'Điều hoà'],
    vibeTags: ['Thiên nhiên', 'Cà phê chill'], fitScore: 82, location: mockLocations[37],
  ),
  // ── loc39: EastHub Gia Lâm ──
  SeatClusterModel(
    clusterId: 'cl55', zoneId: 'z41', locationId: 'loc39',
    displayName: 'Khu Học EastHub', capacityTotal: 22, availableCount: 15,
    busyCount: 7, waitingCount: 0, pricePerHour: 5000, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Yên tĩnh', 'Điều hoà'],
    vibeTags: ['Yên tĩnh', 'Tối giản'], fitScore: 81, location: mockLocations[38],
  ),
  // ── loc40: StudyBox Giải Phóng ──
  SeatClusterModel(
    clusterId: 'cl56', zoneId: 'z42', locationId: 'loc40',
    displayName: 'Khu Học Đêm 24/7 Giải Phóng', capacityTotal: 40, availableCount: 30,
    busyCount: 10, waitingCount: 0, pricePerHour: 3750, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Yên tĩnh', 'Điều hoà', '24/7'],
    vibeTags: ['Yên tĩnh', 'Tối giản'], fitScore: 88, location: mockLocations[39],
  ),
  SeatClusterModel(
    clusterId: 'cl57', zoneId: 'z42', locationId: 'loc40',
    displayName: 'Phòng Kín StudyBox', capacityTotal: 10, availableCount: 7,
    busyCount: 3, waitingCount: 0, pricePerHour: 5000, status: 'available',
    amenityTags: ['Riêng tư', 'Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Tối giản', 'Hiện đại'], fitScore: 92, location: mockLocations[39],
  ),
  // ── loc41: Harvest Coffee ──
  SeatClusterModel(
    clusterId: 'cl58', zoneId: 'z43', locationId: 'loc41',
    displayName: 'Khu Chill Harvest', capacityTotal: 18, availableCount: 12,
    busyCount: 6, waitingCount: 0, pricePerHour: 3750, status: 'available',
    amenityTags: ['Wifi mạnh', 'Điều hoà', 'Pet-friendly'],
    vibeTags: ['Cà phê chill', 'Ấm cúng'], fitScore: 78, location: mockLocations[40],
  ),
  // ── loc42: WorkNest ──
  SeatClusterModel(
    clusterId: 'cl59', zoneId: 'z44', locationId: 'loc42',
    displayName: 'Tầng Chính WorkNest', capacityTotal: 20, availableCount: 0,
    busyCount: 20, waitingCount: 3, pricePerHour: 5000, status: 'busy',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Năng động', 'Hiện đại'], location: mockLocations[41],
  ),
  // ── loc43: The Path Café ──
  SeatClusterModel(
    clusterId: 'cl60', zoneId: 'z45', locationId: 'loc43',
    displayName: 'Khu Yên Tĩnh The Path', capacityTotal: 25, availableCount: 16,
    busyCount: 9, waitingCount: 0, pricePerHour: 3750, status: 'available',
    amenityTags: ['Wifi mạnh', 'Điều hoà', 'Yên tĩnh'],
    vibeTags: ['Yên tĩnh', 'Cà phê chill'], fitScore: 83, location: mockLocations[42],
  ),
  // ── loc44: Khương Trung Workspace ──
  SeatClusterModel(
    clusterId: 'cl61', zoneId: 'z46', locationId: 'loc44',
    displayName: 'Open Area Khương Trung', capacityTotal: 35, availableCount: 22,
    busyCount: 13, waitingCount: 0, pricePerHour: 5000, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Điều hoà', 'Yên tĩnh'],
    vibeTags: ['Năng động', 'Hiện đại'], fitScore: 87, location: mockLocations[43],
  ),
  SeatClusterModel(
    clusterId: 'cl62', zoneId: 'z46', locationId: 'loc44',
    displayName: 'Phòng VIP Khương Trung', capacityTotal: 10, availableCount: 7,
    busyCount: 3, waitingCount: 0, pricePerHour: 6250, status: 'available',
    amenityTags: ['Riêng tư', 'Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Tối giản', 'Hiện đại'], fitScore: 93, location: mockLocations[43],
  ),
  // ── loc45: CoolWork ──
  SeatClusterModel(
    clusterId: 'cl63', zoneId: 'z47', locationId: 'loc45',
    displayName: 'Tầng Chính CoolWork', capacityTotal: 28, availableCount: 18,
    busyCount: 10, waitingCount: 0, pricePerHour: 5000, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Năng động', 'Hiện đại'], fitScore: 82, location: mockLocations[44],
  ),
  // ── loc46: CoLab Hà Đông ──
  SeatClusterModel(
    clusterId: 'cl64', zoneId: 'z48', locationId: 'loc46',
    displayName: 'Open Floor CoLab', capacityTotal: 40, availableCount: 27,
    busyCount: 13, waitingCount: 0, pricePerHour: 5000, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Điều hoà', 'Yên tĩnh'],
    vibeTags: ['Năng động', 'Hiện đại'], fitScore: 86, location: mockLocations[45],
  ),
  SeatClusterModel(
    clusterId: 'cl65', zoneId: 'z48', locationId: 'loc46',
    displayName: 'Phòng Kín CoLab', capacityTotal: 12, availableCount: 8,
    busyCount: 4, waitingCount: 0, pricePerHour: 6250, status: 'available',
    amenityTags: ['Riêng tư', 'Wifi mạnh', 'Ổ điện', 'Điều hoà'],
    vibeTags: ['Tối giản', 'Hiện đại'], fitScore: 92, location: mockLocations[45],
  ),
  // ── loc47: Cà Phê Làm Mới ──
  SeatClusterModel(
    clusterId: 'cl66', zoneId: 'z49', locationId: 'loc47',
    displayName: 'Không Gian Làm Mới', capacityTotal: 15, availableCount: 10,
    busyCount: 5, waitingCount: 0, pricePerHour: 3750, status: 'available',
    amenityTags: ['Wifi mạnh', 'Điều hoà'],
    vibeTags: ['Cà phê chill', 'Ấm cúng'], fitScore: 73, location: mockLocations[46],
  ),
  // ── loc48: Workspacious ──
  SeatClusterModel(
    clusterId: 'cl67', zoneId: 'z50', locationId: 'loc48',
    displayName: 'Private Suite Workspacious', capacityTotal: 18, availableCount: 12,
    busyCount: 6, waitingCount: 0, pricePerHour: 6250, status: 'available',
    amenityTags: ['Riêng tư', 'Wifi mạnh', 'Ổ điện', 'Yên tĩnh', 'Điều hoà'],
    vibeTags: ['Tối giản', 'Hiện đại'], fitScore: 90, location: mockLocations[47],
  ),
  // ── loc49: StudyRoom Đông Anh ──
  SeatClusterModel(
    clusterId: 'cl68', zoneId: 'z51', locationId: 'loc49',
    displayName: 'Khu Học Đông Anh', capacityTotal: 20, availableCount: 14,
    busyCount: 6, waitingCount: 0, pricePerHour: 3750, status: 'available',
    amenityTags: ['Wifi mạnh', 'Ổ điện', 'Yên tĩnh', 'Điều hoà'],
    vibeTags: ['Yên tĩnh', 'Tối giản'], fitScore: 76, location: mockLocations[48],
  ),
  // ── loc50: EastCafe Cổ Loa ──
  SeatClusterModel(
    clusterId: 'cl69', zoneId: 'z52', locationId: 'loc50',
    displayName: 'Khu Chill Cổ Loa', capacityTotal: 12, availableCount: 8,
    busyCount: 4, waitingCount: 0, pricePerHour: 3750, status: 'available',
    amenityTags: ['Wifi mạnh', 'Điều hoà', 'Pet-friendly'],
    vibeTags: ['Thiên nhiên', 'Cà phê chill'], fitScore: 71, location: mockLocations[49],
  ),
];

// ==================== Mock User ====================
const mockUser = UserModel(
  userId: 'u1', name: 'Giáo Sư X', phone: '0912345678',
  email: 'tuan@example.com', persona: 'freelancer',
);

// ==================== Mock Bookings ====================
final mockBookings = [
  BookingModel(
    bookingId: 'bk1', userId: 'u1', locationId: 'loc1', clusterId: 'cl1',
    bookingDate: '2026-03-12', startTime: '09:00', endTime: '13:00',
    status: 'confirmed', paymentStatus: 'paid', totalAmount: 20000,
    location: mockLocations[0], cluster: mockClusters[0],
  ),
  BookingModel(
    bookingId: 'bk2', userId: 'u1', locationId: 'loc3', clusterId: 'cl5',
    bookingDate: '2026-03-10', startTime: '13:00', endTime: '17:00',
    status: 'completed', paymentStatus: 'paid', totalAmount: 25000,
    location: mockLocations[2], cluster: mockClusters[4],
  ),
];

// ==================== Mock Sessions ====================
final mockSessions = [
  SessionModel(
    sessionId: 's1', userId: 'u1', currentClusterId: 'cl1',
    checkinAt: '2026-03-11T09:15:00', switchCount: 0, status: 'active',
    totalCost: 20000, durationMinutes: 240,
    location: mockLocations[0], cluster: mockClusters[0],
  ),
  SessionModel(
    sessionId: 's2', userId: 'u1', currentClusterId: 'cl4',
    checkinAt: '2026-03-09T13:00:00', checkoutAt: '2026-03-09T17:00:00',
    switchCount: 1, status: 'completed',
    totalCost: 20000, durationMinutes: 240,
    location: mockLocations[1], cluster: mockClusters[3],
  ),
];

// ==================== Mock Wallet ====================
const mockWallet = WalletModel(
  walletId: 'w1', userId: 'u1', balance: 350000, status: 'active',
);

// ==================== Mock Ledger ====================
final mockLedger = [
  const WalletLedgerModel(
    ledgerId: 'l1', walletId: 'w1', type: 'top_up',
    amount: 200000, createdAt: '2026-03-10T10:00:00', description: 'Nạp tiền via MoMo',
  ),
  const WalletLedgerModel(
    ledgerId: 'l2', walletId: 'w1', type: 'payment',
    amount: -20000, createdAt: '2026-03-10T14:30:00', description: 'Thanh toán booking #bk2',
  ),
  const WalletLedgerModel(
    ledgerId: 'l3', walletId: 'w1', type: 'top_up',
    amount: 500000, createdAt: '2026-03-09T08:00:00', description: 'Nạp tiền via VNPay',
  ),
  const WalletLedgerModel(
    ledgerId: 'l4', walletId: 'w1', type: 'payment',
    amount: -25000, createdAt: '2026-03-09T17:00:00', description: 'Phiên làm việc 4 giờ',
  ),
  const WalletLedgerModel(
    ledgerId: 'l5', walletId: 'w1', type: 'refund',
    amount: 15000, createdAt: '2026-03-08T15:00:00', description: 'Hoàn tiền đổi chỗ',
  ),
];

// ==================== Mock Reviews ====================
final mockReviews = [
  const ReviewModel(
    reviewId: 'r1', userId: 'u2', locationId: 'loc1', clusterId: 'cl1',
    wifiScore: 5, noiseScore: 4, seatScore: 5, privacyScore: 3,
    comment: 'Wifi rất mạnh, chỗ ngồi thoải mái, ánh sáng đẹp.',
    createdAt: '2026-03-08', userName: 'Thanh Hà',
  ),
  const ReviewModel(
    reviewId: 'r2', userId: 'u3', locationId: 'loc1', clusterId: 'cl2',
    wifiScore: 5, noiseScore: 5, seatScore: 4, privacyScore: 5,
    comment: 'Deep work pod rất yên tĩnh, phù hợp code cả ngày.',
    createdAt: '2026-03-07', userName: 'Văn Tùng',
  ),
  const ReviewModel(
    reviewId: 'r3', userId: 'u4', locationId: 'loc2', clusterId: 'cl4',
    wifiScore: 4, noiseScore: 3, seatScore: 4, privacyScore: 2,
    comment: 'Không gian mở, hơi ồn nhưng tiện lợi.',
    createdAt: '2026-03-05', userName: 'Phương Linh',
  ),
];

// ==================== Mock Favorites ====================
final mockFavorites = [
  FavoriteModel(
    favoriteId: 'f1', userId: 'u1', locationId: 'loc1', clusterId: 'cl1',
    purposeTag: 'Deep work', location: mockLocations[0], cluster: mockClusters[0],
  ),
  FavoriteModel(
    favoriteId: 'f2', userId: 'u1', locationId: 'loc5', clusterId: 'cl8',
    purposeTag: 'Làm đêm', location: mockLocations[4], cluster: mockClusters[7],
  ),
];

// ==================== Mock Notifications ====================
final mockNotifications = [
  NotificationModel(
    notificationId: 'n1', userId: 'u1', type: 'session',
    title: 'Phiên sắp kết thúc',
    body: 'Phiên của bạn tại The Coffee House còn 15 phút. Bạn muốn gia hạn?',
    createdAt: '2026-03-10T16:45:00',
  ),
  NotificationModel(
    notificationId: 'n2', userId: 'u1', type: 'ai_suggestion',
    title: 'Gợi ý cho bạn',
    body: 'Dựa trên thói quen, Deep Work Pod lúc 9h sáng thứ Hai có 3 chỗ trống.',
    createdAt: '2026-03-10T08:00:00',
  ),
  NotificationModel(
    notificationId: 'n3', userId: 'u1', type: 'payment',
    title: 'Thanh toán thành công',
    body: 'Bạn đã thanh toán 20.000đ cho booking tại Khu Cửa Sổ Tầng 1.',
    readAt: '2026-03-10T14:35:00', createdAt: '2026-03-10T14:30:00',
  ),
  NotificationModel(
    notificationId: 'n4', userId: 'u1', type: 'favorite_update',
    title: 'Chỗ yêu thích vừa trống',
    body: 'Deep Work Pod tại The Coffee House vừa có 2 chỗ trở lại.',
    readAt: '2026-03-09T10:00:00', createdAt: '2026-03-09T09:45:00',
  ),
];

// ==================== Options ====================
const vibeOptions = ['Yên tĩnh', 'Cà phê chill', 'Năng động', 'Thiên nhiên', 'Tối giản', 'Ấm cúng', 'Hiện đại', 'Vintage'];
const goalOptions = ['Deep work', 'Học bài', 'Họp online', 'Sáng tạo', 'Brainstorm nhóm', 'Gặp đối tác', 'Đọc sách', 'Code'];
const amenityOptions = ['Wifi mạnh', 'Ổ điện', 'Yên tĩnh', 'Hút thuốc', 'Pet-friendly', 'Phòng nhóm', 'Riêng tư', '24/7', 'Bãi xe', 'Điều hoà', 'Ánh sáng tốt', 'Bàn lớn'];