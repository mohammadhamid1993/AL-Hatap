# خطة ربط الخدمات الخارجية

لم يُنشأ أي حساب أو مشروع خارجي بعد عدا مستودع GitHub. كل خدمة تُنشأ عند بداية مرحلتها.

القيم **العامة** توضع في `apps/*/config/`. القيم **السرية** تُدخل في لوحة الخدمة نفسها، ولا تُرسل في محادثة أو تُرفع إلى Git.

| القيمة | النوع | المكان |
| --- | --- | --- |
| Supabase URL وPublishable key | عامة | `apps/*/config/` |
| OneSignal App ID | عامة | `apps/*/config/` |
| Supabase secret / service_role | سرية | بيئة Edge Functions فقط |
| كلمة مرور قاعدة البيانات | سرية | مدير كلمات المرور لديك |
| OneSignal REST API key | سرية | Supabase Edge Function Secrets |
| Firebase service account، ومفتاح APNs ‏(`.p8`) | سرية | لوحة OneSignal |
| Cloudflare API token | سرية | GitHub Actions Secrets |
| Android keystore وكلمات مروره | سرية | جهازك مع نسخة احتياطية آمنة |

## 1. Supabase — المرحلة 3

الرابط: <https://supabase.com/dashboard>

1. مخطط قاعدة البيانات معتمد ومختبر محليًا.
2. إنشاء مشروع باسم `AL-Hatap` في أقرب منطقة متاحة إلى العراق.
3. تطبيق الـ Migrations عبر Supabase CLI، مع اختبارها محليًا أولًا.
4. وضع القيم العامة في ملفات `config`.

**الدخول برقم الهاتف.** يكتب الزبون رقمه وكلمة مروره فقط. يحوّل التطبيق الرقم إلى بريد مثل `07701234567@gmail.com` ويسجّل به في Supabase Auth. لا يُرسل أي SMS أو بريد. الإعدادات المطلوبة في المشروع:

- تفعيل مزوّد Email، وتعطيل Confirm email، وتعطيل Phone.
- تفعيل Send Email Hook على الدالة `private.drop_email`، فلا تخرج أي رسالة إلى هذه العناوين. من دونه قد تصل رسالة استعادة كلمة المرور إلى صندوق بريد لا يملكه الزبون.
- تفعيل TOTP في Multi-Factor، وأقل طول لكلمة المرور 8.

تمنع القاعدة تغيير البريد بعد التسجيل، وترفض أي بريد ليس مشتقًا من رقم عراقي.

تتوفر النسخ الاحتياطية بحسب الخطة المدفوعة، ويجب مراجعة ذلك قبل الإطلاق التجاري.

## 2. OneSignal — المرحلة 6

الرابط: <https://dashboard.onesignal.com>

1. إنشاء تطبيق باسم `AL-Hatap`.
2. Android: مشروع Firebase، ثم رفع Service Account JSON إلى OneSignal.
3. iOS: حساب Apple Developer مدفوع، ومفتاح APNs، ثم تفعيل Push Notifications وApp Groups.
4. Web: نطاق HTTPS النهائي، لأن تغييره لاحقًا يفقد اشتراكات المتصفحات. يلزم أيضًا دمج Service Worker الخاص بـ OneSignal مع الخاص بالـ PWA.
5. ربط المستخدم بمعرّف Supabase مع التحقق من الهوية، حتى لا يستقبل شخص إشعارات غيره.
6. الإرسال من Edge Function فقط، وتسجيل حالة كل إشعار: طُلب، قُبل، سُلّم، فشل.

## 3. Cloudflare Pages — المرحلة 9

الرابط: <https://dash.cloudflare.com>

| المشروع | المجلد المنشور |
| --- | --- |
| `al-hatap-customer` | `apps/customer_app/build/web` |
| `al-hatap-admin` | `apps/admin_app/build/web` |

- البناء في GitHub Actions ثم رفع الناتج عبر Wrangler، لأن بيئة بناء Pages لا تتضمن Flutter.
- Pages يعيد `index.html` للمسارات غير المعروفة ما دام لا يوجد `404.html`، فيعمل تحديث الصفحة والروابط المباشرة.
- ترويسات الأمان في `web/_headers`. تُضاف Content-Security-Policy بعد معرفة نطاقات Supabase وOneSignal والخرائط.
- يمكن وضع Cloudflare Access أمام لوحة الإدارة كطبقة إضافية.

## 4. متاجر التطبيقات — المرحلة 9

- Google Play Console وApple Developer Program: حسابان مدفوعان باسم المركز.
- يلزم جهاز macOS أو Runner مناسب لبناء iOS.
- المعرّفان `com.alhatap.customer` و`com.alhatap.admin` لا يمكن تغييرهما بعد أول نشر، لذلك يجب اعتمادهما قبل إعداد Firebase وAPNs.

## الخرائط

خوادم OpenStreetMap العامة محدودة الاستخدام وغير مضمونة للتطبيقات التجارية. يُختار مزوّد بلاطات مبني على OpenStreetMap في المرحلة 4، ويُضاف نص الإسناد إلى الخريطة.
