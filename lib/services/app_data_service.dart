import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/design_model.dart';
import '../models/fabric_model.dart';
import '../models/order_model.dart';
import '../models/daily_content_model.dart';

/// Central reactive state & studio repository for New Smart Creations.
/// Designed to mirror the Firestore schema in the NSC Blueprint while running
/// seamlessly offline/out-of-the-box before Firebase keys are attached.
class AppDataService extends ChangeNotifier {
  String _lang = 'en';
  String get lang => _lang;

  bool _isLoggedIn = true;
  bool get isLoggedIn => _isLoggedIn;

  bool _isAdminMode = false;
  bool get isAdminMode => _isAdminMode;

  String _userName = 'Priya Sharma';
  String get userName => _userName;
  String _userPhone = '+91 98261 45210';
  String get userPhone => _userPhone;
  String _userEmail = 'priya.korba@example.com';
  String get userEmail => _userEmail;

  // Dynamic Admin-controlled add-on pricing
  int liningCharge = 150;
  int embroideryCharge = 350;
  int pipingLatkanCharge = 100;
  int rewardedBonusPercent = 0;

  final Set<String> _wishlistIds = {'d1', 'd3'};
  Set<String> get wishlistIds => _wishlistIds;

  final List<MeasurementProfile> savedMeasurements = [
    MeasurementProfile(
      id: 'm1',
      label: 'My Standard Kurti Fit',
      bust: '36',
      waist: '30',
      hip: '39',
      shoulder: '14.5',
      sleeve: '17',
      length: '44',
    ),
    MeasurementProfile(
      id: 'm2',
      label: 'Festive Blouse Fit',
      bust: '35',
      waist: '29',
      hip: '36',
      shoulder: '14',
      sleeve: '10',
      length: '14.5',
    ),
  ];

  DailyContentModel dailyContent = DailyContentModel(
    thoughtOfTheDay:
        'Elegance is not about being noticed, it is about being remembered in a fit tailored just for you.',
    thoughtOfTheDayHi:
        'सुरुचिपूर्ण दिखना केवल ध्यान आकर्षित करना नहीं है, बल्कि आपके लिए विशेष रूप से सिले परिधान में यादगार बनना है।',
    offerTitle: 'Festive Custom Stitching Offer',
    discountPercent: 10,
    updatedAt: DateTime.now(),
  );

  final List<AppNotification> notifications = [
    AppNotification(
      id: 'n1',
      title: 'New Bridal Blouse Collection',
      body: 'Komal Ashish added 6 new Zardosi & Mirror-work blouse silhouettes.',
      type: 'collection',
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    AppNotification(
      id: 'n2',
      title: 'Order #NSC-1042 Update',
      body: 'Your Rose Gold Anarkali Suit is now in Stitching stage!',
      type: 'order',
      createdAt: DateTime.now().subtract(const Duration(hours: 9)),
    ),
  ];

  final List<DesignModel> designs = [
    DesignModel(
      id: 'd1',
      code: 'NSC-K101',
      title: 'Royal Burgundy A-Line Kurti',
      titleHi: 'रॉयल बरगंडी ए-लाइन कुर्ती',
      category: 'Kurti',
      season: ['Summer', 'Festival'],
      occasion: ['Office', 'Casual', 'Traditional'],
      images: ['assets/images/design_kurti.jpg'],
      videoUrl: 'assets/videos/reel_kurti.mp4',
      baseStitchingPrice: 400,
      isTrending: true,
      accentColorValue: 0xFF881337,
      description:
          'Tailored A-line silhouette with antique gold potli buttons, princess-cut darting, and breathable cotton-silk lining.',
      customizationTags: ['Potli Buttons', '3/4 Sleeves', 'Keyhole Neck'],
    ),
    DesignModel(
      id: 'd2',
      code: 'NSC-B204',
      title: 'Antique Gold Zari Designer Blouse',
      titleHi: 'एंटीक गोल्ड ज़री डिज़ाइनर ब्लाउज',
      category: 'Blouse',
      season: ['Wedding', 'Festival', 'Party Wear'],
      occasion: ['Wedding', 'Engagement', 'Traditional'],
      images: ['assets/images/design_blouse.jpg'],
      videoUrl: 'assets/videos/reel_blouse.mp4',
      baseStitchingPrice: 650,
      isTrending: true,
      accentColorValue: 0xFFB45309,
      description:
          'Padded sweetheart neckline blouse with deep back dori, handcrafted tassels, and double-layered crepe lining.',
      customizationTags: ['Padded Cups', 'Back Dori', 'Latkan Tassels'],
    ),
    DesignModel(
      id: 'd3',
      code: 'NSC-S309',
      title: 'Blush Rose Anarkali Suit Set',
      titleHi: 'ब्लश रोज़ अनारकली सूट सेट',
      category: 'Suit',
      season: ['Wedding', 'Festival', 'Winter'],
      occasion: ['Wedding', 'Engagement', 'Traditional'],
      images: ['assets/images/design_suit.jpg'],
      videoUrl: 'assets/videos/reel_suit.mp4',
      baseStitchingPrice: 1150,
      isTrending: true,
      accentColorValue: 0xFF9D174D,
      description:
          '16-kali flared Anarkali stitched to your exact height with churidar/palazzo options and scalloped dupatta edging.',
      customizationTags: ['16-Kali Flare', 'Churidar/Palazzo', 'Gota Patti'],
    ),
    DesignModel(
      id: 'd4',
      code: 'NSC-G412',
      title: 'Velvet Midnight Evening Gown',
      titleHi: 'वेलवेट मिडनाइट इवनिंग गाउन',
      category: 'Gown',
      season: ['Winter', 'Party Wear'],
      occasion: ['Birthday', 'Engagement', 'Wedding'],
      images: ['assets/images/design_gown.jpg'],
      videoUrl: 'assets/videos/reel_gown.mp4',
      baseStitchingPrice: 1600,
      isTrending: true,
      accentColorValue: 0xFF31102F,
      description:
          'Floor-length structured evening gown with concealed side zipper, can-can volume option, and sculpted bodice.',
      customizationTags: ['Can-Can Skirt', 'Concealed Zip', 'Cape Sleeves'],
    ),
    DesignModel(
      id: 'd5',
      code: 'NSC-W505',
      title: 'Pleated Satin Midi Western Dress',
      titleHi: 'प्लीटेड सैटिन मिडी वेस्टर्न ड्रेस',
      category: 'Western Dresses',
      season: ['Summer', 'Rainy', 'Party Wear'],
      occasion: ['Birthday', 'Casual', 'Office'],
      images: ['assets/images/design_western.jpg'],
      videoUrl: 'assets/videos/reel_western.mp4',
      baseStitchingPrice: 850,
      isTrending: false,
      accentColorValue: 0xFF7C2D12,
      description:
          'Modern wrap-front midi dress with flared flutter sleeves, waist tie-belt, and crisp French seams.',
      customizationTags: ['Wrap Front', 'Side Pockets', 'Waist Belt'],
    ),
    DesignModel(
      id: 'd6',
      code: 'NSC-P618',
      title: 'Champagne Shimmer Party Co-ord',
      titleHi: 'शैम्पेन शिमर पार्टी को-ऑर्ड',
      category: 'Party Wear',
      season: ['Party Wear', 'Winter'],
      occasion: ['Birthday', 'Engagement'],
      images: ['assets/images/design_party.jpg'],
      videoUrl: 'assets/videos/reel_party.mp4',
      baseStitchingPrice: 1200,
      isTrending: true,
      accentColorValue: 0xFF92400E,
      description:
          'Structured peplum top paired with high-waist flared trousers, finished with satin bias binding.',
      customizationTags: ['Peplum Cut', 'High-Waist Pant', 'Satin Lining'],
    ),
    DesignModel(
      id: 'd7',
      code: 'NSC-T701',
      title: 'Korba Heritage Bridal Lehenga Choli',
      titleHi: 'कोरबा हेरिटेज ब्राइडल लहंगा चोली',
      category: 'Traditional Wear',
      season: ['Wedding', 'Festival'],
      occasion: ['Wedding', 'Traditional'],
      images: ['assets/images/design_lehenga.jpg'],
      videoUrl: 'assets/videos/reel_lehenga.mp4',
      baseStitchingPrice: 2200,
      isTrending: true,
      accentColorValue: 0xFF881337,
      description:
          'Bespoke bridal lehenga stitching with double can-can, heavy waistband hook reinforcement, and custom choli.',
      customizationTags: ['Double Can-Can', 'Custom Choli', 'Bridal Finishing'],
    ),
  ];

  // All 8 fabrics specified in NSC Blueprint
  final List<FabricModel> fabrics = [
    FabricModel(
      id: 'f1',
      name: 'Cotton',
      nameHi: 'कॉटन (सूती)',
      pricePerMeter: 180,
      quality: '4.9/5 • Breathable Pure Combed',
      careInstructions: 'Gentle machine wash or hand wash in cold water. Dry in shade.',
      suitableSeason: ['Summer', 'Rainy'],
      inStock: true,
      swatchColorValue: 0xFFF5EBE0,
      description: 'Soft, skin-friendly pure cotton ideal for daily kurtis and summer suits.',
    ),
    FabricModel(
      id: 'f2',
      name: 'Silk',
      nameHi: 'सिल्क (रेशम)',
      pricePerMeter: 520,
      quality: '5.0/5 • Luxury Lustre Finish',
      careInstructions: 'Dry clean only. Store wrapped in muslin cloth.',
      suitableSeason: ['Wedding', 'Festival', 'Winter'],
      inStock: true,
      swatchColorValue: 0xFFB45309,
      description: 'Rich natural sheen tailored for bridal blouses, festive lehengas, and sarees.',
    ),
    FabricModel(
      id: 'f3',
      name: 'Rayon',
      nameHi: 'रेयॉन',
      pricePerMeter: 210,
      quality: '4.7/5 • Fluid Everyday Drape',
      careInstructions: 'Mild hand wash. Steam iron on low heat.',
      suitableSeason: ['Summer', 'Rainy'],
      inStock: true,
      swatchColorValue: 0xFFBE185D,
      description: 'Smooth, cool drape perfect for flared kurtis and office wear.',
    ),
    FabricModel(
      id: 'f4',
      name: 'Georgette',
      nameHi: 'जॉर्जेट',
      pricePerMeter: 280,
      quality: '4.8/5 • Crinkled Flowing Fall',
      careInstructions: 'Hand wash gently or dry clean. Avoid wringing.',
      suitableSeason: ['Festival', 'Party Wear', 'Wedding'],
      inStock: true,
      swatchColorValue: 0xFF881337,
      description: 'Lightweight sheer drape suited for Anarkalis, gowns, and Indo-western styles.',
    ),
    FabricModel(
      id: 'f5',
      name: 'Chiffon',
      nameHi: 'शिफॉन',
      pricePerMeter: 260,
      quality: '4.6/5 • Featherlight Sheer',
      careInstructions: 'Cold hand wash only. Hang dry without clips.',
      suitableSeason: ['Summer', 'Party Wear'],
      inStock: true,
      swatchColorValue: 0xFFFBCFE8,
      description: 'Airy, delicate fabric for layered dupattas, western dresses, and summer gowns.',
    ),
    FabricModel(
      id: 'f6',
      name: 'Velvet',
      nameHi: 'वेलवेट (मखमल)',
      pricePerMeter: 650,
      quality: '4.9/5 • Plush Royal Pile',
      careInstructions: 'Dry clean only. Steam from reverse side.',
      suitableSeason: ['Winter', 'Wedding', 'Party Wear'],
      inStock: true,
      swatchColorValue: 0xFF3B0764,
      description: 'Opulent winter fabric for bridal blouses, lehengas, and evening gowns.',
    ),
    FabricModel(
      id: 'f7',
      name: 'Linen',
      nameHi: 'लिनन',
      pricePerMeter: 340,
      quality: '4.8/5 • Crisp Natural Weave',
      careInstructions: 'Cold wash. Iron while slightly damp.',
      suitableSeason: ['Summer', 'Rainy'],
      inStock: true,
      swatchColorValue: 0xFFD6D3D1,
      description: 'Structured breathable weave for tailored office kurtis and western co-ords.',
    ),
    FabricModel(
      id: 'f8',
      name: 'Crepe',
      nameHi: 'क्रेप',
      pricePerMeter: 290,
      quality: '4.7/5 • Wrinkle-Resistant Fall',
      careInstructions: 'Gentle wash. Low heat iron.',
      suitableSeason: ['Summer', 'Winter', 'Party Wear'],
      inStock: true,
      swatchColorValue: 0xFF701A75,
      description: 'Smooth matte-grain fabric ideal for western midis, linings, and draped gowns.',
    ),
  ];

  final List<OrderModel> orders = [
    OrderModel(
      id: 'NSC-1042',
      userId: 'u_priya',
      customerName: 'Priya Sharma',
      customerPhone: '+91 98261 45210',
      designId: 'd3',
      designTitle: 'Blush Rose Anarkali Suit Set',
      fabricSource: 'Shop Provided',
      fabricName: 'Georgette (3.5m)',
      measurements: {
        'Bust': '36"',
        'Waist': '30"',
        'Hip': '39"',
        'Shoulder': '14.5"',
        'Sleeve': '17"',
        'Length': '52"',
      },
      costBreakdown: {
        'Fabric Cost': 980,
        'Stitching Charges': 1150,
        'Additional Material': 250,
      },
      totalAmount: 2380,
      deliveryDate: DateTime.now().add(const Duration(days: 4)),
      pickupAddress: 'TP Nagar, Korba, Chhattisgarh 495677',
      status: OrderStatus.stitching,
      paymentStatus: 'Advance Paid (₹1,000)',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    OrderModel(
      id: 'NSC-1038',
      userId: 'u_anjali',
      customerName: 'Anjali Verma',
      customerPhone: '+91 97552 88190',
      designId: 'd2',
      designTitle: 'Antique Gold Zari Designer Blouse',
      fabricSource: 'Customer Provided',
      fabricName: 'Customer Silk Saree Piece',
      measurements: {
        'Bust': '34"',
        'Waist': '28"',
        'Hip': '35"',
        'Shoulder': '14"',
        'Sleeve': '10"',
        'Length': '14.5"',
      },
      costBreakdown: {
        'Fabric Cost': 0,
        'Stitching Charges': 650,
        'Additional Material': 150,
      },
      totalAmount: 800,
      deliveryDate: DateTime.now().add(const Duration(days: 1)),
      pickupAddress: 'Niharika, Korba, Chhattisgarh 495677',
      status: OrderStatus.ready,
      paymentStatus: 'Paid in Full',
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
  ];

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _lang = prefs.getString('nsc_lang') ?? 'en';
    notifyListeners();
  }

  Future<void> setLanguage(String newLang) async {
    _lang = newLang;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('nsc_lang', newLang);
    notifyListeners();
  }

  void toggleWishlist(String designId) {
    if (_wishlistIds.contains(designId)) {
      _wishlistIds.remove(designId);
    } else {
      _wishlistIds.add(designId);
    }
    notifyListeners();
  }

  void addOrder(OrderModel order) {
    orders.insert(0, order);
    notifications.insert(
      0,
      AppNotification(
        id: 'n_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Order ${order.id} Confirmed!',
        body: 'Komal Ashish Studio received your order for ${order.designTitle}.',
        type: 'order',
        createdAt: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  void saveMeasurement(MeasurementProfile profile) {
    savedMeasurements.insert(0, profile);
    notifyListeners();
  }

  void applyRewardedDiscount() {
    rewardedBonusPercent = 5;
    notifyListeners();
  }

  // --- Admin Panel Controls ---
  bool authenticateAdmin(String pin) {
    // Default studio PIN for Komal Ashish Admin Panel: 2026
    if (pin.trim() == '2026') {
      _isAdminMode = true;
      notifyListeners();
      return true;
    }
    return false;
  }

  void exitAdminMode() {
    _isAdminMode = false;
    notifyListeners();
  }

  void updateDesignPrice(String designId, int newPrice) {
    final idx = designs.indexWhere((d) => d.id == designId);
    if (idx != -1) {
      designs[idx].baseStitchingPrice = newPrice;
      notifyListeners();
    }
  }

  void addNewDesign(DesignModel design) {
    designs.insert(0, design);
    notifyListeners();
  }

  void updateFabric(String fabricId, {int? pricePerMeter, bool? inStock}) {
    final idx = fabrics.indexWhere((f) => f.id == fabricId);
    if (idx != -1) {
      if (pricePerMeter != null) fabrics[idx].pricePerMeter = pricePerMeter;
      if (inStock != null) fabrics[idx].inStock = inStock;
      notifyListeners();
    }
  }

  void updateDynamicAddons({
    int? lining,
    int? embroidery,
    int? piping,
  }) {
    if (lining != null) liningCharge = lining;
    if (embroidery != null) embroideryCharge = embroidery;
    if (piping != null) pipingLatkanCharge = piping;
    notifyListeners();
  }

  void updateOrderStatus(String orderId, OrderStatus status) {
    final idx = orders.indexWhere((o) => o.id == orderId);
    if (idx != -1) {
      orders[idx].status = status;
      notifications.insert(
        0,
        AppNotification(
          id: 'n_${DateTime.now().millisecondsSinceEpoch}',
          title: 'Order $orderId → ${status.label}',
          body: 'Your custom outfit status is now ${status.label}.',
          type: 'order',
          createdAt: DateTime.now(),
        ),
      );
      notifyListeners();
    }
  }

  void updateDailyContent({
    required String thoughtEn,
    required String thoughtHi,
    required String offerTitle,
    required int discountPercent,
  }) {
    dailyContent = DailyContentModel(
      thoughtOfTheDay: thoughtEn,
      thoughtOfTheDayHi: thoughtHi,
      offerTitle: offerTitle,
      discountPercent: discountPercent,
      updatedAt: DateTime.now(),
    );
    notifyListeners();
  }

  void sendBroadcastNotification(String title, String body) {
    notifications.insert(
      0,
      AppNotification(
        id: 'n_${DateTime.now().millisecondsSinceEpoch}',
        title: title,
        body: body,
        type: 'promo',
        createdAt: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  void updateProfile({required String name, required String phone, required String email}) {
    _userName = name;
    _userPhone = phone;
    _userEmail = email;
    _isLoggedIn = true;
    notifyListeners();
  }

  Future<void> deleteAccountAndData() async {
    _wishlistIds.clear();
    savedMeasurements.clear();
    orders.removeWhere((o) => o.userId == 'u_priya');
    _isLoggedIn = false;
    _isAdminMode = false;
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    notifyListeners();
  }

  int get totalRevenue =>
      orders.fold(0, (sum, order) => sum + order.totalAmount);
}
