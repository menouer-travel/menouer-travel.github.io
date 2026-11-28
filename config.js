// ============================================================
//  منصة منور ترافل — إعدادات الاتصال بقاعدة البيانات (Supabase)
//  Menouer Travel Platform — connection settings
// ============================================================
//
//  بعد ما تنشئ مشروع Supabase المجاني (شوف README_DEPLOIEMENT.md):
//  1) روح لـ Project Settings → API في لوحة Supabase
//  2) انسخ "Project URL" وحطّو هنا في بلاصة SUPABASE_URL
//  3) انسخ مفتاح "anon public" وحطّو هنا في بلاصة SUPABASE_ANON_KEY
//
//  ملاحظة: المفتاح anon مصمّم باش يتنشر في المتصفح، بصح لازم
//  تعرف بلي الحماية هنا على مستوى التطبيق (رقم سري لكل موظف)،
//  ماشي حماية بنكية — هذي أداة داخلية للفريق (شوف التعليق في
//  schema.sql لمزيد من التفاصيل).

const SUPABASE_URL = "https://nrvdivbzpfnvdvjpwode.supabase.co"; // ← حط رابط مشروعك هنا
const SUPABASE_ANON_KEY = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im5ydmRpdmJ6cGZudmR2anB3b2RlIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTU4MTIzOTAsImV4cCI6MjExMTM4ODM5MH0.pZVntOG8CN1s9f7B6I6tuzCtcJur_IHwk3RRCuRAvu0";            // ← حط مفتاح anon public هنا
