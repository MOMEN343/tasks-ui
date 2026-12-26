abstract final class JoudStrings {
  // Joud
  static const String joudSplashSubtitle = 'اطلب ما تريد بالطريقة التي تُحب';

  static const List<String> onboardingTitles = [
    'طعام منزلي… بجودة احترافية',
    'كيف تعمل خدمة تأمّر أمر؟',
    'أطباق جاهزة… تحضير اليوم وغداً',
  ];

  static const List<String> onboardingSubtitles = [
    'تطبيق جود يجمع بين مهارة الطهاة المنزليين ورغبتك في طعام طازج مخصص لك. اختر شيفك، اطلب أطباق جاهزة أو أنشئ طلبًا خاصًا بكل تفاصيله.',
    'اكتب طلبك بالتفصيل… استلم عروض الشيفات فورًا… اختر العرض الأنسب، وأكمل الدفع ليبدأ الشيف بتحضير وجبتك الخاصة بكامل الاحترافية والجودة.',
    'استمتع باكتشاف أطباق جاهزة يومياً من أفضل الشيفات… وجبات محضّرة بعناية، بكميات محدودة، ومواعيد تسليم دقيقة—اطلب قبل نفاد الكمية واستمتع بتجربة فريدة.',
  ];

  static const String login = 'تسجيل الدخول!';

  // Home
  static const String homeWelcome = 'أهلاً وسهلاً بعودتك';
  static const String searchHint = 'دور طاهيك، وجبتك، أو طبق تشتهيه';
  static String pointsBadge(int points) => 'نقاط ولاء $points نجمة';

  // Quick Actions
  static const String readyDishes = 'الأطباق جاهزة';
  static const String customOrder = 'تأمر أمر';
  static const String readyDishesDescription =
      'أنت الشيف اليوم! اختر طبقك والباقي يبدع في تحضيره طهاتنا.';
  static const String customOrderDescription =
      'خل ذوقك يطلب خاص يصمم أفضل الطهاة لك.';
  static const String readyDishesAction = 'تصفح الأطباق ›';
  static const String customOrderAction = 'اطلبها بطريقتك ›';

  // Order Tracking
  static const String orderNumber = 'رقم الطلب';
  static const String chooseMeal = 'اختر وجبتك';
  static const String deliverOrder = 'توصيل الطلب';
  static const String completeOrder = 'إتمام الطلب';

  // Promotional Banner
  static const String dishesMapTitle = 'خريطة الأطباق - اكتشف نكهتك اليوم!';
  static const String discoverNow = 'استكشف الآن';

  static const String dishesMapDescription =
      'افتح الخريطة وشوف أقرب طبق يشهيك ويمتع مزاجك.';

  // Categories
  static const String kitchens = 'المطابخ';

  // Chefs
  static const String topChefs = 'نخبة الطهاة';
  static const String seeMore = 'المزيد';
  static const String viewDetails = 'عرض تفاصيل';

  // Dishes
  static const String bestDishes = 'أفضل الأطباق';
  static const String joudDiscounts = 'خصومات جود';

  static const String chefDishes = 'من أطباق الشيف';
  static String rating(double value, int count) => '$value / (+$count)';
  static String price(double value) => '$value';
  static String distance(double km) => '$km كم';
  static String discount(int percent) => '-$percent%';
    
}
