# Нормализация данных до 3НФ

Исходный файл импорта содержит повторяющиеся группы:
- `ФИО`, `Категория`, `Оклад`, `Адрес` повторяются у одного преподавателя в нескольких строках.
- `Название предмета` и `Цикл` повторяются в разных строках.
- В одной таблице одновременно хранятся сведения о преподавателях и учебной нагрузке.

## 1НФ
- Все поля атомарны (разделили ФИО на `Фамилия`, `Имя`, `Отчество`).
- Убрали пустые промежуточные строки из Excel (строки с инициалами объединены с предыдущей строкой преподавателя).

## 2НФ
- Для таблицы нагрузки использован искусственный ключ `TeachingLoadId`.
- Атрибуты преподавателя вынесены в отдельную таблицу `Teachers`.
- Атрибуты предмета и цикла вынесены в отдельные таблицы `Subjects`, `Cycles`.

## 3НФ
- В `Teachers` оставлены только атрибуты, полностью зависящие от преподавателя.
- Транзитивная зависимость `Teacher -> CategoryName` устранена через таблицу `Categories`.
- В `TeachingLoad` остаются только ключи на сущности и факт нагрузки (`Hours`).

## Итоговая схема
- `Categories(CategoryId, CategoryName)`
- `Cycles(CycleId, CycleCode)`
- `Subjects(SubjectId, SubjectName)`
- `Teachers(TeacherId, LastName, FirstName, MiddleName, CategoryId, Salary, AddressLine)`
- `TeachingLoad(TeachingLoadId, TeacherId, SubjectId, CycleId, Hours)`
- `AppUsers(AppUserId, LoginName, PasswordPlain, RoleName)`

Связи:
- `Teachers.CategoryId -> Categories.CategoryId`
- `TeachingLoad.TeacherId -> Teachers.TeacherId`
- `TeachingLoad.SubjectId -> Subjects.SubjectId`
- `TeachingLoad.CycleId -> Cycles.CycleId`

Ограничения целостности:
- `UNIQUE` на справочниках (`CategoryName`, `CycleCode`, `SubjectName`).
- `UNIQUE (LastName, FirstName, MiddleName)` для преподавателя.
- `UNIQUE (TeacherId, SubjectId, CycleId)` для недопущения дублей нагрузки.
