/// Instant in-app Hindi + English localization dictionary for New Smart Creations.
class AppStrings {
  static const Map<String, Map<String, String>> _values = {
    'appName': {'en': 'New Smart Creations', 'hi': 'न्यू स्मार्ट क्रिएशंस'},
    'tagline': {'en': 'Only Stitching Creations.', 'hi': 'ओनली स्टिचिंग क्रिएशंस।'},
    'founderLine': {
      'en': 'By Komal Ashish • Korba, Chhattisgarh',
      'hi': 'कोमल आशीष द्वारा • कोरबा, छत्तीसगढ़',
    },
    'thoughtLabel': {'en': 'Thought of the Day', 'hi': 'आज का विचार'},
    'getStarted': {'en': 'Get Started', 'hi': 'शुरू करें'},
    'navHome': {'en': 'Home', 'hi': 'होम'},
    'navExplore': {'en': 'Explore', 'hi': 'डिज़ाइन'},
    'navReels': {'en': 'Reels', 'hi': 'रील्स'},
    'navOrders': {'en': 'Orders', 'hi': 'ऑर्डर'},
    'navProfile': {'en': 'Profile', 'hi': 'प्रोफ़ाइल'},
    'searchHint': {
      'en': 'Search Kurti, Blouse, Gown, Bridal...',
      'hi': 'कुर्ती, ब्लाउज, गाउन, ब्राइडल खोजें...',
    },
    'quickCategories': {'en': 'Studio Categories', 'hi': 'स्टूडियो श्रेणियाँ'},
    'latestDesigns': {'en': 'Latest Designs', 'hi': 'नवीनतम डिज़ाइन'},
    'styleReelsPreview': {'en': 'Style Lookbook Reels', 'hi': 'स्टाइल लुकबुक रील्स'},
    'fabricGuide': {'en': 'Fabric & Material Guide', 'hi': 'फैब्रिक और मटेरियल गाइड'},
    'priceCalculator': {'en': 'Price & Cost Calculator', 'hi': 'मूल्य और लागत कैलकुलेटर'},
    'bookStitching': {'en': 'Book Custom Stitching', 'hi': 'कस्टम सिलाई बुक करें'},
    'view3d': {'en': '360° 3D Preview', 'hi': '360° 3D प्रीव्यू'},
    'bookThisDesign': {'en': 'Book This Design', 'hi': 'यह डिज़ाइन बुक करें'},
    'checkPrice': {'en': 'Check Price', 'hi': 'कीमत देखें'},
    'saveWishlist': {'en': 'Save to Wishlist', 'hi': 'विशलिस्ट में सहेजें'},
    'savedWishlist': {'en': 'Saved in Wishlist', 'hi': 'विशलिस्ट में सहेजा गया'},
    'seasonalHub': {'en': 'Seasonal Collections', 'hi': 'मौसमी कलेक्शन'},
    'occasionHub': {'en': 'Occasion Wear', 'hi': 'अवसर विशेष'},
    'baseStitching': {'en': 'Base Stitching', 'hi': 'बेस सिलाई शुल्क'},
    'perMeter': {'en': 'per meter', 'hi': 'प्रति मीटर'},
    'inStock': {'en': 'In Stock', 'hi': 'स्टॉक में उपलब्ध'},
    'outOfStock': {'en': 'Out of Stock', 'hi': 'स्टॉक समाप्त'},
    'fabricCost': {'en': 'Fabric Cost', 'hi': 'कपड़े की लागत'},
    'stitchingCharge': {'en': 'Stitching Charges', 'hi': 'सिलाई शुल्क'},
    'additionalMaterial': {'en': 'Additional Material & Add-ons', 'hi': 'अतिरिक्त मटेरियल और ऐड-ऑन'},
    'totalEstimate': {'en': 'Total Estimated Cost', 'hi': 'कुल अनुमानित लागत'},
    'myOrders': {'en': 'My Stitching Orders', 'hi': 'मेरे सिलाई ऑर्डर'},
    'savedMeasurements': {'en': 'Saved Body Measurements', 'hi': 'सहेजे गए शरीर के माप'},
    'adminPanel': {'en': 'Komal Ashish Admin Panel', 'hi': 'कोमल आशीष एडमिन पैनल'},
    'deleteAccount': {'en': 'Delete My Account & Data', 'hi': 'मेरा खाता और डेटा हटाएं'},
    'privacyPolicy': {'en': 'Privacy Policy & Data Safety', 'hi': 'गोपनीयता नीति और डेटा सुरक्षा'},
    'language': {'en': 'Language / भाषा', 'hi': 'भाषा / Language'},
    'notifications': {'en': 'Notifications', 'hi': 'सूचनाएं'},
    'placeOrder': {'en': 'Confirm Stitching Order', 'hi': 'सिलाई ऑर्डर कन्फर्म करें'},
    'uploadReference': {'en': 'Upload Reference Photo', 'hi': 'रेफरेंस फोटो अपलोड करें'},
  };

  static String get(String key, String lang) {
    final entry = _values[key];
    if (entry == null) return key;
    return entry[lang] ?? entry['en'] ?? key;
  }
}
