# Silver Force

متجر لتجميعات الكمبيوتر وملحقاتها، مبني بـ Flutter ويشتغل على الويب وأندرويد.

**الموقع:** https://saudsdesigner.github.io/silver_force/

## المزايا

- واجهة تعرض الأجهزة على منصة مع السعر والمواصفات.
- عرض دائري للتجميعات المميزة، وأقسام بالصور، وباقات جاهزة.
- **ركّب تجميعتك**: اختر الصندوق والقطع والسعر يتحدث مباشرة.
- معرض سيت أب واستوديو إضاءة.
- بحث وتصنيفات ومفضلة وسلة وإتمام طلب.
- التسجيل اختياري، والضيف يقدر يطلب.

## التشغيل

```bash
flutter pub get
flutter run -d chrome
```

الفحص:

```bash
flutter analyze
flutter test
```

يحتاج Flutter حديث (مجرّب على 3.50.3) لأنه يستخدم حزمة `material_ui`.

على ويندوز، لو فشل `flutter test` بخطأ `ShaderCompilerException` انقل المشروع
لمسار قصير مثل `C:\dev\silver_force`.

## الهيكلة

```
lib/
├── core/        الألوان والنصوص والثيم والمسارات والعناصر المشتركة
└── features/    كل ميزة في مجلدها
    ├── splash/ auth/ shell/
    ├── home/ catalog/ builder/
    └── store/ cart/ favorites/ account/
```

## تغيير المحتوى

| المحتوى | الملف |
| --- | --- |
| المنتجات والباقات | `lib/features/catalog/data/sample_products.dart` |
| قطع التركيب وأسعارها | `lib/features/builder/data/build_parts.dart` |
| أجهزة الواجهة الرئيسية | `lib/features/home/data/hero_slides.dart` |
| النصوص | `lib/core/constants/app_strings.dart` |
| الألوان والمسافات | `lib/core/constants/` |
| الصور | `assets/images` و `lib/core/constants/app_assets.dart` |

أجهزة الواجهة مقصوصة من خلفية صورها بنقاط محددة في `hero_slides.dart`، فلو
تغيرت الصورة لازم تتحدث النقاط.

## ملاحظات

- ما فيه سيرفر: الطلبات والحسابات محفوظة في الذاكرة وتنمسح مع إغلاق التطبيق،
  والدخول بدون تحقق. مكان الربط `lib/features/store/app_store.dart`.
- المنتجات والأسعار تجريبية، والصور توضيحية ومصادرها في `CREDITS.md`.
- معرّف أندرويد `com.example.silver_force` لازم يتغير قبل النشر على المتجر.
