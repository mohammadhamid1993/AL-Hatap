# النشر

نفّذ الأقسام بالترتيب. القيم السرية تُدخل في لوحة الخدمة أو في GitHub Secrets فقط، ولا تُرسل في محادثة.

## 1. Supabase

> الخطوتان 1 و2 منفّذتان على مشروع `AL-HATAP`. بقي تعيين المدير. نفّذ الخطوة 1 مجددًا بعد كل ملف جديد في `migrations/`.

1. طبّق القاعدة والبيانات المرجعية والدوال من جهاز عليه Supabase CLI ‏3.8 أو أحدث:

```bash
supabase link --project-ref <PROJECT_REF>
```

```bash
supabase db push --include-seed
```

```bash
supabase functions deploy reset-password push
```

2. من Authentication:
   - Email مفعّل، وConfirm email معطّل، وPhone معطّل، وأقل طول لكلمة المرور 8.
   - Hooks: ‏Send Email على الدالة `private.drop_email`. **لا تفتح التسجيل للزبائن قبله**، فمن دونه قد تصل رسائل إلى صناديق بريد لا يملكونها.
   - Multi-Factor: ‏TOTP مفعّل.
3. سجّل حساب المدير في تطبيق الزبائن، ثم نفّذ في SQL Editor:

```sql
select private.grant_admin('07XXXXXXXXX');
```

هذا الحساب **مالك** يرى كل شيء. يضيف بقية الموظفين من اللوحة: الإعدادات ← الموظفون.

## 2. الموقعان على Cloudflare Pages

1. لا تنشئ شيئًا في Cloudflare: ينشئ **Deploy web** المشروعين `al-hatap-customer` و`al-hatap-admin` عند أول تشغيل.
2. في GitHub: ‏Settings ← Secrets and variables ← Actions:

| الاسم | النوع |
| --- | --- |
| `SUPABASE_URL`, `SUPABASE_PUBLISHABLE_KEY` | Variable، اختياريان. القيم الافتراضية في `tool/write_config.sh` |
| `ONESIGNAL_APP_ID`, `MAP_TILE_URL` | Variable، اختياريان |
| `TURNSTILE_SITE_KEY` | Variable، اختياري. راجع [التحقق من الروبوتات](INTEGRATION_PLAN.md#4-cloudflare-turnstile) |
| `CLOUDFLARE_ACCOUNT_ID` | Secret |
| `CLOUDFLARE_API_TOKEN` بصلاحية Cloudflare Pages: Edit فقط | Secret |

3. شغّل **Deploy web** من تبويب Actions. للنشر التلقائي مع كل تغيير على `main` أضف المتغير `DEPLOY_WEB` بقيمة `true`.

تضيف `tool/build_web.sh` سياسة Content-Security-Policy من قيم الإعدادات. إن غيّرت خادم الخرائط أو Supabase فأعد البناء، وإلا منع المتصفح الاتصال.

يحتفظ `web/sw.js` بنسخة من ملفات التطبيق ليفتح دون اتصال. الشبكة أولًا دائمًا، فلا يبقى أحد على نسخة قديمة.

## 3. الإشعارات

راجع [خطة الربط](INTEGRATION_PLAN.md#2-onesignal). يعمل النظام كاملًا من دونها، وتبقى الإشعارات داخل التطبيق.

## 4. Google Play

1. أنشئ مفتاح الرفع على جهازك مرة واحدة، واحفظ نسخة احتياطية منه خارج الجهاز:

```bash
keytool -genkeypair -v -keystore upload.jks -alias upload -keyalg RSA -keysize 4096 -validity 10000
```

2. أضف أسرار GitHub: ‏`ANDROID_KEYSTORE_BASE64` (ناتج `base64 -w0 upload.jks`)، و`ANDROID_KEYSTORE_PASSWORD`، و`ANDROID_KEY_ALIAS`.
3. شغّل **Android bundle**، ثم نزّل ملف `.aab` وارفعه إلى Play Console. رقم البناء يجب أن يزيد كل مرة.

تعبئة صفحة المتجر:

- سياسة الخصوصية: `https://<نطاق الزبائن>/account/privacy`
- رابط حذف الحساب: `https://<نطاق الزبائن>/account/profile`
- Data safety: الاسم، ورقم الهاتف، والعنوان، والموقع الدقيق (اختياري، عند طلب التوصيل)، والصور (اختيارية)، والتعليقات العامة، وسجل المشتريات، ومعرّف الجهاز للإشعارات. البيانات مشفّرة أثناء النقل، ويمكن حذفها. لا إعلانات ولا تتبع.

## 5. App Store

يلزم حساب Apple Developer مدفوع وجهاز macOS.

1. افتح `apps/customer_app/ios/Runner.xcworkspace` واختر الفريق في Signing & Capabilities. القدرة Push Notifications مضافة في `Runner.entitlements`.
2. ابنِ وارفع عبر Xcode أو Transporter:

```bash
cd apps/customer_app && flutter build ipa --dart-define-from-file=config/production.json
```

3. App Privacy: البيانات نفسها أعلاه، مرتبطة بالمستخدم، ولا تُستخدم للتتبع. حذف الحساب متاح داخل التطبيق كما تشترط Apple.
4. زوّد المراجعين بحساب تجريبي مسجّل في التطبيق.

لا يعرض تطبيق iOS عدد الإشعارات على الأيقونة ولا صورًا داخلها، لذلك لا يحتاج إلى Notification Service Extension. لكن من دونها لا يصل تأكيد التسليم من iOS إلى OneSignal.

## قبل الإطلاق

- [ ] اضبط بيانات المركز وأوقات العمل ورسوم التوصيل من لوحة الإدارة، وأضف الخدمات والمنتجات.
- [ ] اكتب نبذة المركز وقيمة كوبون الدعوة ومزايا المستويات. الدعوات متوقفة حتى تحدد قيمة الكوبون.
- [ ] راجع نص سياسة الخصوصية مع المركز، ومع مختص قانوني إن أمكن.
- [ ] تأكد من خطة النسخ الاحتياطي في Supabase.
- [ ] جرّب حجزًا وطلبًا حقيقيين من هاتف، ثم أنهِهما من اللوحة.
- [ ] يُفضّل وضع Cloudflare Access أمام لوحة الإدارة.
