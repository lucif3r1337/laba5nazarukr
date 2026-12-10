# Архітектура «Стежки»

Відкрийте [схему Draw.io](architecture.drawio) у diagrams.net. Схема є локальним файлом, придатним для редагування.

```mermaid
flowchart TD
  A[AtelierApp] --> N[NavigationBar + IndexedStack]
  A --> S[AppState · ChangeNotifier]
  N --> H[HomeScreen]
  N --> P[ProductsScreen]
  N --> U[ProfileScreen]
  H --> W[ProfileWidget + CustomButton + AnimatedCounter]
  P --> C[ProductCard]
  U --> V[ProfileWidget + форма]
  C -->|подія свайпу або кнопки| S
  V -->|валідація і збереження| S
  S -->|notifyListeners| A
  S -->|зміни кількості| K[Кошик]
```

- **Обране:** свайп або кнопка серця → toggleFavorite → нова множина ID → оновлення картки та фільтра.
- **Кошик:** кнопка додавання → addToCart → нова карта кількостей → перерахунок загальної ціни й індикатора.
- **Профіль:** введення → перевірка імені та адреси → новий User → підписники оновлюють картки. При помилці форма лишається відкритою.
- **Локальний стан:** лічильник і налаштування вітрини належать екранам. Timer каталогу, TextEditingController форми та AnimationController віджетів звільняються в dispose.

## Контракт даних

Каталог використовує локальні моделі. Mock Product має id, name, category, price як ціле число в гривнях і kind (bag, bottle, light, notebook). User має name та email. Помилку збереження профілю повертає AppState.saveUser як текст, а успіх — null. Авторизація, оплата та мережевий API в демо не підключені. Після повного перезапуску стан скидається.
