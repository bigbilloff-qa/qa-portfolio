
-- =====================================================
-- Project: AdTech Platform
-- File: database-validation.sql
-- Database: PostgreSQL
-- Author: QA Engineer
-- Version: 1.0
-- Execution status: Not Run
-- =====================================================

-- Запросы разработаны для демонстрационного проекта.
-- Названия таблиц и полей являются проектными.
-- Все запросы предназначены для чтения данных.

-- Предполагаемая структура базы данных:
--
-- users:
-- id, email, role
--
-- campaigns:
-- id, user_id, external_id, name, status
--
-- budgets:
-- campaign_id, amount_minor, daily_limit_minor,
-- used_today_minor
--
-- accounts:
-- id, user_id, available_balance_minor,
-- reserved_balance_minor
--
-- transactions:
-- id, account_id, campaign_id, operation_id,
-- idempotency_key, amount_minor, type,
-- status, created_at
--
-- budget_history:
-- id, campaign_id, old_amount_minor,
-- new_amount_minor, created_at
--
-- processed_events:
-- id, event_id, processed_at


-- =====================================================
-- 01. Получение списка рекламных кампаний
-- =====================================================

SELECT
    id,
    name,
    status,
    user_id
FROM campaigns
ORDER BY id;


-- =====================================================
-- 02. Проверка бюджета конкретной кампании
-- Requirement: BUD-001, BUD-004
-- =====================================================

SELECT
    campaign_id,
    amount_minor,
    amount_minor / 100.0 AS budget_rub,
    daily_limit_minor / 100.0 AS daily_limit_rub
FROM budgets
WHERE campaign_id = 1001;


-- =====================================================
-- 03. Проверка точности денежных значений
-- Requirement: BUD-004
-- Risk: RISK-001
--
-- Предусловие: установлен бюджет 99.99 RUB.
-- Ожидается: 9999 копеек.
-- =====================================================

SELECT
    campaign_id,
    amount_minor,
    CASE
        WHEN amount_minor = 9999 THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_result
FROM budgets
WHERE campaign_id = 1001;


-- =====================================================
-- 04. Поиск отрицательных бюджетов
-- Requirement: BUD-003
-- Expected: 0 rows
-- =====================================================

SELECT *
FROM budgets
WHERE amount_minor < 0
   OR daily_limit_minor < 0
   OR used_today_minor < 0;


-- =====================================================
-- 05. Проверка превышения дневного лимита
-- Requirement: BUD-007
-- Risk: RISK-004
-- Expected: 0 rows
-- =====================================================

SELECT
    campaign_id,
    daily_limit_minor,
    used_today_minor,
    used_today_minor - daily_limit_minor AS excess_minor
FROM budgets
WHERE used_today_minor > daily_limit_minor;


-- =====================================================
-- 06. Проверка отрицательного баланса
-- Requirement: BUD-006, BIL-005
-- Expected: 0 rows
-- =====================================================

SELECT
    id,
    user_id,
    available_balance_minor,
    reserved_balance_minor
FROM accounts
WHERE available_balance_minor < 0
   OR reserved_balance_minor < 0;


-- =====================================================
-- 07. Поиск дубликатов рекламных кампаний
-- Requirement: CAM-006
-- Risk: RISK-002
-- Expected: 0 rows
-- =====================================================

SELECT
    external_id,
    COUNT(*) AS duplicate_count
FROM campaigns
WHERE external_id IS NOT NULL
GROUP BY external_id
HAVING COUNT(*) > 1;


-- =====================================================
-- 08. Поиск повторных финансовых операций
-- Requirement: BUD-010, BIL-003
-- Risk: RISK-003, RISK-007
-- Expected: 0 rows
-- =====================================================

SELECT
    account_id,
    operation_id,
    COUNT(*) AS operation_count
FROM transactions
WHERE status = 'success'
GROUP BY account_id, operation_id
HAVING COUNT(*) > 1;


-- =====================================================
-- 09. Проверка идемпотентности резервирования
-- Requirement: BUD-010
-- Expected: 0 rows
-- =====================================================

SELECT
    account_id,
    campaign_id,
    idempotency_key,
    COUNT(*) AS duplicate_count,
    SUM(amount_minor) AS total_reserved_minor
FROM transactions
WHERE type = 'reserve'
  AND status = 'success'
  AND idempotency_key IS NOT NULL
GROUP BY
    account_id,
    campaign_id,
    idempotency_key
HAVING COUNT(*) > 1;


-- =====================================================
-- 10. Проверка сохранения общей суммы средств
-- Requirement: BUD-006, BUD-010
--
-- Предусловия:
-- Начальный баланс: 1000.00 RUB.
-- Резервирование: 200.00 RUB.
-- Другие финансовые операции отсутствуют.
--
-- Expected:
-- Available: 80000
-- Reserved: 20000
-- Total: 100000
-- =====================================================

SELECT
    id,
    available_balance_minor,
    reserved_balance_minor,
    available_balance_minor
        + reserved_balance_minor AS total_minor,
    CASE
        WHEN available_balance_minor = 80000
         AND reserved_balance_minor = 20000
        THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_result
FROM accounts
WHERE id = 501;


-- =====================================================
-- 11. Поиск бюджетов без рекламной кампании
-- Проверка ссылочной целостности
-- Expected: 0 rows
-- =====================================================

SELECT
    b.campaign_id,
    b.amount_minor
FROM budgets b
LEFT JOIN campaigns c
    ON b.campaign_id = c.id
WHERE c.id IS NULL;


-- =====================================================
-- 12. Поиск кампаний без владельца
-- Expected: 0 rows
-- =====================================================

SELECT
    c.id,
    c.name,
    c.user_id
FROM campaigns c
LEFT JOIN users u
    ON c.user_id = u.id
WHERE u.id IS NULL;


-- =====================================================
-- 13. Проверка обязательных финансовых полей
-- Expected: 0 rows
-- =====================================================

SELECT *
FROM budgets
WHERE campaign_id IS NULL
   OR amount_minor IS NULL
   OR daily_limit_minor IS NULL
   OR used_today_minor IS NULL;


-- =====================================================
-- 14. Получение истории изменения бюджета
-- Requirement: BUD-009
-- =====================================================

SELECT
    campaign_id,
    old_amount_minor / 100.0 AS old_budget_rub,
    new_amount_minor / 100.0 AS new_budget_rub,
    created_at
FROM budget_history
WHERE campaign_id = 1001
ORDER BY created_at DESC, id DESC;


-- =====================================================
-- 15. Сравнение текущего бюджета
-- с последним сохранённым изменением
-- Requirement: BUD-009
-- Expected: 0 rows
-- =====================================================

WITH latest_history AS (
    SELECT DISTINCT ON (campaign_id)
        campaign_id,
        new_amount_minor
    FROM budget_history
    ORDER BY campaign_id, created_at DESC, id DESC
)
SELECT
    b.campaign_id,
    b.amount_minor AS current_budget,
    h.new_amount_minor AS latest_history_budget
FROM budgets b
JOIN latest_history h
    ON b.campaign_id = h.campaign_id
WHERE b.amount_minor <> h.new_amount_minor;


-- =====================================================
-- 16. Проверка повторной обработки событий
-- Requirement: NFR-007
-- Risk: RISK-008
-- Expected: 0 rows
-- =====================================================

SELECT
    event_id,
    COUNT(*) AS processed_count
FROM processed_events
GROUP BY event_id
HAVING COUNT(*) > 1;


-- =====================================================
-- 17. Поиск транзакций без существующего аккаунта
-- Expected: 0 rows
-- =====================================================

SELECT
    t.id,
    t.account_id,
    t.operation_id
FROM transactions t
LEFT JOIN accounts a
    ON t.account_id = a.id
WHERE a.id IS NULL;


-- =====================================================
-- 18. Сводка финансовых операций по статусам
-- =====================================================

SELECT
    type,
    status,
    COUNT(*) AS transaction_count,
    SUM(amount_minor) / 100.0 AS total_rub
FROM transactions
GROUP BY type, status
ORDER BY type, status;


-- =====================================================
-- 19. Проверка принадлежности финансовой операции
-- владельцу рекламной кампании
-- Requirement: AUTH-003, NFR-003
-- Expected: 0 rows
-- =====================================================

SELECT
    t.id AS transaction_id,
    c.id AS campaign_id,
    c.user_id AS campaign_owner,
    a.user_id AS account_owner
FROM transactions t
JOIN campaigns c
    ON t.campaign_id = c.id
JOIN accounts a
    ON t.account_id = a.id
WHERE c.user_id <> a.user_id;


-- =====================================================
-- 20. Поиск некорректных статусов кампаний
-- Requirement: CAM-005
-- Expected: 0 rows
-- =====================================================

SELECT
    id,
    name,
    status
FROM campaigns
WHERE status NOT IN (
    'draft',
    'pending',
    'active',
    'stopped',
    'error'
)
OR status IS NULL;


-- =====================================================
-- BUSINESS VALUE
-- =====================================================
--
-- Тестирование базы данных позволяет:
--
-- 1. Предотвращать финансовые потери.
-- 2. Выявлять повторные финансовые операции.
-- 3. Контролировать точность денежных расчётов.
-- 4. Предотвращать превышение рекламных бюджетов.
-- 5. Обеспечивать целостность данных.
-- 6. Проверять корректность финансового учёта.
-- 7. Защищать данные клиентов.
-- 8. Повышать достоверность отчётности.
--
-- Корректное отображение данных в интерфейсе
-- и успешный ответ API не гарантируют корректность
-- сохранённых данных в базе.
--
-- QA Engineer должен проверять результат
-- бизнес-операции на всех доступных уровнях:
-- UI -> API -> Database.
--
-- Execution status: Not Run.
-- Запросы требуют проверки на рабочем стенде.
-- =====================================================
