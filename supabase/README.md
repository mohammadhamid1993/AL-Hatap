# Supabase

هذا المجلد فارغ عمدًا. لا تُكتب أي Migration قبل اعتماد مخطط قاعدة البيانات في بداية المرحلة 3.

| المجلد | المحتوى |
| --- | --- |
| `migrations/` | ملفات SQL مرتبة زمنيًا، تُنشأ بـ `supabase migration new` ولا تُعدَّل بعد تطبيقها |
| `functions/` | Edge Functions (Deno/TypeScript) |
| `seed/` | الإعدادات الأساسية فقط، دون طلبات أو حجوزات وهمية |
| `tests/` | اختبارات pgTAP للـ RLS والـ RPC |
