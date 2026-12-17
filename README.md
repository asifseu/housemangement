# House Rent, Income, Expense & Receipt Management System

মোবাইল-ফার্স্ট, PWA সাপোর্টসহ সম্পূর্ণ PHP + MySQL ভিত্তিক হাউস রেন্ট ম্যানেজমেন্ট সিস্টেম।

## ফিচার

- **ইউনিট ও ভাড়াটিয়া ম্যানেজমেন্ট** — A1, B2 ইত্যাদি কোড, মাসিক ভাড়া, সার্ভিস/বিদ্যুৎ/গ্যাস চার্জ
- **ভাড়া আদায় ও মানি রশিদ** — প্রিন্ট/শেয়ারযোগ্য পেশাদার রশিদ
- **অন্যান্য আয়** — ছাদ ভাড়া, পার্কিং, জরিমানা ইত্যাদি
- **খরচ ব্যবস্থাপনা** — কেয়ারটেকার, মেরামত, বিল ইত্যাদি
- **মাসিক রিপোর্ট** — মোট আয়, খরচ, নিট ব্যালেন্স, ইউনিটভিত্তিক স্ট্যাটাস
- **মোবাইল-ফার্স্ট UI + PWA** — Add to Home Screen সাপোর্ট
- **সিকিউরিটি** — PDO, Password Hashing, CSRF, Session Management
- **অটো ইনস্টলার** — `install.php` দিয়ে সহজে সেটআপ

## ইনস্টলেশন নির্দেশনা (বাংলা)

### ধাপ ১: ফাইল আপলোড
1. পুরো `house-rent-system` ফোল্ডারটি আপনার ওয়েব সার্ভারে আপলোড করুন (cPanel File Manager বা FTP)।
2. উদাহরণ: `public_html/rent/` বা `htdocs/rent/`

### ধাপ ২: ডাটাবেজ তৈরি (ঐচ্ছিক)
- cPanel → MySQL Databases থেকে একটি ডাটাবেজ ও ইউজার তৈরি করতে পারেন।
- ইনস্টলার নিজেও ডাটাবেজ তৈরি করতে পারে (যদি ইউজারের অনুমতি থাকে)।

### ধাপ ৩: ইনস্টলার চালান
1. ব্রাউজারে যান: `https://yourdomain.com/rent/install.php`
2. **ধাপ ১**: ডাটাবেজ হোস্ট (`localhost`), নাম, ইউজারনেম, পাসওয়ার্ড দিন → Next
3. **ধাপ ২**: অ্যাডমিন ইউজারনেম, পাসওয়ার্ড, নাম ও বাড়ির নাম দিন → Install
4. সফল হলে লগইন পেজে যান।

### ধাপ ৪: নিরাপত্তা
- **`install.php` ফাইলটি ডিলিট বা রিনেম করুন** (খুবই গুরুত্বপূর্ণ)।
- `config/database.php` পারমিশন 644 রাখুন।

### ধাপ ৫: ব্যবহার শুরু
1. লগইন করুন।
2. **ইউনিট** পেজ থেকে ইউনিট যোগ/এডিট করুন।
3. **ভাড়াটিয়া** পেজ থেকে ভাড়াটিয়া যোগ করুন।
4. **ভাড়া আদায়** থেকে পেমেন্ট নিন → রশিদ অটো তৈরি হবে।
5. আয়/খরচ এন্ট্রি করুন ও রিপোর্ট দেখুন।

## PWA (মোবাইলে অ্যাপের মতো)

- **Android (Chrome)**: মেনু → "Add to Home screen" / "অ্যাপে ইনস্টল করুন"
- **iOS (Safari)**: Share → "Add to Home Screen"

## ফোল্ডার স্ট্রাকচার

```
house-rent-system/
├── install.php          ← ইনস্টলার (ইনস্টলের পর ডিলিট করুন)
├── database.sql
├── index.php
├── login.php
├── sw.js                ← Service Worker (PWA)
├── config/
│   └── database.php     ← অটো-জেনারেটেড
├── includes/
│   ├── auth.php
│   ├── functions.php
│   ├── header.php
│   └── footer.php
├── admin/
│   ├── index.php        ← ড্যাশবোর্ড
│   ├── units.php
│   ├── tenants.php
│   ├── rent.php
│   ├── receipt.php
│   ├── income.php
│   ├── expense.php
│   ├── reports.php
│   ├── settings.php
│   └── logout.php
└── assets/
    ├── css/style.css
    ├── js/app.js
    ├── manifest.json
    └── icons/
```

## সিস্টেম রিকোয়ারমেন্ট

- PHP 7.4+ (PDO MySQL এক্সটেনশন)
- MySQL 5.7+ / MariaDB 10.3+
- Apache/Nginx with mod_rewrite (ঐচ্ছিক)

## ডিফল্ট স্যাম্পল ইউনিট

ইনস্টলেশনের পর A1, A2, B1, B2, C1, C2 ইউনিট অটো তৈরি হয় (খালি স্ট্যাটাস)। প্রয়োজনমতো এডিট/ডিলিট করুন।

---
Made for easy self-hosting · Mobile-first · Secure
