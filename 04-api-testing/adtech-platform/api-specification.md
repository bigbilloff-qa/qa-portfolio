
# REST API Specification — AdTech Platform

## 1. Общая информация

| Параметр | Значение |
|---|---|
| Проект | AdTech Platform |
| Версия API | v1 |
| Протокол | HTTP / HTTPS |
| Формат данных | JSON |
| Архитектурный стиль | REST |
| Авторизация | JWT Bearer Token |
| Статус документа | Draft |

## 2. Base URL

Локальное тестовое окружение:

http://localhost:8000/api/v1

После разработки стенда адрес может быть изменён.

## 3. HTTP-заголовки

| Header | Value | Назначение |
|---|---|---|
| Content-Type | application/json | Формат тела запроса |
| Accept | application/json | Формат ответа |
| Authorization | Bearer access_token | Авторизация |
| X-Correlation-ID | UUID | Трассировка запросов |
| Idempotency-Key | UUID | Защита от повторного выполнения операции |

Idempotency-Key обязателен для операций создания
кампаний и резервирования денежных средств.

## 4. HTTP Status Codes

| Code | Description |
|---|---|
| 200 | OK |
| 201 | Created |
| 204 | No Content |
| 400 | Bad Request |
| 401 | Unauthorized |
| 403 | Forbidden |
| 404 | Not Found |
| 409 | Conflict |
| 422 | Unprocessable Entity |
| 429 | Too Many Requests |
| 500 | Internal Server Error |
| 502 | Bad Gateway |
| 503 | Service Unavailable |
| 504 | Gateway Timeout |

## 5. Auth Service

### Список эндпоинтов

| Method | Endpoint | Назначение |
|---|---|---|
| POST | /auth/login | Авторизация |
| POST | /auth/refresh | Обновление Access Token |
| POST | /auth/logout | Завершение сессии |
| GET | /auth/me | Получение данных пользователя |

### POST /auth/login

Requirement: AUTH-001, AUTH-002

Request:

```json
{
  "email": "client@example.com",
  "password": "TestPassword123"
}
```

Response: 200 OK

```json
{
  "access_token": "demo_access_token",
  "refresh_token": "demo_refresh_token",
  "token_type": "bearer",
  "expires_in": 900
}
```

Негативные сценарии:

- Неверный пароль — 401.
- Несуществующий пользователь — 401.
- Отсутствие обязательного поля — 422.
- Некорректный формат email — 422.

## 6. Campaign Service

### Список эндпоинтов

| Method | Endpoint | Назначение |
|---|---|---|
| POST | /campaigns | Создание кампании |
| GET | /campaigns | Получение списка кампаний |
| GET | /campaigns/{id} | Получение кампании |
| PATCH | /campaigns/{id} | Редактирование кампании |
| POST | /campaigns/{id}/start | Запуск кампании |
| POST | /campaigns/{id}/stop | Остановка кампании |

### POST /campaigns

Requirement: CAM-001, CAM-006

Request:

```json
{
  "name": "Summer Campaign",
  "budget": "1000.00",
  "daily_limit": "100.00",
  "currency": "RUB"
}
```

Response: 201 Created

```json
{
  "id": 1001,
  "name": "Summer Campaign",
  "status": "draft",
  "budget": "1000.00",
  "daily_limit": "100.00",
  "currency": "RUB"
}
```

### Статусы рекламной кампании

- draft
- pending
- active
- stopped
- error

### Диаграмма переходов состояний

```mermaid
stateDiagram-v2
    [*] --> Draft
    Draft --> Pending
    Pending --> Active
    Pending --> Error
    Active --> Stopped
    Active --> Error
    Stopped --> Pending
    Error --> Pending
```

## 7. Budget Service

### Список эндпоинтов

| Method | Endpoint | Назначение |
|---|---|---|
| GET | /campaigns/{id}/budget | Получение бюджета |
| PUT | /campaigns/{id}/budget | Установка или изменение бюджета |
| PUT | /campaigns/{id}/daily-limit | Изменение дневного лимита |
| POST | /campaigns/{id}/budget/reserve | Резервирование средств |
| GET | /campaigns/{id}/budget/history | История изменений |

### PUT /campaigns/{id}/budget

Requirement: BUD-001, BUD-003, BUD-004,
BUD-005, BUD-008, BUD-009

Request:

```json
{
  "amount": "750.01",
  "currency": "RUB"
}
```

Response: 200 OK

```json
{
  "campaign_id": 1001,
  "amount": "750.01",
  "amount_minor": 75001,
  "currency": "RUB"
}
```

### Правила валидации

- Денежные значения передаются строкой.
- Допускается не более двух десятичных знаков.
- Отрицательные суммы не допускаются.
- В базе данных суммы хранятся в целых копейках.
- Некорректные значения отклоняются.
- При отклонении запроса данные не изменяются.

### Негативные тестовые данные

| Amount | Expected Status |
|---|---|
| "-0.01" | 422 |
| "0.001" | 422 |
| "100.999" | 422 |
| "abc" | 422 |
| "" | 422 |
| null | 422 |

### POST /campaigns/{id}/budget/reserve

Requirement: BUD-006, BUD-007, BUD-010

Request Header:

Idempotency-Key: reserve-test-001

Request:

```json
{
  "amount": "200.00",
  "currency": "RUB"
}
```

Response: 201 Created

```json
{
  "operation_id": "op-10001",
  "campaign_id": 1001,
  "reserved_amount": "200.00",
  "available_balance": "800.00",
  "status": "reserved"
}
```

Повторный запрос с тем же ключом и тем же
телом возвращает результат исходной операции
без повторного резервирования.

Повторное использование ключа с другим
телом запроса возвращает 409 Conflict.

## 8. Billing Service

| Method | Endpoint | Назначение |
|---|---|---|
| GET | /billing/balance | Получение баланса |
| GET | /billing/transactions | История операций |

### GET /billing/balance

Response: 200 OK

```json
{
  "account_id": 501,
  "available_balance": "800.00",
  "reserved_balance": "200.00",
  "currency": "RUB"
}
```

## 9. Reporting Service

| Method | Endpoint | Назначение |
|---|---|---|
| GET | /reports/campaigns/{id} | Статистика кампании |
| GET | /reports/campaigns/{id}/export | Экспорт CSV |

### GET /reports/campaigns/{id}

Response: 200 OK

```json
{
  "campaign_id": 1001,
  "impressions": 12500,
  "clicks": 350,
  "spent": "150.00",
  "remaining_budget": "850.00",
  "currency": "RUB"
}
```

### Query Parameters

- date_from — начало периода.
- date_to — окончание периода.
- format — формат экспорта.

Формат CSV используется для экспорта отчётности.

## 10. Notification Service

| Method | Endpoint | Назначение |
|---|---|---|
| GET | /notifications | Список уведомлений |
| PATCH | /notifications/{id}/read | Отметка о прочтении |

## 11. Integration Service — Mock API

Демонстрационная интеграция имитирует
внешнюю рекламную платформу.

| Method | Endpoint | Назначение |
|---|---|---|
| POST | /mock/campaigns | Создание внешней кампании |
| GET | /mock/campaigns/{id} | Получение внешней кампании |
| PATCH | /mock/campaigns/{id} | Обновление кампании |
| GET | /mock/campaigns/{id}/statistics | Получение статистики |

### Сценарии имитации

- Успешная обработка запроса.
- HTTP 400 Bad Request.
- HTTP 429 Too Many Requests.
- HTTP 500 Internal Server Error.
- HTTP 503 Service Unavailable.
- Timeout до выполнения операции.
- Timeout после выполнения операции.
- Повторная обработка запроса.
- Задержка ответа.

Mock API предназначен только для локального
тестового окружения.

## 12. Формат ошибок

Пример ответа при недостаточном балансе:

Response: 409 Conflict

```json
{
  "error": {
    "code": "INSUFFICIENT_BALANCE",
    "message": "Available balance is insufficient",
    "correlation_id": "demo-request-001"
  }
}
```

### Бизнес-коды ошибок

| Error Code | HTTP Status |
|---|---|
| INVALID_CREDENTIALS | 401 |
| TOKEN_EXPIRED | 401 |
| ACCESS_DENIED | 403 |
| CAMPAIGN_NOT_FOUND | 404 |
| INVALID_CAMPAIGN_STATUS | 409 |
| INSUFFICIENT_BALANCE | 409 |
| DAILY_LIMIT_EXCEEDED | 409 |
| IDEMPOTENCY_CONFLICT | 409 |
| INVALID_AMOUNT | 422 |
| INVALID_PRECISION | 422 |
| RATE_LIMIT_EXCEEDED | 429 |
| EXTERNAL_API_ERROR | 502 |
| SERVICE_UNAVAILABLE | 503 |
| EXTERNAL_API_TIMEOUT | 504 |

## 13. Асинхронные события RabbitMQ

| Event | Назначение |
|---|---|
| campaign.created | Создание кампании |
| campaign.status.updated | Изменение статуса |
| budget.updated | Изменение бюджета |
| budget.reserved | Резервирование средств |
| statistics.received | Получение статистики |
| notification.created | Создание уведомления |

Пример события:

```json
{
  "event_id": "event-10001",
  "event_type": "budget.updated",
  "correlation_id": "request-10001",
  "version": 2,
  "payload": {
    "campaign_id": 1001,
    "amount_minor": 75001,
    "currency": "RUB"
  }
}
```

Основные проверки:

- Уникальность идентификатора события.
- Повторная доставка сообщения.
- Обработка устаревшей версии события.
- Сохранение целостности данных.
- Отсутствие повторных финансовых операций.

## 14. Открытые вопросы

- Минимальный и максимальный бюджет.
- Допустимость нулевого бюджета.
- Срок действия Refresh Token.
- Срок хранения ключей идемпотентности.
- Ограничения частоты запросов.
- Количество Retry-попыток.
- Допустимое время синхронизации.
- Правила изменения активной кампании.
- Схема освобождения зарезервированных средств.


## 15. Business Logic Validation — Проверка бизнес-логики

### 15.1. Цель тестирования

Проверка API должна учитывать не только техническую
корректность запросов и ответов, но и соответствие
результатов операций бизнес-требованиям.

Успешный HTTP-статус не гарантирует корректное
выполнение бизнес-операции.

### 15.2. Критические бизнес-проверки

| ID | Проверка | Бизнес-ценность | Priority |
|---|---|---|---|
| BL-001 | Точность денежных расчётов до копейки | Предотвращение финансовых потерь | P1 |
| BL-002 | Отсутствие повторного резервирования средств | Защита денег клиента | P1 |
| BL-003 | Контроль дневного лимита | Предотвращение перерасхода | P1 |
| BL-004 | Проверка достаточности баланса | Предотвращение необеспеченных операций | P1 |
| BL-005 | Отсутствие дублирования кампаний | Предотвращение лишних расходов | P1 |
| BL-006 | Согласованность бюджета между сервисами | Достоверность финансовых данных | P1 |
| BL-007 | Отсутствие повторного зачисления платежей | Корректность финансового учёта | P1 |
| BL-008 | Изоляция данных клиентов | Защита конфиденциальной информации | P1 |
| BL-009 | Корректное восстановление после сбоя внешнего API | Непрерывность бизнес-процессов | P1 |
| BL-010 | Соответствие расходов данным отчётности | Достоверность аналитики | P1 |
| BL-011 | Уведомление при достижении 90% лимита | Своевременное информирование клиента | P2 |
| BL-012 | Сохранение пользовательской сессии | Непрерывность работы клиента | P2 |

### 15.3. Пример проверки финансовой операции

Endpoint:

POST /campaigns/{id}/budget/reserve

Предусловия:

- Доступный баланс: 1000.00 RUB.
- Зарезервированный баланс: 0.00 RUB.
- Дневной лимит: 500.00 RUB.
- Использованный дневной лимит: 0.00 RUB.

Сумма резервирования: 200.00 RUB.

Технические проверки:

- HTTP Status Code: 201.
- Content-Type: application/json.
- Соответствие ответа контракту API.
- Наличие идентификатора операции.
- Корректность типов данных.

Бизнес-проверки:

- Доступный баланс составляет 800.00 RUB.
- Зарезервированный баланс составляет 200.00 RUB.
- Использованный дневной лимит составляет 200.00 RUB.
- Остаток дневного лимита составляет 300.00 RUB.
- Создана только одна финансовая операция.
- Данные API соответствуют данным PostgreSQL.
- Повторный запрос с тем же ключом идемпотентности
  не изменяет баланс.
- Общая сумма доступных и зарезервированных
  средств остаётся равной 1000.00 RUB.

### 15.4. Проверка отклонённых операций

При отклонении финансовой операции необходимо
убедиться, что:

- Доступный баланс не изменился.
- Зарезервированные средства не изменились.
- Успешная финансовая операция не создана.
- Дневной лимит не изменился.
- Состояние рекламной кампании не повреждено.
- Ошибка зарегистрирована в логах.
- Пользователь получает корректную информацию
  о причине отказа.

### 15.5. Проверка сквозных бизнес-сценариев

- Авторизация → создание кампании → установка
  бюджета → резервирование → запуск кампании.

- Изменение бюджета → синхронизация с внешним
  API → обновление данных → проверка отчётности.

- Достижение 90% дневного лимита →
  формирование уведомления.

- Исчерпание бюджета → отклонение дальнейшего
  резервирования средств.

- Таймаут внешнего API → проверка результата
  операции → безопасный повторный запрос
  при необходимости.

### 15.6. Критерии успешной бизнес-проверки

- Финансовые данные остаются корректными.
- Бизнес-ограничения соблюдаются.
- Данные согласованы между компонентами.
- Повторные запросы не создают дубликаты.
- Ошибки не приводят к потере данных.
- Права доступа соблюдаются.
- Результат операции соответствует требованиям.

Все сценарии являются проектными проверками.
Фактические результаты будут зафиксированы
после выполнения тестов на демонстрационном стенде.

## 16. Связанные документы

- [Описание проекта](../../09-projects/adtech-platform/README.md)
- [Архитектура](../../09-projects/adtech-platform/architecture.md)
- [Требования](../../09-projects/adtech-platform/requirements.md)
- [Budget Service Checklist](../../01-checklists/adtech-platform/budget-service-checklist.md)
- [Budget Service Test Cases](../../02-test-cases/adtech-platform/budget-service-test-cases.md)
- [Bug Reports](../../03-bug-reports/adtech-platform/bug-reports.md)

---

Спецификация разработана специально для
демонстрационного QA-портфолио.

Эндпоинты, контракты, ответы и тестовые данные
являются проектными примерами.

Фактическая реализация API и результаты
тестирования пока не подтверждены.
