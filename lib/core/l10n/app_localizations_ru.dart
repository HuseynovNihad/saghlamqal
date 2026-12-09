// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get languageTitle => 'Выбор языка';

  @override
  String get systemLanguage => 'Язык системы';

  @override
  String get continueButton => 'Продолжить';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get languageSaveError =>
      'Не удалось сохранить язык. Попробуйте ещё раз';

  @override
  String get authGenericError => 'Произошла ошибка. Попробуйте ещё раз';

  @override
  String get authEmailLabel => 'Email';

  @override
  String get authEmailHint => 'Введите ваш email';

  @override
  String get authEmailExample => 'example@email.com';

  @override
  String get authEmailRequired => 'Введите email';

  @override
  String get authEmailInvalid => 'Введите корректный email';

  @override
  String get authPasswordLabel => 'Пароль';

  @override
  String get authPasswordHint => 'Введите пароль';

  @override
  String get authPasswordRequired => 'Введите пароль';

  @override
  String get authPasswordMinLength =>
      'Пароль должен содержать не менее 6 символов';

  @override
  String get authConfirmPasswordLabel => 'Подтвердите пароль';

  @override
  String get authConfirmPasswordHint => 'Введите пароль ещё раз';

  @override
  String get authConfirmPasswordRequired => 'Подтвердите пароль';

  @override
  String get authPasswordsDoNotMatch => 'Пароли не совпадают';

  @override
  String get authLoginTitle => 'Войти';

  @override
  String get authLoginButton => 'Войти';

  @override
  String get authForgotPasswordLink => 'Забыли пароль?';

  @override
  String get authOr => 'или';

  @override
  String get authContinueWithGoogle => 'Продолжить с Google';

  @override
  String get authNoAccount => 'Нет аккаунта?';

  @override
  String get authRegisterLink => 'Регистрация';

  @override
  String get authHaveAccount => 'Уже есть аккаунт?';

  @override
  String get authRegisterButton => 'Зарегистрироваться';

  @override
  String get authFirstNameLabel => 'Имя';

  @override
  String get authFirstNameHint => 'Введите имя';

  @override
  String get authLastNameLabel => 'Фамилия';

  @override
  String get authLastNameHint => 'Введите фамилию';

  @override
  String get authGoogleIdTokenMissing =>
      'Не удалось получить Google ID token. Попробуйте ещё раз.';

  @override
  String get authGoogleLoginFailed =>
      'Не удалось войти через Google. Попробуйте ещё раз.';

  @override
  String get authGoogleLoginError => 'Произошла ошибка при входе через Google.';

  @override
  String get authGoogleCredentialsMissing =>
      'Не удалось получить данные для входа через Google';

  @override
  String get authAccountDeactivatedTitle => 'Аккаунт деактивирован';

  @override
  String get authAccountDeactivatedMessage =>
      'Ваш аккаунт деактивирован. Для повторной активации на ваш email будет отправлен код подтверждения.';

  @override
  String get authReactivateButton => 'Активировать';

  @override
  String get authPasswordNotSetTitle => 'Пароль не установлен';

  @override
  String get authPasswordNotSetMessage =>
      'Этот аккаунт создан через Google. Установите пароль, чтобы входить с помощью email и пароля.';

  @override
  String get authSetPasswordButton => 'Установить пароль';

  @override
  String get authForgotPasswordTitle => 'Забыли пароль';

  @override
  String get authForgotPasswordDescription =>
      'Введите адрес электронной почты, и мы отправим код для сброса пароля';

  @override
  String get authPasswordResetCodeSent => 'Код для сброса пароля отправлен';

  @override
  String get authSendCodeButton => 'Отправить код';

  @override
  String get authBackButton => 'Назад';

  @override
  String get authNewPasswordTitle => 'Новый пароль';

  @override
  String get authNewPasswordDescription => 'Введите новый пароль';

  @override
  String get authNewPasswordLabel => 'Новый пароль';

  @override
  String get authPasswordResetSuccess => 'Пароль успешно обновлён';

  @override
  String get authUpdatePasswordButton => 'Обновить пароль';

  @override
  String get authOtpCodeResent => 'Новый код отправлен';

  @override
  String get authOtpDidNotReceive => 'Не получили код?';

  @override
  String get authOtpResend => 'Отправить снова';

  @override
  String authOtpSecondsRemaining(int seconds) {
    return '$seconds сек';
  }

  @override
  String get authOtpEmailVerificationTitle => 'Подтверждение email';

  @override
  String get authOtpPasswordResetTitle => 'Сброс пароля';

  @override
  String get authOtpAccountRestoreTitle => 'Восстановление аккаунта';

  @override
  String get authOtpEmailVerificationDescription =>
      'Введите 6-значный код, отправленный на ваш email';

  @override
  String get authOtpPasswordResetDescription =>
      'Введите 6-значный код, отправленный на ваш email, чтобы сбросить пароль';

  @override
  String get authOtpAccountRestoreDescription =>
      'Введите 6-значный код, отправленный на ваш email, чтобы восстановить аккаунт';

  @override
  String get authPhoneNumberLabel => 'Номер телефона';

  @override
  String get authRegistrationBack => 'Назад';

  @override
  String authRegistrationStep(int current, int total) {
    return 'Регистрация $current / $total';
  }

  @override
  String get profileBirthdayRequired => 'Выберите дату рождения';

  @override
  String get profileGenderRequired => 'Выберите пол';

  @override
  String get profileActivityLevelRequired => 'Выберите уровень активности';

  @override
  String get profileGoalRequired => 'Выберите цель';

  @override
  String get profileWeightHeightInvalid =>
      'Введите корректные значения веса и роста';

  @override
  String get profilePersonalInfoTitle => 'Личная информация';

  @override
  String get profilePersonalInfoDescription =>
      'Заполните основную информацию, чтобы мы могли лучше вас узнать.';

  @override
  String get profileBodyMetricsTitle => 'Показатели тела';

  @override
  String get profileBodyMetricsDescription =>
      'Данные о росте и весе помогают рассчитать ваши ежедневные потребности.';

  @override
  String get profileActivityLevelTitle => 'Уровень активности';

  @override
  String get profileActivityLevelDescription =>
      'Выберите уровень физической активности, который лучше всего соответствует вашему обычному дню.';

  @override
  String get profileGoalTitle => 'Ваша цель';

  @override
  String get profileGoalDescription =>
      'SağlamQal персонализирует план в соответствии с выбранной вами целью.';

  @override
  String get profileLastStep => 'Последний шаг';

  @override
  String get profileCompleteTitle => 'Завершим ваш профиль';

  @override
  String get profileCompleteDescription =>
      'Нам нужно несколько данных, чтобы подготовить для вас план калорийности и питания.';

  @override
  String get profileTargetWeightLabel => 'Целевой вес';

  @override
  String get profileOptional => 'Необязательно';

  @override
  String get profileTargetWeightHint => 'Например: 65';

  @override
  String get profileInvalidWeight => 'Введите корректный вес';

  @override
  String get profileWeightRangeError => 'Вес должен быть в диапазоне 20–500 кг';

  @override
  String get profilePrivacyNote =>
      'Ваши данные используются только для создания персонального плана.';

  @override
  String get profileCompleteButton => 'Завершить профиль';

  @override
  String get profileBirthdayLabel => 'Дата рождения';

  @override
  String get profileBirthdaySelect => 'Выберите дату рождения';

  @override
  String profileBirthdayWithAge(String date, int age) {
    return '$date ($age лет)';
  }

  @override
  String get profileGenderLabel => 'Пол';

  @override
  String get profileGenderMale => 'Мужчина';

  @override
  String get profileGenderFemale => 'Женщина';

  @override
  String get profileWeightLabel => 'Вес';

  @override
  String get profileHeightLabel => 'Рост';

  @override
  String get unitKg => 'кг';

  @override
  String get unitCm => 'см';

  @override
  String get activitySedentaryLabel => 'Малоподвижный';

  @override
  String get activitySedentaryDescription =>
      'Практически нет физической активности';

  @override
  String get activityLightLabel => 'Низкая активность';

  @override
  String get activityLightDescription => 'Лёгкие тренировки 1–3 дня в неделю';

  @override
  String get activityModerateLabel => 'Средняя активность';

  @override
  String get activityModerateDescription =>
      'Умеренные тренировки 3–5 дней в неделю';

  @override
  String get activityActiveLabel => 'Высокая активность';

  @override
  String get activityActiveDescription =>
      'Интенсивные тренировки 6–7 дней в неделю';

  @override
  String get activityVeryActiveLabel => 'Очень высокая активность';

  @override
  String get activityVeryActiveDescription =>
      'Тренировки два раза в день или тяжёлая физическая работа';

  @override
  String get goalLoseWeightLabel => 'Снизить вес';

  @override
  String get goalLoseWeightDescription =>
      'Хочу похудеть с помощью дефицита калорий';

  @override
  String get goalMaintainWeightLabel => 'Сохранить вес';

  @override
  String get goalMaintainWeightDescription => 'Хочу сохранить текущий вес';

  @override
  String get goalGainWeightLabel => 'Набрать вес';

  @override
  String get goalGainWeightDescription =>
      'Хочу набрать вес с помощью профицита калорий';

  @override
  String get validationRequired => 'Это поле не может быть пустым';

  @override
  String get validationPhoneRequired => 'Введите номер телефона';

  @override
  String get validationPhoneDigitsOnly =>
      'Номер телефона должен содержать только цифры';

  @override
  String get validationPhoneInvalid => 'Введите корректный номер телефона';

  @override
  String get homeGreetingMorning => 'Доброе утро';

  @override
  String get homeGreetingAfternoon => 'Добрый день';

  @override
  String get homeGreetingEvening => 'Добрый вечер';

  @override
  String get homeGuest => 'Гость';

  @override
  String get homeTodayStoryReady => 'Ваша сегодняшняя история готова начаться.';

  @override
  String get navHome => 'Главная';

  @override
  String get navFavorites => 'Избранное';

  @override
  String get navProfile => 'Мой профиль';

  @override
  String get homePhotoScanTitle => 'Сделайте фото,\nузнайте калорийность';

  @override
  String get homePhotoScanSubtitle =>
      'Узнайте калорийность за несколько секунд';

  @override
  String get homePhotoScanOpenCamera => 'Открыть камеру';

  @override
  String get homeGuestPreviewTitle => 'Здоровая жизнь\nв ваших руках.';

  @override
  String get homeGuestFeatureCalories =>
      'Ежедневный учёт калорий и макронутриентов';

  @override
  String get homeGuestFeatureHydration => 'Контроль потребления воды';

  @override
  String get homeGuestFeatureHistory => 'История отсканированных продуктов';

  @override
  String get homeDailyRecommendation => 'Дневная рекомендация';

  @override
  String get macroProtein => 'Белок';

  @override
  String get macroCarbohydrate => 'Углеводы';

  @override
  String get macroFat => 'Жиры';

  @override
  String get nutritionEnergyUpper => 'ЭНЕРГИЯ';

  @override
  String get nutritionDurationUpper => 'ВРЕМЯ';

  @override
  String get nutritionServingUpper => 'ПОРЦИЯ';

  @override
  String get nutritionProteinUpper => 'БЕЛОК';

  @override
  String get nutritionCarbohydrateUpper => 'УГЛЕВОДЫ';

  @override
  String get nutritionCarbsShortUpper => 'УГЛ.';

  @override
  String get nutritionFatUpper => 'ЖИРЫ';

  @override
  String get unitKcal => 'ккал';

  @override
  String get unitGram => 'г';

  @override
  String get unitMinuteShort => 'мин';

  @override
  String get unitPerson => 'чел.';

  @override
  String get unitLiter => 'л';

  @override
  String get homeHydrationTitle => 'Гидратация';

  @override
  String homeHydrationRecommendation(String value) {
    return 'Рекомендуется: $value';
  }

  @override
  String get homeMealOfTheDayUpper => 'БЛЮДО ДНЯ';

  @override
  String get homeViewRecipe => 'Смотреть рецепт';

  @override
  String get homeIngredients => 'Ингредиенты';

  @override
  String get homePreparationSteps => 'Этапы приготовления';

  @override
  String get homeRecentProductsTitle => 'Недавно отсканированные';

  @override
  String get homeViewAll => 'Посмотреть все';

  @override
  String homeRecentProductsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count товара',
      many: '$count товаров',
      few: '$count товара',
      one: '$count товар',
    );
    return '$_temp0';
  }

  @override
  String get homeNoProductsScanned => 'Пока ни один продукт\nне отсканирован';

  @override
  String get homeScanProductsHint =>
      'Отсканируйте штрихкод, чтобы добавить продукт';

  @override
  String get homeScanNow => 'Сканировать';

  @override
  String get commonProduct => 'Продукт';

  @override
  String get commonVitamins => 'Витамины';

  @override
  String commonTodayAt(String time) {
    return 'Сегодня, $time';
  }

  @override
  String commonYesterdayAt(String time) {
    return 'Вчера, $time';
  }

  @override
  String homeProductAddedFavorite(String product) {
    return '$product добавлен в избранное';
  }

  @override
  String homeProductRemovedFavorite(String product) {
    return '$product удалён из избранного';
  }

  @override
  String get homeBarcodeScanTitle => 'Сканировать штрихкод';

  @override
  String get homeBarcodeScanSubtitle =>
      'Мгновенно узнайте калорийность продукта';

  @override
  String get photoScanTitle => 'Поиск по фото';

  @override
  String get photoScanTipGoodLight => 'Хорошее освещение';

  @override
  String get photoScanTipFitFrame => 'Поместите в кадр';

  @override
  String get photoScanTipKeepSteady => 'Держите неподвижно';

  @override
  String get photoScanAnalyzingTitle => 'Анализ продукта...';

  @override
  String get photoScanAnalyzingDuration => 'Обычно это занимает 10–15 секунд';

  @override
  String get photoScanAnalyzingExtended =>
      'Это занимает немного больше времени, пожалуйста, подождите...';

  @override
  String get photoScanStepCapturedTitle => 'Фото успешно сделано';

  @override
  String get photoScanStepCapturedSubtitle => 'Качество проверено';

  @override
  String get photoScanStepAnalyzingTitle => 'Анализ продукта';

  @override
  String get photoScanStepAnalyzingSubtitle => 'ИИ анализирует изображение';

  @override
  String get photoScanStepSearchingTitle => 'Поиск подходящего продукта';

  @override
  String get photoScanStepSearchingSubtitle => 'Поиск в базе данных';

  @override
  String get photoScanStepPreparingTitle => 'Подготовка результата';

  @override
  String get photoScanStepPreparingSubtitle => 'Подготовка информации';

  @override
  String get photoScanStepCompleted => 'Завершено';

  @override
  String get photoScanErrorTitle => 'Произошла ошибка';

  @override
  String get photoScanNotFoodTitle => 'Еда не обнаружена';

  @override
  String get photoScanNotFoodDescription =>
      'Пожалуйста, сфотографируйте еду или напиток.';

  @override
  String photoScanNutritionValues(String amount, String unit) {
    return 'Пищевая ценность на $amount $unit';
  }

  @override
  String get photoScanCalories => 'Калории';

  @override
  String get photoScanAgain => 'Сделать фото снова';

  @override
  String get unitMilligram => 'мг';

  @override
  String get networkTimeoutError =>
      'Время ожидания соединения истекло. Проверьте подключение к интернету.';

  @override
  String get networkServerError => 'Произошла ошибка сервера.';

  @override
  String get networkNoConnectionError => 'Нет подключения к интернету.';

  @override
  String get networkUnexpectedError => 'Произошла непредвиденная ошибка.';

  @override
  String get favoritesGuestTitle => 'Сохраняйте свои\nполезные выборы';

  @override
  String get favoritesGuestSubtitle =>
      'Сохраняйте отсканированные продукты\nи следите за калориями и составом.';

  @override
  String get favoritesGuestFeatureSaveProducts => 'Сохраняйте продукты';

  @override
  String get favoritesGuestFeatureCreateCollections => 'Создавайте коллекции';

  @override
  String get favoritesGuestFeatureFindAnytime => 'Находите в любое время';

  @override
  String get favoritesSearchHint => 'Поиск...';

  @override
  String get favoritesSavedProducts => 'Сохранённые продукты';

  @override
  String get favoritesTitle => 'Избранное';

  @override
  String favoritesSavedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count продукта сохранено',
      many: '$count продуктов сохранено',
      few: '$count продукта сохранено',
      one: '$count продукт сохранён',
      zero: 'Нет сохранённых продуктов',
    );
    return '$_temp0';
  }

  @override
  String get favoritesEmptyTitle => 'Пока ничего не сохранено';

  @override
  String get favoritesEmptySubtitle =>
      'Сканируйте продукты и добавляйте их в избранное';

  @override
  String get favoritesRetry => 'Попробовать снова';

  @override
  String get favoritesCreateCollectionTitle => 'Новая коллекция';

  @override
  String get favoritesCollectionNameHint => 'Название коллекции...';

  @override
  String get favoritesSelectIcon => 'Выберите значок';

  @override
  String get favoritesCreate => 'Создать';

  @override
  String get favoritesNew => 'Новая';

  @override
  String get favoritesIconGym => 'Спорт';

  @override
  String get favoritesIconBreakfast => 'Завтрак';

  @override
  String get favoritesIconLunch => 'Обед';

  @override
  String get favoritesIconDinner => 'Ужин';

  @override
  String get favoritesIconSnack => 'Перекус';

  @override
  String get favoritesIconSalad => 'Салат';

  @override
  String get favoritesIconFruit => 'Фрукты';

  @override
  String get favoritesIconDrink => 'Напитки';

  @override
  String get favoritesIconDiet => 'Диета';

  @override
  String get favoritesIconProtein => 'Белок';

  @override
  String get favoritesIconVegan => 'Веган';

  @override
  String get favoritesIconDessert => 'Десерт';

  @override
  String favoritesCollectionItemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count продукта',
      many: '$count продуктов',
      few: '$count продукта',
      one: '$count продукт',
      zero: '0 продуктов',
    );
    return '$_temp0';
  }

  @override
  String favoritesCaloriesValue(int value) {
    return '$value ккал';
  }

  @override
  String favoritesProteinValue(int value) {
    return '$value г Б';
  }

  @override
  String favoritesCarbsValue(int value) {
    return '$value г У';
  }

  @override
  String get onboardingFirstTitle => 'Первый шаг';

  @override
  String get onboardingFirstHighlight => 'к здоровью';

  @override
  String get onboardingFirstSubtitle =>
      'С SağlamQal вы сможете каждый день следить за своим питанием и делать более здоровый выбор. Наведите камеру — остальное сделаем мы.';

  @override
  String get onboardingSecondTitle => 'Сделайте фото';

  @override
  String get onboardingSecondHighlight => 'узнайте всё';

  @override
  String get onboardingSecondSubtitle =>
      'Сделайте фото, и ИИ за несколько секунд покажет калорийность и пищевую ценность.';

  @override
  String get onboardingThirdTitle => 'Не забывайте пить воду';

  @override
  String get onboardingThirdHighlight => 'мы напомним';

  @override
  String get onboardingThirdSubtitle =>
      'Следите за потреблением воды в течение дня. SağlamQal напомнит, когда придёт время выпить воды.';

  @override
  String get onboardingFourthTitle => 'Сохраняйте любимое';

  @override
  String get onboardingFourthHighlight => 'смотрите историю';

  @override
  String get onboardingFourthSubtitle =>
      'Добавляйте понравившиеся продукты в избранное. Вся история сканирований хранится в одном месте.';

  @override
  String get onboardingFifthTitle => 'Что приготовим';

  @override
  String get onboardingFifthHighlight => 'сегодня?';

  @override
  String get onboardingFifthSubtitle =>
      'Каждый день новые полезные рецепты — от ингредиентов до пошагового приготовления.';

  @override
  String get onboardingStart => 'Начать';

  @override
  String get onboardingContinue => 'Продолжить';

  @override
  String get onboardingLetsStart => 'Начнём';

  @override
  String get onboardingSkip => 'Пропустить →';

  @override
  String get waterReminderTitle => 'Напоминание о воде';

  @override
  String get waterReminderUpcoming => 'Следующее напоминание о воде';

  @override
  String get waterReminderDisabled => 'Напоминания о воде отключены';

  @override
  String waterReminderNextTime(String time) {
    return 'Следующее напоминание: $time';
  }

  @override
  String get waterReminderPermissionDenied =>
      'Разрешение на уведомления не предоставлено. Включите его в настройках.';

  @override
  String get waterReminderChannelName => 'Напоминания о воде';

  @override
  String get waterReminderChannelDescription =>
      'Напоминает пить воду в течение дня';

  @override
  String get waterReminderNotificationMorningStart =>
      '🌅 Начните день со стакана воды!';

  @override
  String get waterReminderNotificationMorning => '☀️ Уже выпили воду утром?';

  @override
  String get waterReminderNotificationBeforeLunch =>
      '💧 Время выпить воды перед обедом!';

  @override
  String get waterReminderNotificationAfterLunch =>
      '🥗 Выпейте воды после обеда!';

  @override
  String get waterReminderNotificationEnergy => '⚡ Выпейте воды для бодрости!';

  @override
  String get waterReminderNotificationAfternoon =>
      '🌿 Время выпить воды после обеда!';

  @override
  String get waterReminderNotificationBeforeDinner =>
      '🍽️ Выпейте воды перед ужином!';

  @override
  String get waterReminderNotificationLastGlass =>
      '🌙 Время для последнего стакана воды сегодня!';

  @override
  String get waterReminderNotificationDefault => '💧 Время выпить воды!';

  @override
  String get waterReminderMessageOne =>
      'Выпейте стакан воды и почувствуйте себя лучше! 🌊';

  @override
  String get waterReminderMessageTwo =>
      'Обезвоживание вызывает усталость. Время выпить воды! 💪';

  @override
  String get waterReminderMessageThree =>
      'Выпейте стакан воды, чтобы поддерживать здоровье! ✨';

  @override
  String get waterReminderMessageFour =>
      'Вашему организму нужна вода. Позаботьтесь о себе! 💧';

  @override
  String get waterReminderMessageFive =>
      'Сделайте вдох и выпейте стакан воды! 🌿';

  @override
  String get waterReminderMessageSix =>
      'Не забывайте пить воду и во второй половине дня! 💦';

  @override
  String get waterReminderMessageSeven =>
      'Выпейте стакан воды перед обедом! 🥗';

  @override
  String get waterReminderMessageEight =>
      'Не забудьте выпить воды перед ужином! 🍽️';

  @override
  String get profileTitle => 'Профиль';

  @override
  String get profileGuestTitle => 'Войдите в\nсвой профиль';

  @override
  String get profileGuestSubtitle =>
      'Управляйте данными профиля и\nнастраивайте приложение под себя.';

  @override
  String get profileGuestFeatureEdit => 'Редактировать данные профиля';

  @override
  String get profileGuestFeatureSettings => 'Управлять настройками';

  @override
  String get profileGuestFeaturePrivacy =>
      'Управлять конфиденциальностью и безопасностью';

  @override
  String get profileSectionAccountSettings => 'Аккаунт и настройки';

  @override
  String get profileSectionNotifications => 'Уведомления';

  @override
  String get profileSectionSupport => 'Поддержка';

  @override
  String get profileEditMenu => 'Редактировать профиль';

  @override
  String get profilePatientCodeMenu => 'Мой код пациента';

  @override
  String get privacyPolicyTitle => 'Политика конфиденциальности';

  @override
  String get termsOfServiceTitle => 'Условия использования';

  @override
  String get aboutUsTitle => 'О нас';

  @override
  String get profileLogout => 'Выйти';

  @override
  String get profileLogoutTitle => 'Выйти из аккаунта';

  @override
  String get profileLogoutMessage =>
      'Вы уверены, что хотите выйти из аккаунта?';

  @override
  String get profileDeleteAccount => 'Удалить аккаунт';

  @override
  String get profileDeleteAccountMessage =>
      'Ваш аккаунт будет деактивирован. Вы сможете активировать его снова в любое время.';

  @override
  String get profileDeleteConfirm => 'Удалить';

  @override
  String get profileLoadFailed => 'Не удалось загрузить данные';

  @override
  String get profileLoadErrorDescription =>
      'Проверьте подключение к интернету и повторите попытку.';

  @override
  String get profileRetry => 'Повторить';

  @override
  String get patientCodeTitle => 'Мой код пациента';

  @override
  String get patientCodeCopied => 'Код пациента скопирован';

  @override
  String patientCodeShareText(String patientCode) {
    return 'Мой код пациента SağlamQal: $patientCode';
  }

  @override
  String get patientCodeShareSubject => 'Код пациента SağlamQal';

  @override
  String get patientCodeCopy => 'Скопировать код';

  @override
  String get patientCodeShare => 'Поделиться';

  @override
  String get patientCodeHeaderTitle =>
      'Ваш диетолог сможет найти вас по этому коду';

  @override
  String get patientCodeHeaderDescription =>
      'Поделитесь кодом ниже со своим диетологом. По этому коду он сможет найти вас и пригласить как пациента.';

  @override
  String get patientCodeLabel => 'Код пациента';

  @override
  String get patientCodePrivacyNote =>
      'Делитесь кодом только с диетологом, с которым хотите связаться.';

  @override
  String get patientCodeNotFoundTitle => 'Код пациента не найден';

  @override
  String get patientCodeNotFoundDescription =>
      'Для вашего аккаунта сейчас нет кода пациента.';

  @override
  String get profileEditTitle => 'Редактирование профиля';

  @override
  String get profileImageCaptureError => 'Не удалось сделать фото';

  @override
  String get profileImageSelectionError => 'Не удалось выбрать фото';

  @override
  String get profileNoChanges => 'Нет изменений для сохранения';

  @override
  String get profileAvatarUpdated => 'Фото профиля обновлено';

  @override
  String get profileAvatarDeleted => 'Фото профиля удалено';

  @override
  String get profileSaved => 'Профиль сохранён';

  @override
  String get aboutUsEmail => 'Эл. почта';

  @override
  String get aboutUsWebsite => 'Веб-сайт';

  @override
  String aboutUsInvalidLink(String url) {
    return 'Некорректная ссылка: $url';
  }

  @override
  String aboutUsLinkOpenFailed(String url) {
    return 'Не удалось открыть ссылку: $url';
  }

  @override
  String aboutUsLinkError(String error) {
    return 'Произошла ошибка: $error';
  }

  @override
  String get profileEditPersonalInfo => 'Личная информация';

  @override
  String get profileEditFirstName => 'Имя';

  @override
  String get profileEditFirstNameHint => 'Введите имя';

  @override
  String get profileEditLastName => 'Фамилия';

  @override
  String get profileEditLastNameHint => 'Введите фамилию';

  @override
  String get profileEditEmail => 'Эл. почта';

  @override
  String get profileEditPhone => 'Номер телефона';

  @override
  String get profileEditBirthday => 'Дата рождения';

  @override
  String get profileEditBirthdayHint => 'Выберите дату рождения';

  @override
  String get profileEditPhysicalInfo => 'Физические данные';

  @override
  String get profileEditHeight => 'Рост';

  @override
  String get profileEditCurrentWeight => 'Текущий вес';

  @override
  String get profileEditTargetWeight => 'Целевой вес';

  @override
  String get profileEditUnitCm => 'см';

  @override
  String get profileEditUnitKg => 'кг';

  @override
  String get profileEditProgressMessage => 'Отлично! Вы на правильном пути.';

  @override
  String get profileEditPreferences => 'Предпочтения';

  @override
  String get profileEditGender => 'Пол';

  @override
  String get profileEditActivityLevel => 'Уровень активности';

  @override
  String get profileEditGoal => 'Ваша цель';

  @override
  String get profileEditConsistencyHint =>
      'Последовательность важна. Маленькие шаги приводят к большим изменениям!';

  @override
  String get profileActivitySedentary => 'Малоподвижный';

  @override
  String get profileActivityLight => 'Лёгкая активность';

  @override
  String get profileActivityModerate => 'Умеренная активность';

  @override
  String get profileActivityActive => 'Активный';

  @override
  String get profileActivityVeryActive => 'Очень активный';

  @override
  String get profileGoalLoseWeight => 'Снизить вес';

  @override
  String get profileGoalMaintainWeight => 'Сохранить вес';

  @override
  String get profileGoalGainWeight => 'Набрать вес';

  @override
  String get profileAvatarChangeTitle => 'Изменить фото профиля';

  @override
  String get profileAvatarChangeSubtitle =>
      'Сделайте новое фото или выберите из галереи';

  @override
  String get profileAvatarCamera => 'Камера';

  @override
  String get profileAvatarCameraSubtitle => 'Сделать новое фото';

  @override
  String get profileAvatarGallery => 'Галерея';

  @override
  String get profileAvatarGallerySubtitle => 'Выбрать фото';

  @override
  String get profileAvatarDelete => 'Удалить фото профиля';

  @override
  String get profileAvatarCropTitle => 'Выберите фото профиля';

  @override
  String get profileAvatarCropArea => 'Область, которая будет видна в профиле';

  @override
  String get profileAvatarCropMoveHint => 'Перемещайте и масштабируйте фото';

  @override
  String get profileAvatarCropDone => 'Готово';

  @override
  String get profileAvatarCropError => 'Произошла ошибка при обрезке фото';

  @override
  String get profileAvatarImageOpenError => 'Не удалось открыть фото';

  @override
  String get profileAvatarImageOpenErrorDescription =>
      'Выберите другое фото и попробуйте снова.';

  @override
  String get profileEditSaveChanges => 'Сохранить изменения';

  @override
  String get commonCancel => 'Отмена';

  @override
  String get commonConfirm => 'Подтвердить';

  @override
  String get commonRetry => 'Повторить';

  @override
  String get commonGoBack => 'Назад';

  @override
  String get commonLogin => 'Войти';

  @override
  String get commonRegister => 'Зарегистрироваться';

  @override
  String get datePickerBirthDate => 'Дата рождения';

  @override
  String get refreshRefreshing => 'Обновление...';

  @override
  String get refreshUpdated => 'Обновлено';

  @override
  String get rulerTapValueToEdit => 'Нажмите на число, чтобы изменить';

  @override
  String get rulerManualInput => 'Ввести число вручную';

  @override
  String get errorPageNotFoundTitle => 'Страница не найдена';

  @override
  String get errorPageNotFoundSubtitle =>
      'Страница, которую вы ищете, не существует или была удалена.';

  @override
  String get errorPageNetworkTitle => 'Ошибка подключения';

  @override
  String get errorPageNetworkSubtitle =>
      'Проверьте подключение к интернету и попробуйте снова.';

  @override
  String get errorPageServerTitle => 'Ошибка сервера';

  @override
  String get errorPageServerSubtitle =>
      'На сервере возникла проблема. Попробуйте снова позже.';

  @override
  String get errorPageUnknownTitle => 'Произошла ошибка';

  @override
  String get errorPageUnknownSubtitle =>
      'Произошла непредвиденная ошибка. Попробуйте снова.';

  @override
  String get activityPageTitle => 'Активность';

  @override
  String get activityRefreshHealth => 'Обновить данные о здоровье';

  @override
  String get activityGoalUpdated => 'Цель по шагам обновлена';

  @override
  String get activityGoalUpdateFailed => 'Не удалось обновить цель';

  @override
  String get activityTodayTitle => 'Активность за сегодня';

  @override
  String get activityTodaySteps => 'Шаги за сегодня';

  @override
  String activityDailyGoal(String count) {
    return 'Цель на день: $count шагов';
  }

  @override
  String get activityTrackSteps => 'Отслеживайте шаги каждый день';

  @override
  String get activityStepUnit => 'шаги';

  @override
  String get activityActiveCalories => 'Активные калории';

  @override
  String get activityDistance => 'Расстояние';

  @override
  String get activityCalorieUnit => 'ккал';

  @override
  String get activityDistanceUnit => 'км';

  @override
  String get activityEstimated => 'Примерно';

  @override
  String get activityDefaultWeightNote => 'Расчёт для условного веса 70 кг';

  @override
  String get activityNoSteps => 'Сегодня шаги ещё не зарегистрированы.';

  @override
  String get activityLocalOnly =>
      'Активность отображается на устройстве и не синхронизирована.';

  @override
  String get activityIncomplete =>
      'Шаги получены. Некоторые показатели недоступны.';

  @override
  String get activitySyncFailedLocal =>
      'Активность получена, но не синхронизирована.';

  @override
  String get activityChecking => 'Проверка данных о здоровье…';

  @override
  String get activityUnavailable =>
      'Служба здоровья недоступна на этом устройстве.';

  @override
  String get activityReadError =>
      'Не удалось прочитать данные. Проверьте разрешения.';

  @override
  String get activityConnectPrompt =>
      'Подключите данные о здоровье для отслеживания шагов.';

  @override
  String get activityReconnect => 'Подключить снова';

  @override
  String get activityConnect => 'Подключить';

  @override
  String get activityRetry => 'Обновить';

  @override
  String activityGoalOf(String count) {
    return 'из $count шагов';
  }

  @override
  String get activityGoalUnavailable => 'Цель недоступна';

  @override
  String get activityGoalCompleted => 'Дневная цель достигнута!';

  @override
  String activityStepsRemaining(String count) {
    return 'Осталось шагов: $count';
  }

  @override
  String get activityStartTracking => 'Начните отслеживать шаги';

  @override
  String get activityConnectHealth => 'Подключить данные о здоровье';

  @override
  String get activityChangeGoal => 'Изменить дневную цель';

  @override
  String get activitySynced => 'Данные об активности синхронизированы.';

  @override
  String get activityPermissionRequired =>
      'Требуется доступ к данным о здоровье.';

  @override
  String get activityIncompleteNoSteps => 'Данные о здоровье неполные.';

  @override
  String get activitySyncFailed => 'Не удалось прочитать или обновить данные.';

  @override
  String get activityHistoryTitle => 'Статистика шагов';

  @override
  String get activityHistoryFailed => 'Не удалось загрузить статистику';

  @override
  String get activityTotalSteps => 'Всего шагов';

  @override
  String get activityDailyAverage => 'Среднее за день';

  @override
  String get activityAverageNote => 'Среднее рассчитывается по дням с данными.';

  @override
  String get activityHistoryLocalNote =>
      'Сегодняшние шаги показаны с устройства; история на сервере может отличаться.';

  @override
  String get activityWeekly => 'Неделя';

  @override
  String get activityMonthly => 'Месяц';

  @override
  String get activityGoalTitle => 'Цель по шагам';

  @override
  String get activityGoalPrompt => 'Сколько шагов вы хотите проходить в день?';

  @override
  String get activityGoalValidation => 'Введите число от 1 000 до 50 000';

  @override
  String get activityStepCount => 'Количество шагов';

  @override
  String get activitySave => 'Сохранить';

  @override
  String get homeHealthyMeals => 'Полезные блюда';

  @override
  String get allMealsTitle => 'Все блюда';

  @override
  String get allMealsSearchHint => 'Поиск блюд...';

  @override
  String get allMealsSubtitle => 'Полезные и вкусные рецепты';

  @override
  String get allMealsLoadError => 'Не удалось загрузить блюда.';

  @override
  String get allMealsEmpty => 'Блюда пока не добавлены.';

  @override
  String get allMealsNoResults => 'По вашему запросу ничего не найдено.';

  @override
  String get allMealsRetry => 'Повторить';
}
