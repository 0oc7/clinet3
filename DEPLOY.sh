#!/bin/bash

# ===================================
# OTRUJJAH - Deployment Script
# ===================================

echo "🚀 بدء عملية النشر على Vercel..."
echo ""
echo "⚠️  تأكد من:"
echo "   1. تثبيت Vercel CLI: npm install -g vercel"
echo "   2. تسجيل الدخول: vercel login"
echo "   3. إضافة Environment Variables في Vercel Dashboard"
echo ""
read -p "هل أنت جاهز للمتابعة؟ (y/n) " -n 1 -r
echo ""
if [[ ! $REPLY =~ ^[Yy]$ ]]
then
    exit 1
fi

# ===================================
# 1. نشر Backend
# ===================================
echo ""
echo "📦 الخطوة 1/3: نشر Backend (API)..."
echo "   المجلد: server/"
cd server

echo "   تشغيل: vercel --prod"
vercel --prod

if [ $? -eq 0 ]; then
    echo "   ✅ تم نشر Backend بنجاح"
    echo ""
    echo "   ⚠️  لا تنسَ إضافة Environment Variables في Vercel Dashboard:"
    echo "      - DB_HOST"
    echo "      - DB_PORT"
    echo "      - DB_USER"
    echo "      - DB_PASSWORD"
    echo "      - DB_NAME"
    echo "      - JWT_SECRET"
    echo "      - NODE_ENV=production"
    echo ""
    read -p "   هل أضفت Environment Variables؟ (y/n) " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]
    then
        echo "   ⚠️  يرجى إضافة Environment Variables ثم إعادة النشر"
        exit 1
    fi
else
    echo "   ❌ فشل نشر Backend"
    exit 1
fi

cd ..

# ===================================
# 2. نشر Client
# ===================================
echo ""
echo "📦 الخطوة 2/3: نشر Client (موقع العملاء)..."
echo "   المجلد: client/"
cd client

echo "   تشغيل: vercel --prod"
vercel --prod

if [ $? -eq 0 ]; then
    echo "   ✅ تم نشر Client بنجاح"
else
    echo "   ❌ فشل نشر Client"
    exit 1
fi

cd ..

# ===================================
# 3. نشر Admin Panel
# ===================================
echo ""
echo "📦 الخطوة 3/3: نشر Admin Panel (لوحة التحكم)..."
echo "   المجلد: admin/"
cd admin

echo "   تشغيل: vercel --prod"
vercel --prod

if [ $? -eq 0 ]; then
    echo "   ✅ تم نشر Admin Panel بنجاح"
else
    echo "   ❌ فشل نشر Admin Panel"
    exit 1
fi

cd ..

# ===================================
# النتيجة النهائية
# ===================================
echo ""
echo "════════════════════════════════════════════════════════════"
echo "🎉 تم النشر بنجاح!"
echo "════════════════════════════════════════════════════════════"
echo ""
echo "📋 الروابط (قد تختلف حسب إعدادات Vercel):"
echo "   🔹 Backend API: https://otrojjah.vercel.app/api"
echo "   🔹 Client: https://otrojjah.vercel.app"
echo "   🔹 Admin: https://otrojjah-admin.vercel.app"
echo ""
echo "⚠️  خطوات مهمة بعد النشر:"
echo ""
echo "1️⃣  حدّث الروابط في الكود:"
echo "   📝 admin/assets/main.min.js (السطر 7):"
echo "      API_URL: 'https://YOUR_BACKEND_URL/api'"
echo ""
echo "   📝 client/assets/main.min.js (السطر 7):"
echo "      API_URL: 'https://YOUR_BACKEND_URL/api'"
echo ""
echo "   📝 admin/assets/main.min.js (السطر 306):"
echo "      CLIENT_BASE_URL = 'https://YOUR_CLIENT_URL'"
echo ""
echo "2️⃣  بعد تحديث الروابط، أعد نشر Admin و Client:"
echo "   cd admin && vercel --prod"
echo "   cd ../client && vercel --prod"
echo ""
echo "3️⃣  اختبر الموقع:"
echo "   ✅ افتح Client وتحقق من ظهور المنتجات والصور"
echo "   ✅ افتح Admin وسجل دخول (ad9002500@gmail.com / As120340560)"
echo "   ✅ تحقق من جميع الصفحات (المنتجات، الطلبات، العملاء)"
echo "   ✅ جرب الحذف والتصدير"
echo ""
echo "════════════════════════════════════════════════════════════"
echo "📖 للمزيد من التفاصيل، راجع README.md"
echo "════════════════════════════════════════════════════════════"
echo ""

