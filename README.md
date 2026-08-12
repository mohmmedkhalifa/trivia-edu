<div align="center">

# 🧠 Edu Trivia | تطبيق إدو تريڤيا 🎮

### تطبيق مسابقات واختبارات تعليمية تفاعلية وممتعة مبني باستخدام Flutter

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)
![Localization](https://img.shields.io/badge/Language-Arabic%20%7C%20English-purple?style=for-the-badge)

</div>

---

## 📖 نبذة عن التطبيق

**تطبيق إدو تريڤيا (Edu Trivia)** هو تطبيق تفاعلي ممتع يهدف إلى تثقيف المستخدمين وتحدي معارفهم في مختلف المجالات العلمية والتاريخية والجغرافية والتقنية. يدمج التطبيق بين عناصر الألعاب (Gamification) مثل النقاط (XP)، المستويات، التتابع اليومي (Daily Streaks)، والشارات التحفيزية لمساعدة المستخدمين على التعلم المستمر بشكل مشوق.

---

## ✨ المميزات الرئيسية

- 📚 **مجالات متنوعة للأسئلة**:
  - 🔬 العلوم والطبيعة (Science & Nature)
  - 💻 الحاسوب والتقنية (Computer Science)
  - 📐 الرياضيات (Mathematics)
  - 📜 التاريخ (History)
  - 🌍 الجغرافيا (Geography)
  - 🎲 أسئلة عشوائية شاملة (Random)
- 🎯 **مستويات صعوبة متدرجة**: (سهل - متوسط - صعب) لتناسب جميع المستويات.
- 🐔 **الديك الحكيم (Rooster Tips)**: شخصية تفاعلية متحركة تقدم نصائح يومية مشجعة وحكم مفيدة.
- 🔥 **نظام التتابع اليومي (Daily Streak)**: تحفيز اللاعبين على الدخول اليومي والمحافظة على أداء مستمر.
- ⭐ **نظام النقاط والمستويات (XP & Leveling)**: كسب نقاط الخبرة ورفع المستوى وفتح شارات الإنجازات (Badges).
- 📊 **تقارير وإحصائيات يومية (Daily Report)**: متابعة نسبة الدقة، عدد الاختبارات المكتملة، والنقاط المكتسبة.
- 🌐 **دعم كامل للغتين العربية والإنجليزية (Bilingual Support)**: إمكانية التبديل بين اللغات بنقرة واحدة داخل التطبيق.
- 🔊 **مؤثرات صوتية واهتزاز تفاعلي (Sound & Haptics)**: تجربة مستخدم سلسة وممتعة مع خيارات للتحكم بالصوت والاهتزاز.
- 🔔 **تنبيهات تذكيرية يومية (Local Notifications)**: تذكير المستخدمين بالتدريب والتعلم اليومي.

---

## 📸 لقطات الشاشة (Screenshots)

<div align="center">
  <table border="0">
    <tr>
      <td align="center" width="33%">
        <img src="sc/Screenshot_20260812-121109.jpg" width="100%" alt="الرئيسية"/>
        <br/><b>الشاشة الرئيسية</b>
      </td>
      <td align="center" width="33%">
        <img src="sc/Screenshot_20260812-121119.jpg" width="100%" alt="اختيار التحدي"/>
        <br/><b>تحديد التصنيفات والصعوبة</b>
      </td>
      <td align="center" width="33%">
        <img src="sc/Screenshot_20260812-121127.jpg" width="100%" alt="شاشة الأسئلة"/>
        <br/><b>واجهة الأسئلة والتحدي</b>
      </td>
    </tr>
    <tr>
      <td align="center" width="33%">
        <img src="sc/Screenshot_20260812-121137.jpg" width="100%" alt="نتيجة الاختبار"/>
        <br/><b>ملخص النتيجة والإنجازات</b>
      </td>
      <td align="center" width="33%">
        <img src="sc/Screenshot_20260812-121140.jpg" width="100%" alt="التقرير اليومي"/>
        <br/><b>التقرير الإحصائي اليومي</b>
      </td>
      <td align="center" width="33%">
        <img src="sc/Screenshot_20260812-121219.jpg" width="100%" alt="الإعدادات والشارات"/>
        <br/><b>الإعدادات وتحديد اللغة</b>
      </td>
    </tr>
  </table>
</div>

---

## 🛠️ التقنيات المستخدمة

- **Framework**: [Flutter](https://flutter.dev/) (Dart)
- **State Management**: [Provider](https://pub.dev/packages/provider)
- **Localization**: [easy_localization](https://pub.dev/packages/easy_localization)
- **Local Storage**: [shared_preferences](https://pub.dev/packages/shared_preferences)
- **Audio & Sound Effects**: [audioplayers](https://pub.dev/packages/audioplayers)
- **Animations & Effects**: [confetti](https://pub.dev/packages/confetti)
- **Notifications**: [flutter_local_notifications](https://pub.dev/packages/flutter_local_notifications)
- **Typography**: [google_fonts](https://pub.dev/packages/google_fonts)

---

## 🚀 كيفية التشغيل والتحميل

### المتطلبات الأساسية:
- [Flutter SDK](https://docs.flutter.dev/get-started/install) مثبت بآخر إصدار.
- محاكي أو جهاز ذكي متصل.

### خطوات التشغيل:

1. **استنساخ المستودع (Clone Repository)**:
   ```bash
   git clone https://github.com/mohmmedkhalifa/trivia-edu.git
   cd trivia-edu
   ```

2. **تثبيت الحزم والمكتبات (Get Dependencies)**:
   ```bash
   flutter pub get
   ```

3. **تشغيل التطبيق (Run Project)**:
   ```bash
   flutter run
   ```

---

## 📂 هيكلية المشروع (Project Structure)

```text
lib/
├── assets/
│   └── translations/       # ملفات الترجمة (ar.json, en.json)
├── core/
│   ├── notification_service.dart
│   ├── progress_service.dart
│   ├── rooster_tips.dart
│   ├── settings_service.dart
│   ├── sound_service.dart
│   └── theme.dart
├── models/
│   ├── category.dart
│   └── question.dart
├── screens/
│   ├── daily_report_screen.dart
│   ├── home_screen.dart
│   ├── quiz_screen.dart
│   └── summary_screen.dart
└── main.dart
```

---

<div align="center">

صُنع بـ ❤️ باستخدام **محمد خليفة**

</div>
