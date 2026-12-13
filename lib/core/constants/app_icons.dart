import 'package:flutter/material.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/features/categories/data/models/category_icon.dart';

class AppIcons {
  static const List<CategoryIcon> icons = [
    // Food & Drinks
    CategoryIcon(
      name: 'Fast Food',
      nameAr: 'وجبات سريعة',
      keywordsAr: ['برجر', 'طعام', 'اكل'],
      icon: Icons.fastfood,
    ),
    CategoryIcon(
      name: 'Restaurant',
      nameAr: 'مطعم',
      keywordsAr: ['طعام', 'اكل', 'غداء', 'عشاء'],
      icon: Icons.restaurant,
    ),
    CategoryIcon(
      name: 'Restaurant Menu',
      nameAr: 'قائمة طعام',
      keywordsAr: ['منيو', 'مطعم', 'اكل'],
      icon: Icons.restaurant_menu,
    ),
    CategoryIcon(
      name: 'Dining',
      nameAr: 'طعام',
      keywordsAr: ['اكل', 'سفرة', 'مطعم'],
      icon: Icons.local_dining,
    ),
    CategoryIcon(
      name: 'Pizza',
      nameAr: 'بيتزا',
      keywordsAr: ['طعام', 'اكل', 'وجبات'],
      icon: Icons.local_pizza,
    ),
    CategoryIcon(
      name: 'Lunch',
      nameAr: 'غداء',
      keywordsAr: ['طعام', 'اكل', 'برجر'],
      icon: Icons.lunch_dining,
    ),
    CategoryIcon(
      name: 'Dinner',
      nameAr: 'عشاء',
      keywordsAr: ['طعام', 'اكل'],
      icon: Icons.dinner_dining,
    ),
    CategoryIcon(
      name: 'Breakfast',
      nameAr: 'إفطار',
      keywordsAr: ['فطار', 'فطور', 'طعام', 'اكل'],
      icon: Icons.breakfast_dining,
    ),
    CategoryIcon(
      name: 'Cafe',
      nameAr: 'كافيه',
      keywordsAr: ['مقهى', 'قهوة', 'مشروبات'],
      icon: Icons.local_cafe,
    ),
    CategoryIcon(
      name: 'Coffee',
      nameAr: 'قهوة',
      keywordsAr: ['كافيه', 'مشروبات', 'شاي'],
      icon: Icons.coffee,
    ),
    CategoryIcon(
      name: 'Food & Beverage',
      nameAr: 'طعام ومشروبات',
      keywordsAr: ['اكل', 'شرب', 'عصير'],
      icon: Icons.emoji_food_beverage,
    ),
    CategoryIcon(
      name: 'Bar',
      nameAr: 'مشروبات',
      keywordsAr: ['عصير', 'كوكتيل', 'شرب'],
      icon: Icons.local_bar,
    ),
    CategoryIcon(
      name: 'Ice Cream',
      nameAr: 'آيس كريم',
      keywordsAr: ['حلوى', 'حلويات', 'جيلاتي'],
      icon: Icons.icecream,
    ),
    CategoryIcon(
      name: 'Cake',
      nameAr: 'كيك',
      keywordsAr: ['تورتة', 'حلويات', 'عيد ميلاد'],
      icon: Icons.cake,
    ),
    CategoryIcon(
      name: 'Bakery',
      nameAr: 'مخبوزات',
      keywordsAr: ['خبز', 'عيش', 'فرن', 'معجنات'],
      icon: Icons.bakery_dining,
    ),
    CategoryIcon(
      name: 'Ramen',
      nameAr: 'نودلز',
      keywordsAr: ['مكرونة', 'شوربة', 'طعام'],
      icon: Icons.ramen_dining,
    ),

    // Shopping
    CategoryIcon(
      name: 'Shopping Cart',
      nameAr: 'عربة تسوق',
      keywordsAr: ['سوبر ماركت', 'شراء', 'بقالة'],
      icon: Icons.shopping_cart,
    ),
    CategoryIcon(
      name: 'Shopping Bag',
      nameAr: 'حقيبة تسوق',
      keywordsAr: ['شنطة', 'شراء', 'تسوق'],
      icon: Icons.shopping_bag,
    ),
    CategoryIcon(
      name: 'Shopping Basket',
      nameAr: 'سلة تسوق',
      keywordsAr: ['شراء', 'بقالة', 'خضار'],
      icon: Icons.shopping_basket,
    ),
    CategoryIcon(
      name: 'Store',
      nameAr: 'متجر',
      keywordsAr: ['محل', 'سوق', 'تسوق'],
      icon: Icons.store,
    ),
    CategoryIcon(
      name: 'Storefront',
      nameAr: 'واجهة متجر',
      keywordsAr: ['محل', 'دكان', 'تسوق'],
      icon: Icons.storefront,
    ),
    CategoryIcon(
      name: 'Mall',
      nameAr: 'مول',
      keywordsAr: ['مركز تجاري', 'تسوق'],
      icon: Icons.local_mall,
    ),
    CategoryIcon(
      name: 'Sell',
      nameAr: 'بيع',
      keywordsAr: ['سعر', 'تخفيض', 'تاج'],
      icon: Icons.sell,
    ),
    CategoryIcon(
      name: 'Discount',
      nameAr: 'خصم',
      keywordsAr: ['تخفيضات', 'عرض', 'عروض'],
      icon: Icons.discount,
    ),
    CategoryIcon(
      name: 'Loyalty',
      nameAr: 'نقاط ولاء',
      keywordsAr: ['مكافآت', 'عضوية'],
      icon: Icons.loyalty,
    ),
    CategoryIcon(
      name: 'Gift Card',
      nameAr: 'بطاقة هدية',
      keywordsAr: ['قسيمة', 'كوبون', 'هدية'],
      icon: Icons.card_giftcard,
    ),
    CategoryIcon(
      name: 'Gift',
      nameAr: 'هدية',
      keywordsAr: ['هدايا', 'مفاجأة'],
      icon: Icons.redeem,
    ),
    CategoryIcon(
      name: 'Offer',
      nameAr: 'عرض',
      keywordsAr: ['تخفيض', 'خصم', 'صفقة'],
      icon: Icons.local_offer,
    ),

    // Transportation
    CategoryIcon(
      name: 'Car',
      nameAr: 'سيارة',
      keywordsAr: ['عربية', 'مواصلات', 'مشوار'],
      icon: Icons.directions_car,
    ),
    CategoryIcon(
      name: 'Bus',
      nameAr: 'حافلة',
      keywordsAr: ['أتوبيس', 'باص', 'مواصلات'],
      icon: Icons.directions_bus,
    ),
    CategoryIcon(
      name: 'Bike',
      nameAr: 'دراجة',
      keywordsAr: ['عجلة', 'بسكليتة'],
      icon: Icons.directions_bike,
    ),
    CategoryIcon(
      name: 'Walking',
      nameAr: 'مشي',
      keywordsAr: ['سير', 'رياضة'],
      icon: Icons.directions_walk,
    ),
    CategoryIcon(
      name: 'Train',
      nameAr: 'قطار',
      keywordsAr: ['سفر', 'مواصلات', 'محطة'],
      icon: Icons.directions_train,
    ),
    CategoryIcon(
      name: 'Subway',
      nameAr: 'مترو',
      keywordsAr: ['نفق', 'مواصلات'],
      icon: Icons.directions_subway,
    ),
    CategoryIcon(
      name: 'Transit',
      nameAr: 'نقل عام',
      keywordsAr: ['مواصلات', 'نقل'],
      icon: Icons.directions_transit,
    ),
    CategoryIcon(
      name: 'Flight',
      nameAr: 'طيران',
      keywordsAr: ['طائرة', 'طيارة', 'سفر', 'تذكرة'],
      icon: Icons.flight,
    ),
    CategoryIcon(
      name: 'Flight Takeoff',
      nameAr: 'إقلاع',
      keywordsAr: ['طيران', 'طائرة', 'سفر'],
      icon: Icons.flight_takeoff,
    ),
    CategoryIcon(
      name: 'Flight Landing',
      nameAr: 'هبوط',
      keywordsAr: ['طيران', 'طائرة', 'سفر'],
      icon: Icons.flight_land,
    ),
    CategoryIcon(
      name: 'Taxi',
      nameAr: 'تاكسي',
      keywordsAr: ['أجرة', 'اوبر', 'كريم', 'مواصلات'],
      icon: Icons.local_taxi,
    ),
    CategoryIcon(
      name: 'Gas Station',
      nameAr: 'محطة وقود',
      keywordsAr: ['بنزين', 'سولار', 'تفويل'],
      icon: Icons.local_gas_station,
    ),
    CategoryIcon(
      name: 'Electric Car',
      nameAr: 'سيارة كهربائية',
      keywordsAr: ['عربية كهرباء', 'شحن'],
      icon: Icons.electric_car,
    ),
    CategoryIcon(
      name: 'Scooter',
      nameAr: 'سكوتر',
      keywordsAr: ['موتوسيكل', 'دراجة'],
      icon: Icons.two_wheeler,
    ),
    CategoryIcon(
      name: 'Motorcycle',
      nameAr: 'دراجة نارية',
      keywordsAr: ['موتوسيكل', 'موتور'],
      icon: Icons.motorcycle,
    ),
    CategoryIcon(
      name: 'Bike',
      nameAr: 'دراجة هوائية',
      keywordsAr: ['عجلة', 'رياضة'],
      icon: Icons.pedal_bike,
    ),
    CategoryIcon(
      name: 'Shipping',
      nameAr: 'شحن',
      keywordsAr: ['توصيل', 'ديليفري', 'نقل', 'شاحنة'],
      icon: Icons.local_shipping,
    ),
    CategoryIcon(
      name: 'Traffic',
      nameAr: 'مرور',
      keywordsAr: ['إشارة', 'طريق', 'مخالفات'],
      icon: Icons.traffic,
    ),

    // Home
    CategoryIcon(
      name: 'Home',
      nameAr: 'منزل',
      keywordsAr: ['بيت', 'سكن', 'إيجار'],
      icon: Icons.home,
    ),
    CategoryIcon(
      name: 'Home Work',
      nameAr: 'عمل منزلي',
      keywordsAr: ['مكتب منزلي', 'شغل', 'عقارات'],
      icon: Icons.home_work,
    ),
    CategoryIcon(
      name: 'Apartment',
      nameAr: 'شقة',
      keywordsAr: ['عمارة', 'سكن', 'إيجار'],
      icon: Icons.apartment,
    ),
    CategoryIcon(
      name: 'Business',
      nameAr: 'شركة',
      keywordsAr: ['مبنى', 'عمل', 'مكتب'],
      icon: Icons.business,
    ),
    CategoryIcon(
      name: 'Cottage',
      nameAr: 'كوخ',
      keywordsAr: ['فيلا', 'بيت', 'استراحة'],
      icon: Icons.cottage,
    ),
    CategoryIcon(
      name: 'House',
      nameAr: 'بيت',
      keywordsAr: ['منزل', 'سكن', 'إيجار'],
      icon: Icons.house,
    ),
    CategoryIcon(
      name: 'Bed',
      nameAr: 'سرير',
      keywordsAr: ['نوم', 'غرفة', 'فندق', 'أثاث'],
      icon: Icons.bed,
    ),
    CategoryIcon(
      name: 'Chair',
      nameAr: 'كرسي',
      keywordsAr: ['أثاث', 'عفش', 'جلوس'],
      icon: Icons.chair,
    ),
    CategoryIcon(
      name: 'Table',
      nameAr: 'طاولة',
      keywordsAr: ['ترابيزة', 'أثاث', 'سفرة'],
      icon: Icons.table_restaurant,
    ),
    CategoryIcon(
      name: 'Kitchen',
      nameAr: 'مطبخ',
      keywordsAr: ['ثلاجة', 'أجهزة', 'بيت'],
      icon: Icons.kitchen,
    ),
    CategoryIcon(
      name: 'Bathroom',
      nameAr: 'حمام',
      keywordsAr: ['بانيو', 'نظافة', 'بيت'],
      icon: Icons.bathtub,
    ),
    CategoryIcon(
      name: 'Sofa',
      nameAr: 'أريكة',
      keywordsAr: ['كنبة', 'انتريه', 'أثاث'],
      icon: Icons.weekend,
    ),
    CategoryIcon(
      name: 'Light',
      nameAr: 'إضاءة',
      keywordsAr: ['لمبة', 'نور', 'كهرباء'],
      icon: Icons.light,
    ),
    CategoryIcon(
      name: 'Electricity',
      nameAr: 'كهرباء',
      keywordsAr: ['فيشة', 'شاحن', 'فاتورة', 'طاقة'],
      icon: Icons.electrical_services,
    ),

    // Bills & Utilities
    CategoryIcon(
      name: 'Receipt',
      nameAr: 'إيصال',
      keywordsAr: ['فاتورة', 'فواتير', 'وصل'],
      icon: Icons.receipt,
    ),
    CategoryIcon(
      name: 'Receipt Long',
      nameAr: 'فاتورة مفصلة',
      keywordsAr: ['فواتير', 'إيصال', 'حساب'],
      icon: Icons.receipt_long,
    ),
    CategoryIcon(
      name: 'Payments',
      nameAr: 'مدفوعات',
      keywordsAr: ['فلوس', 'دفع', 'نقود', 'كاش'],
      icon: Icons.payments,
    ),
    CategoryIcon(
      name: 'Payment',
      nameAr: 'دفع',
      keywordsAr: ['بطاقة', 'فيزا', 'سداد'],
      icon: Icons.payment,
    ),
    CategoryIcon(
      name: 'Credit Card',
      nameAr: 'بطاقة ائتمان',
      keywordsAr: ['فيزا', 'كارت', 'بنك'],
      icon: Icons.credit_card,
    ),
    CategoryIcon(
      name: 'Bank',
      nameAr: 'بنك',
      keywordsAr: ['مصرف', 'حساب بنكي', 'تحويل'],
      icon: Icons.account_balance,
    ),
    CategoryIcon(
      name: 'Wallet',
      nameAr: 'محفظة',
      keywordsAr: ['جيب', 'فلوس', 'نقود'],
      icon: Icons.account_balance_wallet,
    ),
    CategoryIcon(
      name: 'Money',
      nameAr: 'نقود',
      keywordsAr: ['فلوس', 'مال', 'كاش', 'مرتب'],
      icon: Icons.money,
    ),
    CategoryIcon(
      name: 'Currency Exchange',
      nameAr: 'صرف عملات',
      keywordsAr: ['عملة', 'دولار', 'صرافة', 'تحويل'],
      icon: Icons.currency_exchange,
    ),
    CategoryIcon(
      name: 'Dollar',
      nameAr: 'دولار',
      keywordsAr: ['مال', 'فلوس', 'عملة', 'دخل'],
      icon: Icons.attach_money,
    ),
    CategoryIcon(
      name: 'Money Off',
      nameAr: 'بدون رسوم',
      keywordsAr: ['إعفاء', 'مجاني', 'خصم'],
      icon: Icons.money_off,
    ),
    CategoryIcon(
      name: 'Request Quote',
      nameAr: 'عرض سعر',
      keywordsAr: ['تقدير', 'تكلفة', 'فاتورة'],
      icon: Icons.request_quote,
    ),
    CategoryIcon(
      name: 'Price Check',
      nameAr: 'فحص السعر',
      keywordsAr: ['تسعير', 'سعر', 'شراء'],
      icon: Icons.price_check,
    ),
    CategoryIcon(
      name: 'Water',
      nameAr: 'مياه',
      keywordsAr: ['مية', 'ماء', 'فاتورة'],
      icon: Icons.water_drop,
    ),
    CategoryIcon(
      name: 'Gas',
      nameAr: 'غاز',
      keywordsAr: ['نار', 'تدفئة', 'فاتورة'],
      icon: Icons.local_fire_department,
    ),
    CategoryIcon(
      name: 'WiFi',
      nameAr: 'واي فاي',
      keywordsAr: ['إنترنت', 'نت', 'راوتر'],
      icon: Icons.wifi,
    ),
    CategoryIcon(
      name: 'Phone',
      nameAr: 'هاتف',
      keywordsAr: ['تليفون', 'اتصال', 'مكالمات', 'رصيد'],
      icon: Icons.phone,
    ),
    CategoryIcon(
      name: 'Mobile Phone',
      nameAr: 'جوال',
      keywordsAr: ['موبايل', 'هاتف', 'باقة', 'شحن'],
      icon: Icons.phone_android,
    ),
    CategoryIcon(
      name: 'TV',
      nameAr: 'تلفاز',
      keywordsAr: ['تلفزيون', 'شاشة', 'اشتراك'],
      icon: Icons.tv,
    ),

    // Finance
    CategoryIcon(
      name: 'Savings',
      nameAr: 'مدخرات',
      keywordsAr: ['ادخار', 'توفير', 'حصالة'],
      icon: Icons.savings,
    ),
    CategoryIcon(
      name: 'Trending Up',
      nameAr: 'نمو',
      keywordsAr: ['ارتفاع', 'أرباح', 'مكسب', 'صعود'],
      icon: Icons.trending_up,
    ),
    CategoryIcon(
      name: 'Trending Down',
      nameAr: 'انخفاض',
      keywordsAr: ['خسارة', 'هبوط', 'تراجع'],
      icon: Icons.trending_down,
    ),
    CategoryIcon(
      name: 'Chart',
      nameAr: 'رسم بياني',
      keywordsAr: ['إحصائيات', 'تقرير', 'أسهم'],
      icon: Icons.show_chart,
    ),
    CategoryIcon(
      name: 'Bar Chart',
      nameAr: 'مخطط أعمدة',
      keywordsAr: ['إحصائيات', 'بيانات', 'تحليل'],
      icon: Icons.bar_chart,
    ),
    CategoryIcon(
      name: 'Pie Chart',
      nameAr: 'مخطط دائري',
      keywordsAr: ['نسب', 'توزيع', 'تحليل'],
      icon: Icons.pie_chart,
    ),
    CategoryIcon(
      name: 'Analytics',
      nameAr: 'تحليلات',
      keywordsAr: ['إحصائيات', 'تقارير', 'أرقام'],
      icon: Icons.analytics,
    ),
    CategoryIcon(
      name: 'Bitcoin',
      nameAr: 'بيتكوين',
      keywordsAr: ['كريبتو', 'عملات رقمية'],
      icon: Icons.currency_bitcoin,
    ),
    CategoryIcon(
      name: 'Investment',
      nameAr: 'استثمار',
      keywordsAr: ['أرباح', 'عائد', 'بورصة', 'مال'],
      icon: Icons.monetization_on,
    ),
    CategoryIcon(
      name: 'Price Change',
      nameAr: 'تغير السعر',
      keywordsAr: ['أسعار', 'فرق'],
      icon: Icons.price_change,
    ),
    CategoryIcon(
      name: 'Percentage',
      nameAr: 'نسبة مئوية',
      keywordsAr: ['ضريبة', 'فائدة', 'خصم'],
      icon: Icons.percent,
    ),
    CategoryIcon(
      name: 'Calculator',
      nameAr: 'آلة حاسبة',
      keywordsAr: ['حساب', 'محاسبة', 'ميزانية'],
      icon: Icons.calculate,
    ),

    // Work & Income
    CategoryIcon(
      name: 'Work',
      nameAr: 'عمل',
      keywordsAr: ['شغل', 'وظيفة', 'راتب', 'مرتب', 'حقيبة'],
      icon: Icons.work,
    ),
    CategoryIcon(
      name: 'Business Center',
      nameAr: 'مركز أعمال',
      keywordsAr: ['شركة', 'تجارة', 'شغل'],
      icon: Icons.business_center,
    ),
    CategoryIcon(
      name: 'Laptop',
      nameAr: 'لابتوب',
      keywordsAr: ['حاسوب', 'كمبيوتر', 'شغل'],
      icon: Icons.laptop,
    ),
    CategoryIcon(
      name: 'Computer',
      nameAr: 'كمبيوتر',
      keywordsAr: ['حاسوب', 'شاشة', 'مكتب'],
      icon: Icons.computer,
    ),
    CategoryIcon(
      name: 'Desktop',
      nameAr: 'سطح المكتب',
      keywordsAr: ['كمبيوتر', 'شاشة', 'حاسوب'],
      icon: Icons.desktop_windows,
    ),
    CategoryIcon(
      name: 'Employee',
      nameAr: 'موظف',
      keywordsAr: ['بطاقة عمل', 'راتب', 'وظيفة'],
      icon: Icons.badge,
    ),
    CategoryIcon(
      name: 'Engineering',
      nameAr: 'هندسة',
      keywordsAr: ['مهندس', 'صيانة', 'شغل'],
      icon: Icons.engineering,
    ),
    CategoryIcon(
      name: 'Tools',
      nameAr: 'أدوات',
      keywordsAr: ['تصليح', 'صيانة', 'عدة'],
      icon: Icons.handyman,
    ),
    CategoryIcon(
      name: 'Design',
      nameAr: 'تصميم',
      keywordsAr: ['جرافيك', 'فري لانس', 'إبداع'],
      icon: Icons.design_services,
    ),
    CategoryIcon(
      name: 'Code',
      nameAr: 'برمجة',
      keywordsAr: ['كود', 'تطوير', 'سوفت وير'],
      icon: Icons.code,
    ),
    CategoryIcon(
      name: 'Construction',
      nameAr: 'بناء',
      keywordsAr: ['تشطيب', 'صيانة', 'مقاولات'],
      icon: Icons.construction,
    ),
    CategoryIcon(
      name: 'Factory',
      nameAr: 'مصنع',
      keywordsAr: ['إنتاج', 'صناعة', 'شركة'],
      icon: Icons.factory,
    ),

    // Health
    CategoryIcon(
      name: 'Hospital',
      nameAr: 'مستشفى',
      keywordsAr: ['طوارئ', 'عيادة', 'صحة', 'طبيب'],
      icon: Icons.local_hospital,
    ),
    CategoryIcon(
      name: 'Medical',
      nameAr: 'طبي',
      keywordsAr: ['علاج', 'دكتور', 'صحة', 'كشف'],
      icon: Icons.medical_services,
    ),
    CategoryIcon(
      name: 'Health',
      nameAr: 'صحة',
      keywordsAr: ['تأمين صحي', 'رعاية', 'أمان'],
      icon: Icons.health_and_safety,
    ),
    CategoryIcon(
      name: 'Medicine',
      nameAr: 'دواء',
      keywordsAr: ['أدوية', 'علاج', 'برشام', 'صيدلية'],
      icon: Icons.medication,
    ),
    CategoryIcon(
      name: 'Medical Info',
      nameAr: 'سجل طبي',
      keywordsAr: ['تحاليل', 'أشعة', 'تقرير طبي'],
      icon: Icons.medical_information,
    ),
    CategoryIcon(
      name: 'Healing',
      nameAr: 'علاج',
      keywordsAr: ['إسعافات', 'ضمادة', 'صحة'],
      icon: Icons.healing,
    ),
    CategoryIcon(
      name: 'Favorite',
      nameAr: 'مفضلة',
      keywordsAr: ['قلب', 'حب', 'اهتمام'],
      icon: Icons.favorite,
    ),
    CategoryIcon(
      name: 'Heart',
      nameAr: 'قلب',
      keywordsAr: ['حب', 'صحة', 'رعاية'],
      icon: Icons.favorite_border,
    ),
    CategoryIcon(
      name: 'Heart Monitor',
      nameAr: 'نبض القلب',
      keywordsAr: ['صحة', 'كشف', 'فحص'],
      icon: Icons.monitor_heart,
    ),
    CategoryIcon(
      name: 'Blood',
      nameAr: 'تحليل دم',
      keywordsAr: ['معمل', 'تبرع', 'صحة'],
      icon: Icons.bloodtype,
    ),
    CategoryIcon(
      name: 'Pharmacy',
      nameAr: 'صيدلية',
      keywordsAr: ['دواء', 'أدوية', 'علاج'],
      icon: Icons.local_pharmacy,
    ),
    CategoryIcon(
      name: 'Accessibility',
      nameAr: 'رعاية',
      keywordsAr: ['مساعدة', 'إنسان', 'صحة'],
      icon: Icons.accessibility,
    ),

    // Fitness & Sports
    CategoryIcon(
      name: 'Fitness',
      nameAr: 'لياقة',
      keywordsAr: ['جيم', 'نادي', 'رياضة', 'تمرين'],
      icon: Icons.fitness_center,
    ),
    CategoryIcon(
      name: 'Sports',
      nameAr: 'رياضة',
      keywordsAr: ['مباراة', 'تمرين', 'نادي'],
      icon: Icons.sports,
    ),
    CategoryIcon(
      name: 'Football',
      nameAr: 'كرة قدم',
      keywordsAr: ['كورة', 'ملعب', 'رياضة'],
      icon: Icons.sports_soccer,
    ),
    CategoryIcon(
      name: 'Basketball',
      nameAr: 'كرة سلة',
      keywordsAr: ['رياضة', 'نادي'],
      icon: Icons.sports_basketball,
    ),
    CategoryIcon(
      name: 'Tennis',
      nameAr: 'تنس',
      keywordsAr: ['بادل', 'رياضة', 'مضرب'],
      icon: Icons.sports_tennis,
    ),
    CategoryIcon(
      name: 'Golf',
      nameAr: 'جولف',
      keywordsAr: ['رياضة', 'نادي'],
      icon: Icons.sports_golf,
    ),
    CategoryIcon(
      name: 'Gaming',
      nameAr: 'ألعاب',
      keywordsAr: ['بلايستيشن', 'جيمينج', 'ذراع'],
      icon: Icons.sports_esports,
    ),
    CategoryIcon(
      name: 'Swimming',
      nameAr: 'سباحة',
      keywordsAr: ['مسبح', 'حمام سباحة', 'رياضة'],
      icon: Icons.pool,
    ),
    CategoryIcon(
      name: 'Running',
      nameAr: 'جري',
      keywordsAr: ['ركض', 'رياضة', 'لياقة'],
      icon: Icons.directions_run,
    ),
    CategoryIcon(
      name: 'Self Improvement',
      nameAr: 'استرخاء',
      keywordsAr: ['يوجا', 'تأمل', 'تطوير ذات'],
      icon: Icons.self_improvement,
    ),
    CategoryIcon(
      name: 'Hiking',
      nameAr: 'تنزه',
      keywordsAr: ['تسلق', 'رحلة', 'جبل'],
      icon: Icons.hiking,
    ),
    CategoryIcon(
      name: 'Park',
      nameAr: 'حديقة',
      keywordsAr: ['منتزه', 'خضرة', 'فسحة'],
      icon: Icons.park,
    ),

    // Education
    CategoryIcon(
      name: 'School',
      nameAr: 'تعليم',
      keywordsAr: ['مدرسة', 'جامعة', 'دراسة', 'مصاريف'],
      icon: Icons.school,
    ),
    CategoryIcon(
      name: 'Menu Book',
      nameAr: 'مذاكرة',
      keywordsAr: ['كتاب', 'دراسة', 'قراءة'],
      icon: Icons.menu_book,
    ),
    CategoryIcon(
      name: 'Book',
      nameAr: 'كتاب',
      keywordsAr: ['كتب', 'قراءة', 'مكتبة'],
      icon: Icons.book,
    ),
    CategoryIcon(
      name: 'Library',
      nameAr: 'مكتبة',
      keywordsAr: ['كتب', 'دراسة', 'تعليم'],
      icon: Icons.library_books,
    ),
    CategoryIcon(
      name: 'Stories',
      nameAr: 'قصص',
      keywordsAr: ['كتاب', 'رواية', 'قراءة'],
      icon: Icons.auto_stories,
    ),
    CategoryIcon(
      name: 'Writing',
      nameAr: 'كتابة',
      keywordsAr: ['قلم', 'ملاحظات', 'أدوات مكتبية'],
      icon: Icons.edit,
    ),
    CategoryIcon(
      name: 'Science',
      nameAr: 'علوم',
      keywordsAr: ['كيمياء', 'تجارب', 'مختبر', 'دراسة'],
      icon: Icons.science,
    ),

    // Entertainment
    CategoryIcon(
      name: 'Movie',
      nameAr: 'أفلام',
      keywordsAr: ['فيلم', 'سينما', 'ترفيه'],
      icon: Icons.movie,
    ),
    CategoryIcon(
      name: 'Cinema',
      nameAr: 'سينما',
      keywordsAr: ['فيلم', 'تصوير', 'ترفيه'],
      icon: Icons.movie_creation,
    ),
    CategoryIcon(
      name: 'Music',
      nameAr: 'موسيقى',
      keywordsAr: ['أغاني', 'حفلة', 'صوت'],
      icon: Icons.music_note,
    ),
    CategoryIcon(
      name: 'Music Video',
      nameAr: 'فيديو موسيقي',
      keywordsAr: ['ميديا', 'أغاني', 'ترفيه'],
      icon: Icons.music_video,
    ),
    CategoryIcon(
      name: 'Headphones',
      nameAr: 'سماعات',
      keywordsAr: ['صوت', 'بودكاست', 'موسيقى'],
      icon: Icons.headphones,
    ),
    CategoryIcon(
      name: 'Album',
      nameAr: 'ألبوم',
      keywordsAr: ['موسيقى', 'أسطوانة'],
      icon: Icons.album,
    ),
    CategoryIcon(
      name: 'Microphone',
      nameAr: 'ميكروفون',
      keywordsAr: ['تسجيل', 'بودكاست', 'صوت'],
      icon: Icons.mic,
    ),
    CategoryIcon(
      name: 'Theater',
      nameAr: 'مسرح',
      keywordsAr: ['عرض', 'كوميديا', 'ترفيه'],
      icon: Icons.theater_comedy,
    ),
    CategoryIcon(
      name: 'Live TV',
      nameAr: 'بث مباشر',
      keywordsAr: ['تلفزيون', 'قنوات', 'مشاهدة'],
      icon: Icons.live_tv,
    ),
    CategoryIcon(
      name: 'Video Game',
      nameAr: 'ألعاب فيديو',
      keywordsAr: ['جيمز', 'ترفيه', 'تسلية'],
      icon: Icons.videogame_asset,
    ),
    CategoryIcon(
      name: 'Camera',
      nameAr: 'كاميرا',
      keywordsAr: ['تصوير', 'صور'],
      icon: Icons.camera_alt,
    ),
    CategoryIcon(
      name: 'Photos',
      nameAr: 'صور',
      keywordsAr: ['معرض', 'ألبوم صور', 'تصوير'],
      icon: Icons.photo_library,
    ),

    // Travel
    CategoryIcon(
      name: 'Hotel',
      nameAr: 'فندق',
      keywordsAr: ['إقامة', 'حجز', 'سفر', 'إجازة'],
      icon: Icons.hotel,
    ),
    CategoryIcon(
      name: 'Luggage',
      nameAr: 'حقيبة سفر',
      keywordsAr: ['شنطة سفر', 'رحلة', 'سفر'],
      icon: Icons.luggage,
    ),
    CategoryIcon(
      name: 'Beach',
      nameAr: 'شاطئ',
      keywordsAr: ['مصيف', 'بحر', 'إجازة', 'عطلة'],
      icon: Icons.beach_access,
    ),
    CategoryIcon(
      name: 'Map',
      nameAr: 'خريطة',
      keywordsAr: ['طريق', 'موقع', 'سفر'],
      icon: Icons.map,
    ),
    CategoryIcon(
      name: 'Explore',
      nameAr: 'استكشاف',
      keywordsAr: ['بوصلة', 'مغامرة', 'رحلات'],
      icon: Icons.explore,
    ),
    CategoryIcon(
      name: 'Location',
      nameAr: 'موقع',
      keywordsAr: ['عنوان', 'مكان', 'خريطة'],
      icon: Icons.location_on,
    ),
    CategoryIcon(
      name: 'Directions',
      nameAr: 'اتجاهات',
      keywordsAr: ['طريق', 'مشوار', 'خريطة'],
      icon: Icons.directions,
    ),
    CategoryIcon(
      name: 'World',
      nameAr: 'عالم',
      keywordsAr: ['إنترنت', 'سفر دولي', 'كرة أرضية'],
      icon: Icons.public,
    ),
    CategoryIcon(
      name: 'Travel',
      nameAr: 'سفر',
      keywordsAr: ['سياحة', 'رحلة', 'طيران'],
      icon: Icons.travel_explore,
    ),

    // Clothing & Beauty
    CategoryIcon(
      name: 'Clothing',
      nameAr: 'ملابس',
      keywordsAr: ['هدوم', 'أزياء', 'تيشيرت', 'لبس'],
      icon: Icons.checkroom,
    ),
    CategoryIcon(
      name: 'Watch',
      nameAr: 'ساعة',
      keywordsAr: ['إكسسوارات', 'ساعة يد'],
      icon: Icons.watch,
    ),
    CategoryIcon(
      name: 'Diamond',
      nameAr: 'مجوهرات',
      keywordsAr: ['ألماس', 'ذهب', 'خاتم', 'إكسسوارات'],
      icon: Icons.diamond,
    ),
    CategoryIcon(
      name: 'Beauty',
      nameAr: 'تجميل',
      keywordsAr: ['عناية بالبشرة', 'مكياج', 'وجه'],
      icon: Icons.face,
    ),
    CategoryIcon(
      name: 'Haircut',
      nameAr: 'حلاقة',
      keywordsAr: ['صالون', 'كوافير', 'شعر', 'قص'],
      icon: Icons.content_cut,
    ),
    CategoryIcon(
      name: 'Spa',
      nameAr: 'سبا',
      keywordsAr: ['استجمام', 'عناية', 'مساج'],
      icon: Icons.spa,
    ),
    CategoryIcon(
      name: 'Brush',
      nameAr: 'فرشاة',
      keywordsAr: ['رسم', 'فن', 'مكياج', 'طلاء'],
      icon: Icons.brush,
    ),
    CategoryIcon(
      name: 'Style',
      nameAr: 'أناقة',
      keywordsAr: ['موضة', 'تسوق', 'ماركة'],
      icon: Icons.style,
    ),

    // Family & Kids
    CategoryIcon(
      name: 'Child Care',
      nameAr: 'رعاية أطفال',
      keywordsAr: ['حضانة', 'طفل', 'بيبي'],
      icon: Icons.child_care,
    ),
    CategoryIcon(
      name: 'Family',
      nameAr: 'عائلة',
      keywordsAr: ['أسرة', 'بيت', 'أهل'],
      icon: Icons.family_restroom,
    ),
    CategoryIcon(
      name: 'Toys',
      nameAr: 'ألعاب أطفال',
      keywordsAr: ['لعب', 'هدية طفل'],
      icon: Icons.toys,
    ),
    CategoryIcon(
      name: 'Baby',
      nameAr: 'رضيع',
      keywordsAr: ['بيبي', 'مولود', 'حفاضات'],
      icon: Icons.baby_changing_station,
    ),
    CategoryIcon(
      name: 'Pregnancy',
      nameAr: 'أمومة',
      keywordsAr: ['حمل', 'ولادة', 'أم'],
      icon: Icons.pregnant_woman,
    ),

    // Pets
    CategoryIcon(
      name: 'Pets',
      nameAr: 'حيوانات أليفة',
      keywordsAr: ['قطة', 'كلب', 'بيطري', 'طعام حيوانات'],
      icon: Icons.pets,
    ),
    CategoryIcon(
      name: 'Nature',
      nameAr: 'طبيعة',
      keywordsAr: ['أرنب', 'حيوان', 'رفق'],
      icon: Icons.cruelty_free,
    ),
    CategoryIcon(
      name: 'Animals',
      nameAr: 'نباتات وطبيعة',
      keywordsAr: ['زراعة', 'نحل', 'ورد'],
      icon: Icons.emoji_nature,
    ),

    // Technology
    CategoryIcon(
      name: 'Devices',
      nameAr: 'أجهزة',
      keywordsAr: ['إلكترونيات', 'موبايل', 'تابلت'],
      icon: Icons.devices,
    ),
    CategoryIcon(
      name: 'Tablet',
      nameAr: 'تابلت',
      keywordsAr: ['آيباد', 'جهاز لوحي'],
      icon: Icons.tablet,
    ),
    CategoryIcon(
      name: 'Keyboard',
      nameAr: 'لوحة مفاتيح',
      keywordsAr: ['كيبورد', 'كمبيوتر'],
      icon: Icons.keyboard,
    ),
    CategoryIcon(
      name: 'Mouse',
      nameAr: 'فأرة',
      keywordsAr: ['ماوس', 'كمبيوتر'],
      icon: Icons.mouse,
    ),
    CategoryIcon(
      name: 'Smartphone',
      nameAr: 'هاتف ذكي',
      keywordsAr: ['موبايل', 'تليفون', 'جوال'],
      icon: Icons.smartphone,
    ),
    CategoryIcon(
      name: 'Bluetooth',
      nameAr: 'بلوتوث',
      keywordsAr: ['اتصال', 'لاسلكي'],
      icon: Icons.bluetooth,
    ),
    CategoryIcon(
      name: 'Cloud',
      nameAr: 'سحابة',
      keywordsAr: ['تخزين سحابي', 'آيكلاود', 'جوجل درايف'],
      icon: Icons.cloud,
    ),
    CategoryIcon(
      name: 'Storage',
      nameAr: 'تخزين',
      keywordsAr: ['سيرفر', 'هارد', 'بيانات'],
      icon: Icons.storage,
    ),
    CategoryIcon(
      name: 'Router',
      nameAr: 'راوتر',
      keywordsAr: ['إنترنت', 'نت', 'واي فاي'],
      icon: Icons.router,
    ),

    // Subscriptions
    CategoryIcon(
      name: 'Subscriptions',
      nameAr: 'اشتراكات',
      keywordsAr: ['نتفلكس', 'باقة', 'شهري'],
      icon: Icons.subscriptions,
    ),
    CategoryIcon(
      name: 'Auto Renew',
      nameAr: 'تجديد تلقائي',
      keywordsAr: ['اشتراك', 'دوري', 'متكرر'],
      icon: Icons.autorenew,
    ),
    CategoryIcon(
      name: 'Repeat',
      nameAr: 'تكرار',
      keywordsAr: ['متكرر', 'دوري'],
      icon: Icons.repeat,
    ),
    CategoryIcon(
      name: 'Calendar',
      nameAr: 'تقويم',
      keywordsAr: ['شهر', 'تاريخ', 'موعد'],
      icon: Icons.calendar_month,
    ),
    CategoryIcon(
      name: 'Event',
      nameAr: 'مناسبة',
      keywordsAr: ['حدث', 'موعد', 'حفل'],
      icon: Icons.event,
    ),
    CategoryIcon(
      name: 'Notifications',
      nameAr: 'إشعارات',
      keywordsAr: ['تنبيه', 'جرس', 'تذكير'],
      icon: Icons.notifications,
    ),

    // Gifts & Charity
    CategoryIcon(
      name: 'Gift',
      nameAr: 'هدية',
      keywordsAr: ['هدايا', 'مناسبة'],
      icon: Icons.card_giftcard,
    ),
    CategoryIcon(
      name: 'Present',
      nameAr: 'مكافأة',
      keywordsAr: ['هدية', 'جائزة'],
      icon: Icons.redeem,
    ),
    CategoryIcon(
      name: 'Charity',
      nameAr: 'صدقة',
      keywordsAr: ['تبرع', 'زكاة', 'خير', 'مساعدة'],
      icon: Icons.volunteer_activism,
    ),
    CategoryIcon(
      name: 'Celebration',
      nameAr: 'احتفال',
      keywordsAr: ['حفلة', 'فرح', 'عيد'],
      icon: Icons.celebration,
    ),
    CategoryIcon(
      name: 'Trophy',
      nameAr: 'جائزة',
      keywordsAr: ['كأس', 'فوز', 'مكافأة'],
      icon: Icons.emoji_events,
    ),
    CategoryIcon(
      name: 'Stars',
      nameAr: 'نجوم',
      keywordsAr: ['مميز', 'نجمة', 'تقييم'],
      icon: Icons.stars,
    ),

    // Miscellaneous
    CategoryIcon(
      name: 'Tools',
      nameAr: 'صيانة',
      keywordsAr: ['أدوات', 'مفك', 'تصليح'],
      icon: Icons.build,
    ),
    CategoryIcon(
      name: 'Security',
      nameAr: 'أمان',
      keywordsAr: ['حماية', 'تأمين', 'درع'],
      icon: Icons.security,
    ),
    CategoryIcon(
      name: 'Lock',
      nameAr: 'قفل',
      keywordsAr: ['خصوصية', 'أمان', 'سري'],
      icon: Icons.lock,
    ),
    CategoryIcon(
      name: 'Key',
      nameAr: 'مفتاح',
      keywordsAr: ['سيارة', 'بيت', 'دخول'],
      icon: Icons.key,
    ),
    CategoryIcon(
      name: 'Cleaning',
      nameAr: 'تنظيف',
      keywordsAr: ['نظافة', 'منظفات', 'بيت'],
      icon: Icons.cleaning_services,
    ),
    CategoryIcon(
      name: 'Laundry',
      nameAr: 'غسيل',
      keywordsAr: ['مكواة', 'دراي كلين', 'غسالة', 'ملابس'],
      icon: Icons.local_laundry_service,
    ),
    CategoryIcon(
      name: 'Language',
      nameAr: 'لغة',
      keywordsAr: ['ترجمة', 'دولي', 'عالم'],
      icon: Icons.language,
    ),
    CategoryIcon(
      name: 'Calendar Today',
      nameAr: 'اليوم',
      keywordsAr: ['تقويم', 'تاريخ', 'يومي'],
      icon: Icons.calendar_today,
    ),
    CategoryIcon(
      name: 'Time',
      nameAr: 'وقت',
      keywordsAr: ['ساعة', 'موعد', 'تأخير'],
      icon: Icons.access_time,
    ),
    CategoryIcon(
      name: 'Help',
      nameAr: 'مساعدة',
      keywordsAr: ['استفسار', 'سؤال', 'دعم'],
      icon: Icons.help,
    ),
    CategoryIcon(
      name: 'Info',
      nameAr: 'معلومات',
      keywordsAr: ['تفاصيل', 'بيانات'],
      icon: Icons.info,
    ),
    CategoryIcon(
      name: 'More',
      nameAr: 'أخرى',
      keywordsAr: ['المزيد', 'متنوع', 'نثريات'],
      icon: Icons.more_horiz,
    ),
    CategoryIcon(
      name: 'Category',
      nameAr: 'فئة',
      keywordsAr: ['تصنيف', 'قسم', 'مجموعة'],
      icon: Icons.category,
    ),
  ];

  static List<CategoryIcon> searchIcons(String query) {
    final normalizedQuery = normalizeSearchQuery(query);

    if (normalizedQuery.isEmpty) {
      return icons;
    }

    final startsWithList = <CategoryIcon>[];
    final containsList = <CategoryIcon>[];

    for (final icon in icons) {
      final nameEn = normalizeSearchQuery(icon.name);
      final nameAr = normalizeSearchQuery(icon.nameAr);

      if (nameEn.startsWith(normalizedQuery) ||
          nameAr.startsWith(normalizedQuery)) {
        startsWithList.add(icon);
        continue;
      }

      final matchesKeyword = icon.keywordsAr.any(
        (kw) => normalizeSearchQuery(kw).contains(normalizedQuery),
      );
      if (nameEn.contains(normalizedQuery) ||
          nameAr.contains(normalizedQuery) ||
          matchesKeyword) {
        containsList.add(icon);
      }
    }

    return [...startsWithList, ...containsList];
  }
}
