# New Smart Creations (By Komal Ashish)

**Fashion Designing, Custom Stitching & Online Dress Orders — Android App**  
*Location: Korba, Chhattisgarh | Tagline: Only Stitching Creations.*

## Features Implemented
- **Luxury Brand Theme**: Deep Rose (`#881337`), Antique Gold (`#B45309`), Velvet Black (`#0F0F10`), Blush Pink (`#FDF2F8`), Beige (`#F5EBE0`).
- **Animated Welcome Screen**: Gold-dust particle reveal, Ken Burns emblem animation, daily *Thought of the Day*, special offer badge, and instant **Hindi + English** toggle.
- **Home Dashboard & Explore**: Parallax `SliverAppBar`, quick category grid, 7 garment categories (*Kurti, Blouse, Suit, Gown, Western Dresses, Party Wear, Traditional Wear*), plus Seasonal & Occasion filters.
- **360° Interactive 3D Dress & Mannequin Viewer**: Touch-drag 360° rotation to inspect front neckline, sleeves, and back silhouette.
- **Style Lookbook Reels**: Vertical swipeable lookbook feed with floating *Book This Design*, *Check Price*, and *Save to Wishlist* actions.
- **Fabric & Material Guide**: All 8 studio fabrics (*Cotton, Silk, Rayon, Georgette, Chiffon, Velvet, Linen, Crepe*) with per-meter pricing, care instructions, and stock status.
- **Price & Cost Calculator**: Live breakdown of Fabric Cost + Stitching Charges + Add-ons (Lining, Embroidery, Piping/Latkan).
- **Custom Stitching Order Flow**: Multi-step booking with saved measurements, Android Photo Picker reference upload, delivery date, and 6-stage order tracker (*Pending → Cutting → Stitching → Finishing → Ready → Delivered*).
- **Komal Ashish Admin Panel** (Profile → Admin Access, default PIN: `2026`): Manage orders, add designs, adjust prices, toggle fabric stock, update daily thought & offers, and broadcast notifications.
- **Play Store Compliance**: Native Photo Picker API, Privacy Policy & Data Safety modal, in-app *Delete My Account & Data* button, and policy-compliant AdMob ad slots.

## Automated GitHub Actions APK Pipeline
Every push to `main` automatically runs `flutter analyze`, `flutter test`, builds `NewSmartCreations-v1.0.0.apk`, and publishes a GitHub Release with a direct download link.
