# AL-HATAP — مركز الحطاب لخدمة السيارات

نظام Flutter متكامل: تطبيق زبائن (Android وiOS والويب) ولوحة إدارة مستقلة (الويب والأجهزة اللوحية)، بخلفية Supabase.

**الحالة: المرحلة 2 من 9.** البنية ونظام التصميم والتنقل واللغتان جاهزة. لا توجد بعد خلفية أو تسجيل دخول أو حجوزات أو متجر، والأقسام تعرض حالة فارغة تقول ذلك.

## المتطلبات

- Flutter 3.50.4 (قناة stable، ويتضمن Dart 3.14.4)
- لـ Android: ‏JDK 17 أو أحدث وAndroid SDK 36
- لـ iOS: جهاز macOS عليه Xcode

## التشغيل

```bash
flutter pub get
```

```bash
cp apps/customer_app/config/example.json apps/customer_app/config/development.json
```

```bash
cd apps/customer_app && flutter run --dart-define-from-file=config/development.json
```

كرّر الخطوات نفسها مع `admin_app` للوحة الإدارة. يعمل التطبيق والقيم فارغة، ويعرض أنه غير مربوط بالخادم.

## الأوامر

| الأمر | الوظيفة |
| --- | --- |
| `dart run melos run check` | التنسيق والتحليل وكل الاختبارات. شغّله قبل كل commit |
| `dart run melos run test` | الاختبارات فقط |
| `dart run melos run build:web` | بناء الويب للتطبيقين من `config/production.json` |
| `dart run melos run l10n` | توليد الترجمات بعد تعديل ملفات `.arb` |
| `tool/build_web.sh customer development` | بناء تطبيق واحد ببيئة محددة |

إعدادات Melos موجودة في `pubspec.yaml` الرئيسي، لأن Melos 7 وما بعده لا يقرأ `melos.yaml`.

## البنية

```
apps/customer_app      تطبيق الزبائن         com.alhatap.customer
apps/admin_app         لوحة الإدارة          com.alhatap.admin
packages/core          الإعدادات والأخطاء    (Dart فقط)
packages/models        أنواع المجال          (Dart فقط)
packages/validators    التحقق من المدخلات    (Dart فقط)
packages/design_system الألوان والثيمات والخط والمكوّنات
packages/services      التعامل مع الجهاز والأنظمة الخارجية
packages/repositories  الوصول إلى البيانات
packages/shared        بدء التشغيل والمزوّدات والواجهات المشتركة
supabase/              قاعدة البيانات والدوال (المرحلة 3)
```

## الأسرار

كل ما في `config/*.json` يصبح مقروءًا داخل التطبيق المنشور، فلا تضع فيه إلا القيم العامة. يرفض التطبيق أي مفتاح Supabase إداري (`service_role` أو `sb_secret_`). لا يُرفع إلى Git إلا `example.json`.

توقيع Android يُقرأ من `android/key.properties` غير المرفوع. من دونه ينتج بناء Release غير موقّع.

## التوثيق

- [المعمارية](docs/ARCHITECTURE.md)
- [مخطط قاعدة البيانات (بانتظار الاعتماد)](docs/DATABASE_SCHEMA.md)
- [نظام التصميم](docs/DESIGN_SYSTEM.md)
- [المكتبات والإصدارات](docs/DEPENDENCIES.md)
- [خطة ربط الخدمات الخارجية](docs/INTEGRATION_PLAN.md)
