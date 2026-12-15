Практика ПМ.05

Вариант 19

Сделал приложение для учета заказов на производство мебели.
Можно создавать заказы, рассчитывать стоимость, менять статус
заказов и управлять пользователями.

Для запуска нужен Docker Desktop и .NET SDK 10.
MySQL отдельно устанавливать не нужно.

Первый запуск

Открываем Docker Desktop, заходим в папку проекта
и выполняем команды в PowerShell

    docker compose up -d --wait
    dotnet restore
    dotnet run -- --init
    dotnet run

Открываем в браузере http://127.0.0.1:5055

Для повторного запуска

    docker compose up -d --wait
    dotnet run

Логины и пароли

    admin / Admin-05!
    student / Student-05!

Для запуска тестов останавливаем приложение через Ctrl+C

    dotnet run --project tests/Verifier.csproj

Материалы считаются в штуках и тысячах штук.
Стоимость работы считается по часам.

Исходные данные лежат в dataset.json и customers.json

Диаграмма базы данных в ER.pdf

Тесты в папке tests

Логи в папке logs

Результаты проверок в checks.md
