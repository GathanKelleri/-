# Экзамен: кафедра (SQL + WPF + EDMX)

Проект содержит:
- SQL Server базу данных по нормализованной модели (3НФ);
- WPF-приложение на `.NET Framework 4.7.2`;
- подключение к БД через `ADO.NET Entity Data Model (EDMX)`.

## Состав проекта

- `database/01_create_db.sql` - создание структуры БД;
- `database/02_seed_data.sql` - заполнение данными и создание представлений;
- `normalization_3nf.md` - описание нормализации;
- `KafedraApp/KafedraApp.sln` - решение Visual Studio;
- `KafedraApp/KafedraApp/Data/Model1.edmx` - модель EDMX;
- `KafedraApp/KafedraApp/Data/DbReader.cs` - чтение данных через EDMX-контекст.

## Быстрый запуск на текущем ПК

1. Откройте SSMS и подключитесь к вашему SQL Server.
2. Выполните скрипты по порядку:
   - `database/01_create_db.sql`
   - `database/02_seed_data.sql`
3. Откройте `KafedraApp/KafedraApp.sln` в Visual Studio.
4. Проверьте `App.config`:
   - в `<connectionStrings>` должна быть строка `KafedraDBEntities3`;
   - `data source=...` должен совпадать с именем сервера из SSMS;
   - `initial catalog=KafedraDB`.
5. Запустите проект (`F5`).

Тестовый вход:
- Логин: `head`
- Пароль: `12345`

## Запуск на другом компьютере

1. Установите:
   - SQL Server (Express или Developer),
   - SQL Server Management Studio,
   - Visual Studio с workload `.NET desktop development`.
2. Скопируйте проект на новый ПК.
3. В SSMS выполните:
   - `database/01_create_db.sql`
   - `database/02_seed_data.sql`
4. Откройте `KafedraApp/KafedraApp/App.config`.
5. В строке `KafedraDBEntities3` поменяйте только:
   - `data source=ИМЯ_СЕРВЕРА` (значение берется из поля "Имя сервера" в SSMS);
   - при необходимости `initial catalog=...`, если имя БД изменено.
6. Сохраните `App.config`, откройте `KafedraApp.sln` и запустите (`F5`).

Примеры `data source`:
- `DESKTOP-ABC123` (default instance),
- `DESKTOP-ABC123\SQLEXPRESS` (именованный экземпляр Express),
- `(LocalDB)\MSSQLLocalDB` (LocalDB).

## Почему важно имя `KafedraDBEntities3`

В коде контекст создается как `new KafedraDBEntities3()`, поэтому строка подключения в `App.config` должна оставаться с именем `KafedraDBEntities3`.  
Если переименовать этот ключ, приложение не найдет строку подключения.

## Типичные ошибки и решение

- **Ошибка `server not found` / `SqlException`**  
  Неверный `data source`. Скопируйте имя сервера из SSMS один в один.

- **Ошибка авторизации Windows**  
  Запускайте Visual Studio под пользователем, у которого есть доступ к SQL Server, или настройте права в SQL.

- **Ошибка `Cannot open database "KafedraDB"`**  
  БД не создана. Повторно выполните `01_create_db.sql` и `02_seed_data.sql`.

## Функциональность приложения

- окно авторизации;
- сообщение при неверном логине/пароле;
- вкладка преподавателей (ФИО, категория, оклад, адрес);
- вкладка нагрузки (ФИО, предмет, цикл, часы).
