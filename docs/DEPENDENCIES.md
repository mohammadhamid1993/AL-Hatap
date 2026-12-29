# المكتبات والإصدارات

البيئة: Flutter 3.50.4 وDart 3.14.4.

## مستخدمة الآن

| المكتبة | الإصدار | السبب |
| --- | --- | --- |
| material_ui | 1.14.0 | مكتبة Material الرسمية بعد فصلها عن Flutter |
| flutter_riverpod | 3.5.0 | إدارة الحالة وحقن الاعتماديات |
| go_router | 18.2.1 | التنقل وروابط الويب وDeep Links |
| shared_preferences | 2.5.6 | التفضيلات غير الحساسة مثل الثيم |
| intl | 0.20.3 | يتطلبها كود الترجمة المولّد، ولتنسيق التواريخ والعملة |
| melos | 8.11.1 | تشغيل السكربتات على كل الحزم |
| flutter_lints | 6.0.0 | قواعد التحليل |
| supabase_flutter | 2.18.6 | المصادقة وقاعدة البيانات والتخزين |
| flutter_secure_storage | 11.2.0 | حفظ الجلسة مشفّرة على الجهاز |
| freezed / json_serializable / build_runner | 4.0.3 / 6.15.2 / 2.17.2 | نماذج غير قابلة للتغيير وتحويل JSON |
| cached_network_image | 4.1.2 | تخزين الصور بحجم العرض |
| image_picker | 1.2.4 | اختيار الصور وتصغيرها وضغطها قبل الرفع |
| flutter_map / latlong2 | 8.4.0 / 0.10.1 | تحديد موقع التوصيل على OpenStreetMap |
| geolocator | راجع `pubspec.lock` | موقع الجهاز عند طلبه |
| audioplayers | راجع `pubspec.lock` | أصوات تطبيق الزبائن القصيرة |
| url_launcher / share_plus | راجع `pubspec.lock` | فتح واتساب والخرائط، ومشاركة الدعوات والتقارير |
| pdf / printing / barcode | راجع `pubspec.lock` | الفاتورة، وسجل صيانة السيارة في تطبيق الزبائن، ورمز QR للتحقق الثنائي |
| http / uuid / crypto | راجع `pubspec.lock` | طلبات الشبكة وأرقام منع التكرار |
| webview_flutter | 4.14.1 | نافذة تحقق Turnstile على Android وiOS فقط، إذ لا توجد له مكتبة أصلية |
| onesignal_flutter | 5.9.1 | الإشعارات على Android وiOS. الويب يستخدم سكربت OneSignal عبر `package:web` |

لم تُستخدم `flutter_image_compress` لأن `image_picker` يضغط الصور، ولا `drift` لأن طابور المخزون قائمة صغيرة تكفيها `shared_preferences`، ومنع التكرار يتم في الخادم.
