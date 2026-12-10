# Стежка · Практична робота 5

Flutter-застосунок Романа Назарука (АЛК-44). Це демонстраційний каталог спорядження та інтерактивна вітрина компонентів.

| Віджет | Що демонструє |
|---|---|
| ProfileWidget | Аватар-ініціали, ім’я, email, compact і expanded, тема |
| CustomButton | Primary, secondary, danger, outline, іконка й стан завантаження |
| AnimatedCounter | Пульсація числа, зміна кольору на максимумі, bounce і плавний прогрес |
| ProductCard | Свайп в обране чи назад, серце, зум ілюстрації, bounce та shimmer |

У каталозі можна фільтрувати обране, додавати й видаляти товари з кошика. Профіль редагується через форму з валідацією. Вузький екран показує один стовпець карток, широкий — два або три.

## Запуск

Перевірено з Flutter 3.50.2 та пакетом material_ui. Запускайте з кореня проєкту.

```text
flutter pub get
flutter run -d chrome
flutter devices
flutter run -d emulator-5554
flutter analyze
flutter test --coverage
flutter build web
flutter build apk --debug
```

Для Android замініть emulator-5554 фактичним ідентифікатором пристрою. Web-артефакти з’являються в build/web, debug APK — в build/app/outputs/flutter-apk. Java, Android SDK і NDK знадобляться для збірки APK.

## Демонстрація наживо

1. На вітрині перемкніть компактний профіль і стан завантаження кнопок.
2. Збільште лічильник від 2 до 5. Увімкніть повільну анімацію для огляду переходів.
3. Перейдіть у каталог, натисніть «Оновити», щоб показати shimmer. Проведіть по картці, перевірте «Лише обране», відкрийте ілюстрацію та збільште її жестом.
4. Додайте товар, відкрийте кошик і видаліть одиницю. Перейдіть у профіль, спробуйте некоректну адресу, потім збережіть коректну.
5. У браузері змініть ширину viewport, щоб показати перехід між кількістю стовпців. Для вимірювання часу кадрів запустіть profile-збірку на фізичному пристрої та відкрийте DevTools → Performance.

## Документація

- [Архітектура, потоки стану й mock-контракт](docs/architecture.md) та [Draw.io](docs/architecture.drawio).
- [Дизайн-система](docs/design-system.md) та [SVG для імпорту](docs/design-system.svg).

## Комплект для здачі

| Артефакт | Посилання |
|---|---|
| DEL-1. Код та історія Git | [Репозиторій](https://github.com/lucif3r1337/laba5nazarukr) |
| DEL-2. Інтерактивна вебверсія | [Запустити на GitHub Pages](https://lucif3r1337.github.io/laba5nazarukr/) |
| Android | [Завантажити APK](https://github.com/lucif3r1337/laba5nazarukr/releases/download/v1.0.0/Stezhka-debug.apk) |
| DEL-3. Дизайн-система | [Гайд](docs/design-system.md) · [SVG для Figma і Sketch](docs/design-system.svg) |
| DEL-4. Відеодемонстрація | [Дивитися відео](https://lucif3r1337.github.io/laba5nazarukr/demo.html) |
| DEL-5. Архітектура | [Схема та контракт](docs/architecture.md) · [Редагований файл Draw.io](docs/architecture.drawio) |
| Перевірки | [Тести](docs/tests.txt) · [Аналізатор](docs/analyze.txt) · [LCOV](docs/lcov.info) |

Відео опубліковано на GitHub Pages. Доступні [вузька](docs/02-catalog.png) і [широка](docs/06-wide-catalog.png) версії каталогу та [лічильник](docs/05-counter.png) на емуляторі. SVG можна імпортувати у Figma або Sketch. Окремого посилання на файл Figma чи Sketch немає. Частота кадрів у записі не є вимірюванням FPS застосунку.

## Результати перевірки

- Аналізатор — [без зауважень](docs/analyze.txt).
- [Шість тестів](docs/tests.txt) пройшли. Покриття рядків — 388 із 474 (81,9%), див. [LCOV](docs/lcov.info).
- Успішно зібрано Flutter Web і debug APK. На емуляторі Android 15 відкрито вітрину, каталог, кошик із доданим товаром і профіль.
- Скриншоти — [вітрина](docs/01-showcase.png), [каталог](docs/02-catalog.png), [кошик](docs/03-cart.png), [профіль](docs/04-profile.png).
- Частота кадрів не вимірювалася. Інструкція вище пояснює, як провести профілювання.
