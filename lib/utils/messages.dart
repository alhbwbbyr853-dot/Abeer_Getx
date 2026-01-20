import 'package:get/get.dart';


class Messages extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': {
      'app_title': 'Impact 30 Challenge',
      'start_challenge': 'Start Challenge NOW 🔥',
      'challenge_done': 'Challenge DONE ✅',
      'beginner_rank': 'Beginner of Good',
      'warrior_rank': 'Warrior of Impact',
      'hero_rank': 'Community Hero 🏆',
      'achievements': 'Achievements',
      'score': 'Your Total Score',
      'change_lang': 'Change Language',
      'daily_challenge': 'Daily Challenge: Smile at your neighbor!', // تحدي اليوم
      'welcome_msg': 'Ready to make an impact?',
    },
    'ar_SA': {
      'app_title': 'تحدي الـ 30 ثانية',
      'start_challenge': 'ابدأ التحدي الآن 🔥',
      'challenge_done': 'تم التنفيذ ✅',
      'beginner_rank': 'مبتدئ الخير',
      'warrior_rank': 'محارب الأثر',
      'hero_rank': 'بطل المجتمع 🏆',
      'achievements': 'أوسمة الإنجاز',
      'score': 'مجموع نقاطك في الخير',
      'change_lang': 'تغيير اللغة',
      'daily_challenge': 'تحدي اليوم: ابتسم في وجه جارك!', // تحدي اليوم
      'welcome_msg': 'هل أنت مستعد لتترك أثراً؟',
    }
  };
}
