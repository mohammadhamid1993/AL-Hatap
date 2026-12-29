# خطة ربط الخدمات الخارجية

أُنشئ مستودع GitHub ومشروع Supabase باسم `AL-HATAP`. القاعدة ودوال الخادم وإعدادات الدخول مطبّقة عليه. خطوات النشر كاملة في [DEPLOYMENT.md](DEPLOYMENT.md).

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

## 2. OneSignal

الرابط: <https://dashboard.onesignal.com>. الكود جاهز ومختبر مع خادم بديل محلي، ولم يُجرَّب مع OneSignal الحقيقي.

### المنصات

1. أنشئ تطبيقًا باسم `AL-Hatap`، وضع App ID في إعدادات تطبيق الزبائن.
2. **Android:** أنشئ مشروعًا في <https://console.firebase.google.com>، ومن Project settings ← Service accounts أنشئ ملف JSON وارفعه إلى OneSignal. لا يحتاج التطبيق إلى `google-services.json`.
3. **iOS:** في <https://developer.apple.com/account> فعّل Push Notifications للمعرّف `com.alhatap.customer`، وأنشئ مفتاح APNs ‏(`.p8`)، وارفعه إلى OneSignal مع Key ID وTeam ID.
4. **الويب:** اختر Custom Code وضع نطاق HTTPS **النهائي**، لأن تغييره لاحقًا يفقد اشتراكات المتصفحات. ملف العامل موجود في `web/push/onesignal/`، ونطاقه منفصل عن `sw.js`. على iPhone تعمل إشعارات الويب فقط بعد إضافة الموقع إلى الشاشة الرئيسية.

### الخادم

1. أسرار الدوال، من Edge Functions ← Secrets في لوحة Supabase:

| السر | القيمة |
| --- | --- |
| `ONESIGNAL_APP_ID` | من OneSignal |
| `ONESIGNAL_REST_API_KEY` | من OneSignal ← Keys & IDs |
| `PUSH_SECRET` | نص عشوائي طويل تختاره |
| `ONESIGNAL_WEBHOOK_SECRET` | نص عشوائي آخر |
| `CUSTOMER_APP_URL` | رابط موقع الزبائن |
| `ADMIN_APP_URL` | رابط اللوحة، تفتحه إشعارات الموظفين |

2. في SQL Editor، بنفس قيمة `PUSH_SECRET`:

```sql
select vault.create_secret('https://<PROJECT_REF>.supabase.co/functions/v1/push', 'push_url');
select vault.create_secret('<PUSH_SECRET>', 'push_secret');
```

3. اختياري، بحسب خطة OneSignal: أضف Event Stream للأحداث `message.push.received` و`message.push.failed` إلى `https://<PROJECT_REF>.supabase.co/functions/v1/push/events`، مع ترويسة `X-Webhook-Secret`، وهذا النص:

```json
{
  "event_id": "{{ event.id }}",
  "kind": "{{ event.kind }}",
  "message_id": "{{ message.id }}",
  "reason": "{{ event.data.failure_reason }}"
}
```

### إشعارات الموظفين

تصل إشعارات الحجوزات والطلبات والتعليقات إلى حساب كل موظف بحسب صلاحياته، داخل اللوحة دائمًا. لتصل إلى الهاتف واللوحة مغلقة يسجّل الموظف الدخول بالحساب نفسه في موقع الزبائن أو تطبيقهم ويوافق على الإشعارات، لأن OneSignal يربط نطاق ويب واحدًا بكل تطبيق.

### معنى الحالات

| الحالة | المعنى |
| --- | --- |
| `queued` | بانتظار الإرسال أو إعادة المحاولة، حتى 5 مرات خلال يوم |
| `accepted` | استلمته OneSignal. **لا يعني أنه وصل** |
| `delivered` | أكد جهاز وصوله. يحتاج Confirmed Delivery وهي ميزة مدفوعة، ومن دونها يبقى الناجح `accepted` |
| `failed` | لم يصل، والسبب في `error_code` |

يُربط الجهاز بمعرّف الحساب في Supabase، وهو رقم عشوائي لا يظهر لغير صاحبه والإدارة. لذلك لم يُفعَّل Identity Verification في OneSignal. إن فُعّل لاحقًا فيلزم أن يوقّع الخادم رمزًا لكل زبون.

## 3. Cloudflare Pages — المرحلة 9

الرابط: <https://dash.cloudflare.com>

| المشروع | المجلد المنشور |
| --- | --- |
| `al-hatap-customer` | `apps/customer_app/build/web` |
| `al-hatap-admin` | `apps/admin_app/build/web` |

- البناء في GitHub Actions ثم رفع الناتج عبر Wrangler، لأن بيئة بناء Pages لا تتضمن Flutter.
- Pages يعيد `index.html` للمسارات غير المعروفة ما دام لا يوجد `404.html`، فيعمل تحديث الصفحة والروابط المباشرة.
- ترويسات الأمان في `web/_headers`، وتضيف `tool/web_headers.dart` سياسة Content-Security-Policy وقت البناء.
- يمكن وضع Cloudflare Access أمام لوحة الإدارة كطبقة إضافية.

## 4. Cloudflare Turnstile

اختياري. يمنع البرامج الآلية من تجربة كلمات المرور وإنشاء الحسابات. الترتيب مهم: إن فُعّل في Supabase قبل نشر الموقعين بالمفتاح فلن يدخل أحد.

1. من <https://dash.cloudflare.com> ← Turnstile ← Add widget، أضف النطاقين `al-hatap-customer.pages.dev` و`al-hatap-admin.pages.dev`، واختر Managed.
2. ضع **Site Key** في GitHub كمتغير باسم `TURNSTILE_SITE_KEY`، ثم شغّل Deploy web.
3. في Supabase ← Authentication ← Attack Protection، فعّل Captcha واختر Turnstile، وضع **Secret Key** هناك فقط.

يعرض تطبيقا Android وiOS التحقق في نافذة صغيرة عند الدخول، بعنوان موقع الزبائن، لأن Turnstile لا يوفّر مكتبة أصلية. ابنِهما بالمفتاح `TURNSTILE_SITE_KEY` نفسه، وإلا يرفض Supabase الدخول منهما.

## 5. متاجر التطبيقات — المرحلة 9

- Google Play Console وApple Developer Program: حسابان مدفوعان باسم المركز.
- يلزم جهاز macOS أو Runner مناسب لبناء iOS.
- المعرّفان `com.alhatap.customer` و`com.alhatap.admin` لا يمكن تغييرهما بعد أول نشر، لذلك يجب اعتمادهما قبل إعداد Firebase وAPNs.

## الخرائط

خوادم OpenStreetMap العامة محدودة الاستخدام وغير مضمونة للتطبيقات التجارية. تكفي للبداية. عند زيادة الاستخدام اشترك لدى مزوّد بلاطات مبني على OpenStreetMap وضع رابطه في `MAP_TILE_URL`. نص الإسناد ظاهر على الخريطة.
