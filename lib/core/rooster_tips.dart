import 'dart:math';

class RoosterTips {
  static const _ar = [
    '📚 التعليم ليس مجرد قراءة الكتب، بل هو فهم الحياة. استمر في التعلم كل يوم!',
    '🔐 لا تشارك كلمة المرور الخاصة بك مع أي شخص، حتى مع أصدقائك المقربين.',
    '🧠 كل سؤال تجيب عليه يجعلك أكثر ذكاءً. استمر في التدريب!',
    '⚠️ احذر من تحميل التطبيقات من مصادر غير موثوقة. استخدم المتجر الرسمي فقط.',
    '🌟 المعرفة قوة. كل معلومة جديدة تتعلمها هي سلاح لمستقبلك.',
    '🔒 استخدم كلمات مرور قوية: مزيج من الأحرف والأرقام والرموز.',
    '📖 لا تنس قراءة شرح الإجابات الخاطئة، فهي فرصة للتعلم!',
    '🛡️ لا تضغط على الروابط المشبوهة في الرسائل أو الإعلانات.',
    '💪 الفشل هو خطوة نحو النجاح. لا تستسلم، حاول مرة أخرى!',
    '📱 حافظ على تحديث هاتفك وتطبيقاتك لحماية نفسك من الثغرات الأمنية.',
    '🎯 حدد أهدافك الدراسية واحتفل بكل إنجاز صغير.',
    '🚫 لا تقم بتثبيت برامج مكافحة فيروسات مزيفة. استخدم البرامج المعروفة فقط.',
    '🌙 النوم الكافي يساعد عقلك على تخزين المعلومات بشكل أفضل.',
    '👨‍👩‍👧‍👦 شارك ما تتعلمه مع عائلتك وأصدقائك، فالتعليم ينتشر بالمشاركة.',
    '⚡ لا تستخدم نفس كلمة المرور في أكثر من موقع واحد.',
    '🧩 الأسئلة متعددة الخيارات تساعدك على التفكير النقدي. استمتع بها!',
    '📂 احتفظ بنسخة احتياطية من ملفاتك المهمة باستمرار.',
    '🏆 الممارسة اليومية هي سر التفوق. خصص وقتاً كل يوم للتعلم.',
    '🔑 فعّل المصادقة الثنائية (2FA) لحماية حساباتك.',
    '🌍 المعرفة بالعلوم والتكنولوجيا تفتح لك أبواب المستقبل.',
  ];

  static const _en = [
    '📚 Education is not just reading books, it is understanding life. Keep learning every day!',
    '🔐 Never share your password with anyone, not even close friends.',
    '🧠 Every question you answer makes you smarter. Keep practicing!',
    '⚠️ Avoid downloading apps from untrusted sources. Use the official store only.',
    '🌟 Knowledge is power. Every new fact you learn is a weapon for your future.',
    '🔒 Use strong passwords: a mix of letters, numbers, and symbols.',
    '📖 Do not skip reading the explanations for wrong answers — they are learning opportunities!',
    '🛡️ Do not click suspicious links in messages or ads.',
    '💪 Failure is a step toward success. Never give up, try again!',
    '📱 Keep your phone and apps updated to protect yourself from security vulnerabilities.',
    '🎯 Set study goals and celebrate every small achievement.',
    '🚫 Do not install fake antivirus software. Use only well-known programs.',
    '🌙 Getting enough sleep helps your brain store information better.',
    '👨‍👩‍👧‍👦 Share what you learn with family and friends — education spreads through sharing.',
    '⚡ Do not reuse the same password across multiple sites.',
    '🧩 Multiple-choice questions sharpen critical thinking. Enjoy them!',
    '📂 Regularly back up your important files.',
    '🏆 Daily practice is the secret to excellence. Dedicate time every day to learn.',
    '🔑 Enable two-factor authentication (2FA) to protect your accounts.',
    '🌍 Knowledge of science and technology opens the doors to your future.',
  ];

  static List<String> get allTips => [..._ar, ..._en];

  static String getRoosterTip(String languageCode) {
    final random = Random();
    final list = languageCode.startsWith('ar') ? _ar : _en;
    return list[random.nextInt(list.length)];
  }
}
