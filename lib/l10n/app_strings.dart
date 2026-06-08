import '../models/event.dart';

enum AppLanguage { ka, en, ru }

class AppStrings {
  final AppLanguage lang;
  const AppStrings(this.lang);

  // ── App ──────────────────────────────────────────────────────
  String get appTitle => _s('ჩემი კალენდარი', 'My Calendar', 'Мой Календарь');
  String get calendarLabel => _s('კალენდარი', 'Calendar', 'Календарь');
  String get upcomingLabel => _s('მომავალი', 'Upcoming', 'Предстоящие');
  String get todayBtn     => _s('დღეს', 'Today', 'Сегодня');
  String get newBtn       => _s('ახალი', 'New', 'Новое');
  String get authBtn      => _s('ავტორიზაცია', 'Sign In', 'Войти');
  String get signOutBtn   => _s('გამოსვლა', 'Sign Out', 'Выйти');
  String get saveBtn      => _s('შენახვა', 'Save', 'Сохранить');
  String get cancelBtn    => _s('გაუქმება', 'Cancel', 'Отмена');
  String get deleteBtn    => _s('წაშლა', 'Delete', 'Удалить');

  // ── Calendar header ──────────────────────────────────────────
  String get tagline => _s('შენი ღონისძიებები ერთ ადგილზე',
      'All your events in one place', 'Все события в одном месте');

  // ── Empty states ─────────────────────────────────────────────
  String get noEventsDay   => _s('ამ დღეს ჩანაწერი არ არის',
      'No events for this day', 'Нет событий на этот день');
  String get tapToAdd      => _s('შეეხე + ღილაკს დასამატებლად',
      'Tap + to add a new event', 'Нажмите + чтобы добавить');
  String get noUpcoming    => _s('მომავალი ჩანაწერი არ არის',
      'No upcoming events', 'Нет предстоящих событий');
  String get addInCalendar => _s('კალენდარში დაამატე ახალი ივენტი',
      'Add a new event in the calendar', 'Добавьте событие в календарь');

  // ── Add event screen ─────────────────────────────────────────
  String get newEventTitle  => _s('ახალი ჩანაწერი', 'New Event', 'Новое событие');
  String get nameLabel      => _s('სახელი', 'Name', 'Название');
  String get namePlaceholder=> _s('მაგ: ნინოს დაბადების დღე',
      'e.g. Nina\'s birthday', 'напр. День рождения Нины');
  String get nameRequired   => _s('შეიყვანე სახელი', 'Enter a name', 'Введите название');
  String get dateLabel      => _s('თარიღი', 'Date', 'Дата');
  String get typeLabel      => _s('ტიპი', 'Type', 'Тип');
  String get typeRequired   => _s('აირჩიე ტიპი', 'Choose a type', 'Выберите тип');
  String get noteLabel      => _s('შენიშვნა (სურვილისამებრ)',
      'Note (optional)', 'Заметка (необязательно)');
  String get notePlaceholder=> _s('დამატებითი ინფო...', 'Additional info...', 'Доп. информация...');

  // ── Delete dialog ────────────────────────────────────────────
  String get deleteTitle   => _s('წაშლა?', 'Delete?', 'Удалить?');
  String deleteMessage(String name) =>
      _s('"$name" წაიშლება.', '"$name" will be deleted.', '"$name" будет удалено.');

  // ── Day header ───────────────────────────────────────────────
  String get todayHeader => _s('დღეს', 'Today', 'Сегодня');

  // ── Months (header, nominative) ──────────────────────────────
  List<String> get months {
    switch (lang) {
      case AppLanguage.ka: return [
        'იანვარი','თებერვალი','მარტი','აპრილი',
        'მაისი','ივნისი','ივლისი','აგვისტო',
        'სექტემბერი','ოქტომბერი','ნოემბერი','დეკემბერი',
      ];
      case AppLanguage.en: return [
        'January','February','March','April',
        'May','June','July','August',
        'September','October','November','December',
      ];
      case AppLanguage.ru: return [
        'Январь','Февраль','Март','Апрель',
        'Май','Июнь','Июль','Август',
        'Сентябрь','Октябрь','Ноябрь','Декабрь',
      ];
    }
  }

  // ── Months (genitive, for date formatting) ───────────────────
  List<String> get _monthsGen {
    switch (lang) {
      case AppLanguage.ka: return months;
      case AppLanguage.en: return months;
      case AppLanguage.ru: return [
        'января','февраля','марта','апреля',
        'мая','июня','июля','августа',
        'сентября','октября','ноября','декабря',
      ];
    }
  }

  // ── Weekdays [Sun,Mon,Tue,Wed,Thu,Fri,Sat] ───────────────────
  List<String> get weekdays {
    switch (lang) {
      case AppLanguage.ka: return ['კვი','ორშ','სამ','ოთხ','ხუთ','პარ','შაბ'];
      case AppLanguage.en: return ['Sun','Mon','Tue','Wed','Thu','Fri','Sat'];
      case AppLanguage.ru: return ['Вс','Пн','Вт','Ср','Чт','Пт','Сб'];
    }
  }

  // ── Date formatting ──────────────────────────────────────────
  String formatDate(DateTime d) {
    switch (lang) {
      case AppLanguage.ka: return '${d.day} ${_monthsGen[d.month - 1]}, ${d.year}';
      case AppLanguage.en: return '${months[d.month - 1]} ${d.day}, ${d.year}';
      case AppLanguage.ru: return '${d.day} ${_monthsGen[d.month - 1]} ${d.year}';
    }
  }

  String relativeDays(DateTime target) {
    final today = DateTime.now();
    final t = DateTime(target.year, target.month, target.day);
    final n = DateTime(today.year, today.month, today.day);
    final diff = t.difference(n).inDays;
    if (diff == 0) return _s('დღეს', 'Today', 'Сегодня');
    if (diff == 1) return _s('ხვალ', 'Tomorrow', 'Завтра');
    if (diff < 0) {
      final d = -diff;
      switch (lang) {
        case AppLanguage.ka: return '$d დღის წინ';
        case AppLanguage.en: return '$d day${d == 1 ? '' : 's'} ago';
        case AppLanguage.ru: return '$d ${_ruDays(d)} назад';
      }
    }
    switch (lang) {
      case AppLanguage.ka: return '$diff დღეში';
      case AppLanguage.en: return 'In $diff day${diff == 1 ? '' : 's'}';
      case AppLanguage.ru: return 'Через $diff ${_ruDays(diff)}';
    }
  }

  String _ruDays(int n) {
    if (n % 100 >= 11 && n % 100 <= 19) return 'дней';
    switch (n % 10) {
      case 1: return 'день';
      case 2: case 3: case 4: return 'дня';
      default: return 'дней';
    }
  }

  // ── Event type labels ────────────────────────────────────────
  String eventTypeLabel(EventType type) {
    switch (type) {
      case EventType.birthday: return _s('დაბადების დღე', 'Birthday', 'День рождения');
      case EventType.meeting:  return _s('შეხვედრა', 'Meeting', 'Встреча');
      case EventType.event:    return _s('ივენტი', 'Event', 'Событие');
      case EventType.reunion:  return _s('კლასის შეკრება', 'Reunion', 'Встреча класса');
      case EventType.call:     return _s('დასარეკი', 'Call', 'Позвонить');
      case EventType.death:    return _s('გარდაცვალება', 'Memorial', 'Память');
    }
  }

  // ── Language name ────────────────────────────────────────────
  String get langCode {
    switch (lang) {
      case AppLanguage.ka: return 'KA';
      case AppLanguage.en: return 'EN';
      case AppLanguage.ru: return 'RU';
    }
  }

  // ── Install guide ────────────────────────────────────────────
  String get installTitle  => _s('ინსტალაცია', 'Install App', 'Установка');
  String get installSubtitle => _s(
    'დააინსტალირე კალენდარი ტელეფონზე — მოქმედებს ინტერნეტის გარეშეც!',
    'Install the calendar on your phone — works offline too!',
    'Установите календарь на телефон — работает без интернета!',
  );
  String get iosTab     => 'iOS (Safari)';
  String get androidTab => 'Android (Chrome)';

  String get iosStep1Title  => _s('Safari-ში გახსენი', 'Open in Safari', 'Открой в Safari');
  String get iosStep1Desc   => _s('დარწმუნდი, რომ Safari ბრაუზერი გამოიყენებ', 'Make sure you\'re using the Safari browser', 'Убедись, что используешь браузер Safari');
  String get iosStep2Title  => _s('Share ღილაკი', 'Tap Share', 'Нажми Share');
  String get iosStep2Desc   => _s('ეკრანის ბოლოში Share (გაზიარება) ღილაკს დააჭირე', 'Tap the Share button at the bottom of the screen', 'Нажми кнопку Share внизу экрана');
  String get iosStep3Title  => _s('"Add to Home Screen"', '"Add to Home Screen"', '"Add to Home Screen"');
  String get iosStep3Desc   => _s('ჩამოსქროლე და "Add to Home Screen" ვარიანტი აირჩიე', 'Scroll down and tap "Add to Home Screen"', 'Прокрути вниз и нажми "Add to Home Screen"');
  String get iosStep4Title  => _s('"Add" დააჭირე', 'Tap "Add"', 'Нажми "Add"');
  String get iosStep4Desc   => _s('ზედა მარჯვნივ "Add" ღილაკს დააჭირე', 'Tap "Add" in the top right corner', 'Нажми "Add" в правом верхнем углу');

  String get andStep1Title  => _s('Chrome-ში გახსენი', 'Open in Chrome', 'Открой в Chrome');
  String get andStep1Desc   => _s('Google Chrome ბრაუზერი გამოიყენე', 'Use the Google Chrome browser', 'Используй браузер Google Chrome');
  String get andStep2Title  => _s('სამი წერტილი (⋮)', 'Three dots menu (⋮)', 'Меню (⋮)');
  String get andStep2Desc   => _s('ზედა მარჯვნივ სამ წერტილს დააჭირე', 'Tap the three dots in the top right corner', 'Нажми три точки в правом верхнем углу');
  String get andStep3Title  => _s('"Add to Home screen"', '"Add to Home screen"', '"Add to Home screen"');
  String get andStep3Desc   => _s('მენიუდან "Add to Home screen" ან "Install app" აირჩიე', 'Choose "Add to Home screen" or "Install app" from the menu', 'Выбери "Add to Home screen" или "Install app" из меню');
  String get andStep4Title  => _s('"Install" დააჭირე', 'Tap "Install"', 'Нажми "Install"');
  String get andStep4Desc   => _s('გამოსულ ფანჯარაში "Install" ღილაკს დააჭირე', 'Tap "Install" in the popup window', 'Нажми "Install" во всплывающем окне');

  String get installDone   => _s('მზადაა! კალენდარი მთავარ ეკრანზე გამოჩნდება 🎉',
    'Done! The calendar will appear on your home screen 🎉',
    'Готово! Календарь появится на главном экране 🎉');

  String _s(String ka, String en, String ru) {
    switch (lang) {
      case AppLanguage.ka: return ka;
      case AppLanguage.en: return en;
      case AppLanguage.ru: return ru;
    }
  }
}
