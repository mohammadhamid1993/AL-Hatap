# مخطط قاعدة البيانات

**الحالة: معتمد ومنفّذ** في `supabase/migrations`، ومختبر على Supabase محلي. لم يُطبَّق على مشروع مستضاف بعد.

## ما تغيّر عند التنفيذ

- **حدود ضد إساءة الاستخدام:** 3 حجوزات مفتوحة لكل زبون (يغيّرها المدير)، و5 طلبات بانتظار التأكيد، و20 سيارة. من دونها يستطيع زبون واحد إشغال كل المواعيد.
- **الدخول بالهاتف** يمر عبر بريد مشتق من الرقم. راجع `INTEGRATION_PLAN.md`.
- **رفع رسوم التوصيل** ممكن قبل تأكيد الطلب فقط، ويصل الزبون إشعار بالإجمالي الجديد.
- **نصوص الإشعارات** محفوظة بالعربية والإنجليزية.
- **أسماء الدوال:** تسجيل الزيارة `record_visit`، وتأكيد الطلب `set_order_status` بالحالة `preparing`.

## القرارات المعتمدة

| # | السؤال | القرار | ملاحظة |
| --- | --- | --- | --- |
| 1 | هل تغطي مكافأة الولاء أي نوع زيت مهما كان سعره؟ | نعم، أي نوع | إن أردت حدًا أعلى، يُضاف مبلغ أقصى ويدفع الزبون الفرق |
| 2 | هل الطاقة الاستيعابية رقم واحد للمركز، أم لكل نوع خدمة؟ | رقم واحد: عدد السيارات في الوقت نفسه | إن كان للإطارات أو الزيت مكان مستقل، تصبح الطاقة لكل تصنيف خدمات |
| 3 | هل رسوم التوصيل موحّدة لكل المحافظات؟ | 5000 د.ع للجميع، مع إمكانية سعر خاص أو إيقاف التوصيل لمحافظة | لا شيء، المخطط يدعم الاثنين |
| 4 | متى يُحذف موقع التوصيل بعد انتهاء الطلب؟ | بعد 7 أيام | طلبت عدم حفظ العنوان دائمًا، لكن الطلب يحتاجه حتى التسليم |
| 5 | هل يحتاج دخول المدير رمزًا من تطبيق مصادقة؟ | نعم | كلمة المرور وحدها تحمي كل بيانات المركز |
| 6 | حتى متى يستطيع الزبون إلغاء الحجز؟ | قبل الموعد بساعتين | قيمة يغيّرها المدير لاحقًا |

**أضفت أشياء لم تطلبها لأن النظام يحتاجها:**

- **حذف الحساب من داخل التطبيق.** تشترطه Apple وGoogle على التطبيقات التي فيها إنشاء حساب.
- **سعر "يبدأ من" للخدمات،** لأن الصيانة قد لا يكون لها سعر ثابت.
- **سجل خدمات موحّد** يجمع الحجوزات المكتملة والزيارات الحضورية، ومنه يُحسب الولاء وإيراد الخدمات.
- **قائمة شركات وموديلات،** لأن مطابقة المنتج مع السيارة لا تعمل مع نص يكتبه كل زبون بطريقته.

**خارج هذا المخطط:** المرتجعات بعد اكتمال الطلب، والكوبونات، وتعدد الفروع، وأدوار الموظفين، والدفع الإلكتروني.

**خطر معروف:** دون SMS OTP يستطيع أي شخص التسجيل برقم ليس له. لذلك لا يمنح الرقم وحده أي سجل سابق، ويستطيع المدير تحرير الرقم لصاحبه بعد التحقق منه.

## قواعد عامة

- المفتاح الأساسي `id uuid`، ولكل جدول `created_at`. الجداول القابلة للتعديل لها `updated_at` بـ Trigger.
- المبالغ `bigint` بالدينار، بلا كسور، مع `CHECK (>= 0)`.
- الأوقات `timestamptz`. حدود اليوم وساعات العمل تُحسب بتوقيت `Asia/Baghdad`.
- المحتوى الذي يكتبه المدير له `*_ar` إلزامي و`*_en` اختياري. عند غياب الإنجليزي يُعرض العربي.
- ما ارتبط بسجل سابق لا يُحذف بل يُعطّل. الحجز والطلب يحفظان الاسم والسعر وقت الإنشاء، فلا يغيّرهما تعديل لاحق.
- الحالات أنواع Enum، وقيمها هي نفسها في `packages/models`.
- مخطط `public` متاح للـ API وعليه RLS كامل. مخطط `private` غير متاح للـ API إطلاقًا.

## العلاقات

### الزبائن والحجوزات والولاء

```mermaid
erDiagram
    auth_users |o--o| profiles : "حساب اختياري"
    auth_users ||--o| admin_users : ""
    profiles ||--o{ vehicles : ""
    profiles ||--o{ bookings : ""
    vehicles ||--o{ bookings : ""
    bookings ||--|{ booking_services : ""
    bookings ||--|{ booking_status_history : ""
    service_categories ||--o{ services : ""
    services ||--o{ service_images : ""
    services ||--o{ booking_services : ""
    booking_services |o--o| service_records : "عند الاكتمال"
    profiles ||--o{ service_records : ""
    service_records ||--o| loyalty_transactions : "تبديل زيت مدفوع"
    profiles ||--|| loyalty_accounts : ""
    loyalty_accounts ||--o{ loyalty_transactions : ""
    loyalty_accounts ||--o{ loyalty_rewards : ""
    loyalty_rewards |o--|{ loyalty_transactions : "تستهلك 9"
    profiles ||--o{ invitations : ""
```

### المتجر والطلبات

```mermaid
erDiagram
    product_categories ||--o{ products : ""
    products ||--o{ product_images : ""
    products ||--o{ product_vehicle_compatibility : ""
    vehicle_makes ||--o{ vehicle_models : ""
    vehicle_makes ||--o{ product_vehicle_compatibility : ""
    vehicle_models |o--o{ product_vehicle_compatibility : ""
    products ||--|| inventory : ""
    inventory ||--o{ inventory_movements : ""
    profiles ||--o{ orders : ""
    orders ||--|{ order_items : ""
    products ||--o{ order_items : ""
    order_items |o--o{ inventory_movements : ""
    orders ||--o| order_delivery_details : "حتى الحذف"
    governorates ||--o{ order_delivery_details : ""
    orders ||--|{ order_status_history : ""
```

## الجداول

### الأشخاص

**`profiles`** — سجل الزبون في المركز، سواء كان له حساب أم لا.

| العمود | ملاحظات |
| --- | --- |
| `user_id` | إلى `auth.users`، فريد، وفارغ للزبون الحضوري |
| `full_name` | 2 إلى 80 حرفًا |
| `phone` | بصيغة `+9647XXXXXXXXX`. فريد بين الحسابات، وفريد بين السجلات الحضورية |
| `marketing_opt_in` | موافقة على إشعارات العروض، والافتراضي لا |
| `is_blocked` | يمنع الحجز والطلب |
| `avatar_path` | صورة شخصية في الحاوية `avatars` |
| `visits` | عدد الزيارات غير الملغاة، ويحدد المستوى |
| `referral_code` | رمز دعوة الأصدقاء |
| `merged_into` | السجل الذي دُمج فيه بعد قبول دعوة |
| `deleted_at` | بعد حذف الحساب يُمحى الاسم والهاتف ويبقى السجل المالي مجهولًا |

**`admin_users`** — `user_id` (مفتاح أساسي)، و`is_owner`، و`permissions`، و`is_active`. يُضاف المالك من SQL فقط عبر `private.grant_admin`. ويضيف المالك الموظفين عبر `save_staff`، ولا يستطيع أحد تقييد مالك أو إزالته من اللوحة. الصلاحيات: `bookings`, `orders`, `customers`, `catalog`, `offers`, `comments`, `reports`, `settings`.

**`vehicles`** — `profile_id`، ثم `make_id` و`model_id`، أو `other_make` و`other_model` إن لم توجد السيارة في القائمة. `year` من 1950 إلى السنة القادمة، و`plate_number`، و`image_path` الاختياري، و`deleted_at`.

**`vehicle_makes`** و**`vehicle_models`** — القائمة المرجعية، ويديرها المدير.

**`invitations`** — `profile_id` للسجل الحضوري، و`token_hash`، و`expires_at` (7 أيام)، و`used_at`، و`used_by`، و`revoked_at`. لا يُحفظ الرمز نفسه، ودعوة فعالة واحدة لكل سجل.

**`password_reset_requests`** — `phone`، و`user_id`، و`status` ‏(`pending`, `issued`, `used`, `expired`, `rejected`)، و`token_hash`، و`expires_at` (30 دقيقة)، و`failed_attempts` (5 كحد أقصى)، و`handled_by`.

### الخدمات والحجوزات

**`service_categories`** — الاسم، و`sort_order`، و`is_active`. تُنشأ التصنيفات الأربعة في Seed.

**`services`** — `category_id`، والاسم والوصف، و`price`، و`old_price` للسعر قبل التخفيض (اختياري وأعلى من `price`، للعرض فقط)، و`price_is_starting`، و`duration_minutes` (5 إلى 1440)، و`counts_for_loyalty` لتبديل الزيت، و`is_bookable`، و`is_active`.

**`service_images`** — `service_id`، و`storage_path`، و`sort_order`.

**`booking_settings`** — صف واحد:

| العمود | الافتراضي |
| --- | --- |
| `capacity`: عدد السيارات في الوقت نفسه | 1 |
| `max_bookings_per_day` | فارغ، أي بلا حد |
| `slot_interval_minutes` | 30 |
| `min_notice_minutes`: أقرب موعد مسموح | 60 |
| `max_days_ahead` | 30 |
| `cancel_cutoff_minutes` | 120 |

**`business_hours`** — `weekday`، و`opens_at`، و`closes_at`. يمكن إضافة أكثر من فترة لليوم لدعم الاستراحة، ويمنع قيد Exclusion تداخلها. يوم بلا فترات يعني مغلق. لا تمتد الفترة بعد منتصف الليل.

**`holidays`** — `starts_on`، و`ends_on`، و`name`.

**`bookings`** — `booking_number` للعرض، و`profile_id`، و`vehicle_id`، و`starts_at`، و`ends_at`، و`status`، و`use_reward` لطلب استخدام المكافأة، و`customer_note`، و`cancelled_by`، و`cancel_reason`.

**`booking_services`** — `booking_id`، و`service_id`، والاسم والسعر والمدة وقت الحجز. فريد على `(booking_id, service_id)`.

**`booking_status_history`** — الحالة، ومن غيّرها، ومتى، وملاحظة.

**`service_records`** — كل خدمة أُنجزت فعلًا.

| العمود | ملاحظات |
| --- | --- |
| `profile_id`, `vehicle_id` | السيارة اختيارية للزيارة الحضورية |
| `service_id`, `service_name` | |
| `amount_paid` | المبلغ الفعلي، وصفر عند استخدام المكافأة |
| `booking_service_id` | فريد، وفارغ للزيارة الحضورية |
| `performed_at`, `recorded_by` | |
| `voided_at`, `void_reason` | لتصحيح الخطأ دون حذف |

### المتجر

**`product_categories`** — مثل تصنيفات الخدمات.

**`products`** — `category_id`، والاسم والوصف، و`price`، و`old_price` كما في الخدمات، و`specs` ‏(JSON: قائمة اسم وقيمة)، و`fits_all_vehicles`، و`is_active`، و`is_featured`، و`is_in_stock`. يُحدَّث الأخير بـ Trigger من المخزون، فيرى الزبون "متوفر" أو "عند الطلب" دون أي كمية.

**`product_images`** — `product_id`، و`storage_path`، و`sort_order`.

**`product_vehicle_compatibility`** — `product_id`، و`make_id` إلزامي، و`model_id` و`year_from` و`year_to` اختيارية. سنة واحدة تعني أن البداية تساوي النهاية. يجب أن يتبع الموديل الشركة نفسها بمفتاح أجنبي مركّب.

**`inventory`** — `product_id` (مفتاح أساسي)، و`quantity` مع `CHECK (>= 0)`، و`low_stock_threshold`.

**`inventory_movements`** — سجل للإضافة فقط: `delta`، و`quantity_after`، و`reason` ‏(`initial`, `restock`, `adjustment`, `order_confirmed`, `order_cancelled`)، و`order_item_id`، و`note`، و`created_by`. قيد فريد على `(order_item_id, reason)` يمنع خصم الطلب نفسه مرتين.

**`delivery_settings`** — صف واحد: `default_fee` ‏(5000)، و`is_enabled`.

**`governorates`** — الاسم، و`fee_override` الاختياري، و`is_enabled`.

**`orders`**

| العمود | ملاحظات |
| --- | --- |
| `order_number` | رقم متسلسل للعرض والفاتورة |
| `profile_id` | |
| `customer_name`, `customer_phone` | وقت الطلب |
| `fulfillment` | `delivery` أو `pickup` للطلب كله |
| `status` | |
| `subtotal`, `delivery_fee`, `total` | يُلزم قيد بأن المجموع صحيح، وبأن رسوم الاستلام صفر |
| `customer_note`, `reject_reason`, `completed_at` | |

**`order_items`** — `product_id`، والاسم والسعر وقت الطلب، و`quantity` ‏(1 إلى 99)، و`line_total` محسوب تلقائيًا. فريد على `(order_id, product_id)`.

**`order_delivery_details`** — `governorate_id`، و`latitude`، و`longitude`، و`notes`، و`purge_after`. منفصل عن الطلب حتى يُحذف وحده بمهمة مجدولة.

**`order_status_history`** — مثل سجل حالات الحجز.

السلة تبقى على جهاز الزبون ولا تُحفظ في الخادم.

### الولاء

**`loyalty_accounts`** — `profile_id` (مفتاح أساسي)، و`punches` لعدد العمليات الحالية. يُقفل هذا الصف عند كل تغيير، فلا تُحسب عمليتان متزامنتان خطأً.

**`loyalty_transactions`** — `profile_id`، و`service_record_id` الفريد، و`reward_id`، و`voided_at`. كل عملية تُستهلك في مكافأة واحدة فقط.

**`loyalty_rewards`** — `profile_id`، و`required_count`، و`status` ‏(`available`, `redeemed`, `voided`)، و`earned_at`، و`redeemed_at`، و`redeemed_record_id` الفريد.

### العروض والإشعارات

**`banners`** — العنوان، و`image_path`، و`starts_at`، و`ends_at`، و`product_id` أو `service_id` وليس كلاهما، و`is_active`، و`sort_order`.

**`notifications`** — `profile_id`، و`for_staff` لما يظهر في اللوحة لا في تطبيق الزبائن، و`type`، والعنوان والنص، و`entity_type`، و`entity_id`، و`read_at`. تظهر في التطبيق حتى لو فشل الـ Push.

**`notification_logs`** — صف لكل محاولة إرسال: `notification_id`، و`attempt`، و`onesignal_id`، و`status` ‏(`queued`, `accepted`, `delivered`, `failed`)، و`error_code`، و`tries`، و`due_at` موعد المحاولة أو المتابعة التالية.

### التذكير والتقييم والمفضلة والكوبونات

**`broadcasts`** — ما يكتبه المركز لزبائنه: `kind` ‏(`greeting`, `offer`, `product`, `service`)، و`title`، و`body`، و`entity_id` ما يفتحه الإشعار، و`audience`، و`recipients`. يصل كل زبون صف في `notifications` يحمل `broadcast_id`.

يرسل `send_broadcast` ويعدّ `preview_broadcast` قبل الإرسال، ويعرض `list_broadcasts` المرسل وعدد من قرأه. الفئات في `audience`: ‏`all`، و`make` أصحاب شركة سيارات، و`level`، و`away` لم يزوروا منذ `days`، و`new` بلا زيارة، و`people` حتى 20 بالاسم. العرض والمنتج والخدمة تصل إلى من فعّل `marketing_opt_in` فقط، إلا من اختير بالاسم. بقي `send_message` و`announce_offer` للنسخ الأقدم من 1.4.0.

**`oil_reminders`** — تذكير واحد لكل سيارة، ينشئه أو يجدّده تسجيل تبديل زيت المحرك: `changed_on`، و`due_on`، و`is_enabled`، و`last_stage` آخر إشعار أُرسل. المدة من `app_settings.oil_change_interval_days` (90 يومًا)، ويغيّر الزبون موعده عبر `set_oil_reminder`. ترسل المهمة `oil-reminders` الإشعارات كل صباح: قبل 7 أيام، وقبل يوم، وفي اليوم نفسه.

**`reviews`** — `rating` من 1 إلى 5 وتعليق، لحجز أو طلب مكتمل، مرة واحدة لكل منهما عبر `submit_review`.

**`favorites`** — `profile_id` و`product_id`. يصل إشعار عندما يتوفر المنتج أو ينخفض سعره.

**`coupons`** — رمز بنسبة أو مبلغ، ومدته وحدوده. لطلبات المتجر فقط، ويحسبه الخادم في `quote_order` و`create_order`.

**`discount_ends_at`** في `services` و`products`: تعيد المهمة `end-discounts` السعر السابق خلال دقيقة من انتهاء العرض.

**`send_test_push` و`test_push_result`** — إشعار تجريبي للزبون نفسه ونتيجته. لا يستخدمه التطبيق الآن.

### التعليقات والإعجاب

**`comments`** — `product_id` أو `service_id` وليس كلاهما، و`parent_id` للرد (مستوى واحد)، و`by_staff`، و`body` حتى 500 حرف. يقرؤها الجميع عبر `get_comments` التي تعيد الاسم والصورة فقط. الكتابة عبر `add_comment` والحذف عبر `delete_comment`: لصاحب التعليق أو لموظف له صلاحية `comments`. يغلقها `set_comments_open` لمنتج أو خدمة (`comments_open`) أو للكل (`app_settings.comments_enabled`).

**`service_likes`** للخدمات و**`favorites`** للمنتجات. العدد في `likes_count` و`comments_count` يحدّثه Trigger.

### العمل الإضافي وتغيير الموعد

**`booking_extras`** — عطل ظهر أثناء العمل: الاسم والسعر و`status` ‏(`waiting`, `accepted`, `declined`, `withdrawn`). يقترحه الموظف بـ `propose_extra` ويجيب الزبون بـ `answer_extra`. عند إنهاء الحجز يُسجَّل المقبول في `service_records` بسعره.

`reschedule_booking` ينقل الحجز دون إلغائه. إن نقله الزبون عاد إلى `pending`، وإن نقله المركز بقي مؤكدًا ووصل الزبون إشعار.

### المستويات ودعوة الأصدقاء

**`customer_levels`** — `silver` و`gold` و`diamond`: عدد الزيارات المطلوب والمزايا. القيم الأولى 3 و8 و15.

عند أول خدمة مسجّلة لصديق مدعو ينشئ الخادم كوبونًا لكل منهما، مربوطًا بصاحبه (`coupons.profile_id`). قيمته `app_settings.referral_amount`، والفارغ يعني أن الدعوات متوقفة.

### حماية حسابات اللوحة

كل دخول من جهاز جديد يرسل إشعارًا للمالكين ولصاحب الحساب. `my_sessions` و`end_my_sessions` لعرض الأجهزة وإنهاء جلساتها، ويرفض `private.can` أي جلسة أُنهيت فورًا دون انتظار انتهاء الرمز. `activity_log` يعرض للمالك ما فعله كل موظف والقيمة قبل التغيير وبعده.

### النظام

**`app_settings`** — صف واحد: رقم WhatsApp، والعنوان، وموقع المركز، وعدد عمليات الولاء (9)، ومدة الاحتفاظ بموقع التوصيل.

**`audit_logs`** — للإضافة فقط: `actor_id`، و`action`، و`entity_type`، و`entity_id`، و`before`، و`after`، دون أي رموز.

**في مخطط `private`:** ‏`idempotency_keys` لمنع تكرار العمليات، و`rate_limits`، و`webhook_events` لمنع إعادة استخدام Webhook.

## العمليات الحساسة

كلها RPC داخل معاملة واحدة. يتحقق كل منها من المستخدم، وتأخذ عمليات الإنشاء والمخزون والولاء `request_id` فريدًا. إعادة إرسال الرمز نفسه تعيد النتيجة الأولى دون تنفيذ ثانٍ.

### إنشاء حجز

1. قفل اليوم المطلوب بـ `pg_advisory_xact_lock`، فتُعالج طلبات اليوم نفسه واحدًا بعد الآخر.
2. التحقق من ملكية السيارة، وأن الخدمات مفعّلة.
3. حساب المدة من قاعدة البيانات، لا من التطبيق.
4. التحقق من ساعات العمل والعطل وأقرب وأبعد موعد والحد اليومي.
5. التأكد من أن عدد الحجوزات المتزامنة أقل من الطاقة طوال المدة. الحجز `pending` يشغل مكانًا.
6. الإدخال، أو إرجاع `slot_unavailable`.

### إنشاء طلب

1. يرسل التطبيق المنتجات والكميات والإجمالي الذي رآه الزبون.
2. يحسب الخادم الأسعار والرسوم من جديد.
3. إذا اختلف الإجمالي يُرفض الطلب بـ `price_changed` مع السعر الجديد، ليوافق عليه الزبون.
4. لا يُمس المخزون.

### تأكيد طلب

1. قفل الطلب، ثم صفوف المخزون بترتيب ثابت لتجنب Deadlock.
2. إذا نقصت كمية أي منتج يفشل التأكيد كاملًا مع قائمة النواقص. يضيف المدير الكمية عند توفرها ثم يؤكد، أو يرفض الطلب.
3. الخصم وتسجيل الحركة وتغيير الحالة معًا.

إلغاء طلب بعد تأكيده يعيد الكمية مرة واحدة.

### إكمال حجز أو تسجيل زيارة

1. إنشاء `service_records` بالمبلغ الفعلي.
2. تبديل الزيت المدفوع يضيف عملية ولاء. المجاني لا يُحسب.
3. عند العملية التاسعة تُنشأ مكافأة وتُربط بها العمليات التسع ويصل إشعار.
4. إذا وُجدت مكافأة متاحة ينبّه النظام المدير قبل تسجيل عملية مدفوعة. إن دفع الزبون رغم ذلك، تُحسب العملية للدورة التالية التي تظهر بعد استخدام المكافأة.

لا يمكن إلغاء عملية استُهلكت في مكافأة مستخدمة.

### قبول دعوة

يسجّل الزبون دخوله ثم يدخل الرمز. تنتقل السيارات وسجل الخدمات والولاء من السجل الحضوري إلى حسابه في معاملة واحدة، وتُحسب عمليات السجلين معًا. تطابق رقم الهاتف وحده لا يربط شيئًا.

### استعادة كلمة المرور

الرد على الطلب واحد سواء كان الرقم مسجلًا أم لا. يرسل المدير الرمز إلى الرقم المسجل فقط، فوصول الرسالة هو إثبات الهوية. بعد التغيير تُلغى كل الجلسات السابقة.

## انتقالات الحالة

أي انتقال غير مذكور يرفضه الخادم.

| الحجز | إلى |
| --- | --- |
| `pending` | `confirmed`, `cancelled` |
| `confirmed` | `in_progress`, `cancelled` |
| `in_progress` | `completed`, `cancelled` |

| الطلب | إلى |
| --- | --- |
| `pending_confirmation` | `preparing`, `rejected`, `cancelled` |
| `preparing` | `ready_for_pickup` للاستلام، `out_for_delivery` للتوصيل، `cancelled` |
| `ready_for_pickup`, `out_for_delivery` | `completed`, `cancelled` |

يلغي الزبون الحجز وهو `pending` أو `confirmed` وقبل المهلة، ويلغي الطلب وهو `pending_confirmation` فقط. بقية الانتقالات للمدير.

## الصلاحيات (RLS)

| البيانات | زائر | زبون | مدير |
| --- | --- | --- | --- |
| الخدمات والمنتجات والصور والتوافق والبانرات الفعالة | قراءة | قراءة | إدارة |
| ساعات العمل والعطل وإعدادات الحجز والتوصيل والمركز | قراءة | قراءة | إدارة |
| `profiles` | لا | قراءة سجله، وتعديل الاسم وموافقة العروض فقط | قراءة، والتعديل عبر RPC |
| `vehicles` | لا | إدارة سياراته | قراءة وإضافة |
| الحجوزات والطلبات وتفاصيلها وسجل الخدمات | لا | قراءة ما يخصه، والتغيير عبر RPC | قراءة، والتغيير عبر RPC |
| الولاء | لا | قراءة ما يخصه | قراءة، والتغيير عبر RPC |
| `notifications` | لا | قراءة ما يخصه وتعليمه مقروءًا | قراءة |
| المخزون وحركاته | لا | لا | قراءة، والتغيير عبر RPC |
| الدعوات وطلبات كلمة المرور وسجلات الإرسال | لا | لا | قراءة دون `token_hash` |
| `admin_users` و`audit_logs` | لا | لا | للمالك فقط، عبر RPC |
| `comments` | قراءة عبر RPC | كتابة، وحذف ما كتبه | قراءة ورد وحذف |

- عمود المدير أعلاه يعني المالك، أو موظفًا له الصلاحية المناسبة. تقرأ `private.can('…')` الجدول `admin_users` في كل طلب، وتشترط التحقق الثنائي وجلسة لم تُنهَ. `private.is_admin()` للمالك وحده، وهو الافتراضي لكل ما لم تُفتح صلاحيته بالاسم.
- دوال `SECURITY DEFINER` لها `search_path` فارغ، وصلاحية التنفيذ تُمنح بالاسم لا للجميع.

**التخزين:** حاوية `catalog` عامة للقراءة ويكتب فيها المدير. حاوية `vehicles` خاصة، ولكل زبون مجلده. حاوية `avatars` عامة للقراءة حتى 1MB، ويكتب كل زبون في مجلده. الأنواع JPEG وPNG وWebP حتى 5MB، ويفرضها الخادم.

## الفهارس الأساسية

| الجدول | الفهرس | الغرض |
| --- | --- | --- |
| `bookings` | `(starts_at, ends_at)` للحجوزات غير الملغاة | المواعيد المتاحة والتقويم |
| `bookings`, `orders` | `(profile_id, created_at desc)` | قوائم الزبون |
| `orders` | `(status, created_at desc)` | قائمة المدير |
| `orders` | `(completed_at)` | التقارير |
| `service_records` | `(performed_at)` و`(vehicle_id, performed_at desc)` | التقارير وسجل السيارة |
| `products` | `(category_id)` للمنتجات الفعالة، وTrigram على الاسم | المتجر والبحث |
| `product_vehicle_compatibility` | `(make_id, model_id)` | الفلترة بالسيارة |
| `inventory_movements` | `(product_id, created_at desc)` | سجل الحركات |
| `notifications` | `(profile_id, created_at desc)` | قائمة الإشعارات |

يُضاف فهرس لكل مفتاح أجنبي لا يغطيه فهرس آخر.

## التقارير

إيراد الخدمات من `service_records` غير الملغاة، وإيراد المتجر من `orders` المكتملة شاملًا رسوم التوصيل، وتُعرض الرسوم منفصلة. الأرقام إيرادات وليست أرباحًا، لأن النظام لا يحفظ تكلفة الشراء.

## Seed

الإعدادات، والتصنيفات الأربعة، والمحافظات، وقائمة شركات السيارات وموديلاتها. لا خدمات أو منتجات أو زبائن وهميين. ساعات العمل يدخلها المدير، ولا يمكن الحجز قبل إدخالها.

## ترتيب التنفيذ

1. الأنواع والدوال المساعدة والأشخاص.
2. الخدمات والمنتجات والمخزون.
3. الحجوزات، مع اختبار حجوزات متزامنة فعلية.
4. الطلبات والمخزون.
5. الولاء والدعوات.
6. الإشعارات والسجلات والتقارير.
7. التخزين وSeed.

تُختبر كل خطوة محليًا، ومنها أن الزبون A لا يصل إلى بيانات الزبون B، قبل تطبيقها على مشروع Supabase.
