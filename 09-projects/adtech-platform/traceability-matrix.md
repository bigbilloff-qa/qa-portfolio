
# RTM — Requirements Traceability Matrix

## 1. Общая информация

| Параметр | Значение |
|---|---|
| Проект | AdTech Platform |
| Версия документа | 1.0 |
| Автор | QA Engineer |
| Статус документа | Draft |
| Статус выполнения тестов | Not Run |

## 2. Назначение документа

Матрица трассируемости обеспечивает связь между
требованиями, тестовыми проверками, рисками
и зарегистрированными дефектами.

Основные цели:

- Контроль покрытия требований.
- Выявление пропущенных сценариев.
- Контроль покрытия критических бизнес-рисков.
- Анализ влияния изменений.
- Планирование регрессионного тестирования.
- Оценка готовности продукта к релизу.

## 3. Авторизация — AUTH

| Requirement | Regression | Risk | Bug | Status |
|---|---|---|---|---|
| AUTH-001 | REG-001 | — | — | Not Run |
| AUTH-002 | REG-002 | — | — | Not Run |
| AUTH-003 | REG-004 | RISK-005 | — | Not Run |
| AUTH-004 | REG-003, REG-058 | RISK-011 | BUG-004 | Not Run |
| AUTH-005 | REG-006 | — | — | Not Run |

## 4. Управление кампаниями — CAM

| Requirement | Regression | Risk | Bug | Status |
|---|---|---|---|---|
| CAM-001 | REG-007 | — | — | Not Run |
| CAM-002 | REG-008 | — | — | Not Run |
| CAM-003 | REG-009 | RISK-004 | — | Not Run |
| CAM-004 | REG-010 | RISK-015 | — | Not Run |
| CAM-005 | REG-011 | RISK-015 | — | Not Run |
| CAM-006 | REG-012, REG-056 | RISK-002 | BUG-002 | Not Run |

## 5. Управление бюджетами — BUD

| Requirement | Checklist | Test Case | Regression | Risk | Bug |
|---|---|---|---|---|---|
| BUD-001 | CL-BUD-001, 005, 006 | TC-BUD-001 | REG-013 | — | — |
| BUD-002 | CL-BUD-024 | — | REG-014 | RISK-004 | — |
| BUD-003 | CL-BUD-007, 008 | TC-BUD-002 | REG-015 | RISK-001 | — |
| BUD-004 | CL-BUD-015–023, 036, 037 | TC-BUD-004, 009 | REG-016, 045, 055 | RISK-001 | BUG-001 |
| BUD-005 | CL-BUD-009, 010 | TC-BUD-003 | REG-017 | RISK-001 | — |
| BUD-006 | CL-BUD-029–031, 034 | TC-BUD-006, 008 | REG-018 | RISK-003 | — |
| BUD-007 | CL-BUD-025–028 | TC-BUD-005 | REG-019 | RISK-004 | — |
| BUD-008 | CL-BUD-002–004, 038 | TC-BUD-009 | REG-020, 046, 057 | RISK-006, 012 | BUG-003 |
| BUD-009 | CL-BUD-044–046 | — | REG-021 | — | — |
| BUD-010 | CL-BUD-033, 042 | TC-BUD-007, 010 | REG-022 | RISK-003 | — |

Все проверки имеют статус Not Run.

## 6. Внешние интеграции — INT

| Requirement | Regression | Risk | Bug | Status |
|---|---|---|---|---|
| INT-001 | REG-023 | RISK-006 | BUG-003 | Not Run |
| INT-002 | REG-024 | RISK-015 | — | Not Run |
| INT-003 | REG-025 | RISK-009, 010 | — | Not Run |
| INT-004 | REG-026, REG-056 | RISK-002, 010 | BUG-002 | Not Run |
| INT-005 | REG-027 | RISK-002 | BUG-002 | Not Run |
| INT-006 | REG-028 | RISK-009 | — | Not Run |
| INT-007 | REG-029 | — | — | Not Run |

## 7. Отчётность — REP

| Requirement | Regression | Risk | Status |
|---|---|---|---|
| REP-001 | REG-035 | — | Not Run |
| REP-002 | REG-036 | RISK-001 | Not Run |
| REP-003 | REG-037 | — | Not Run |
| REP-004 | REG-038 | RISK-016 | Not Run |
| REP-005 | REG-039 | RISK-013 | Not Run |

## 8. Платежи и баланс — BIL

| Requirement | Regression | Risk | Status |
|---|---|---|---|
| BIL-001 | REG-030 | — | Not Run |
| BIL-002 | REG-031 | RISK-003 | Not Run |
| BIL-003 | REG-032 | RISK-007 | Not Run |
| BIL-004 | REG-033 | — | Not Run |
| BIL-005 | REG-034 | RISK-003 | Not Run |

## 9. Уведомления — NOT

| Requirement | Checklist | Regression | Risk | Status |
|---|---|---|---|---|
| NOT-001 | CL-BUD-048 | REG-040 | RISK-014 | Not Run |
| NOT-002 | CL-BUD-049 | REG-041 | RISK-014 | Not Run |
| NOT-003 | — | REG-042 | — | Not Run |
| NOT-004 | CL-BUD-050 | REG-043 | — | Not Run |

## 10. Нефункциональные требования — NFR

| Requirement | Regression | Risk | Status |
|---|---|---|---|
| NFR-001 | REG-049 | RISK-005 | Not Run |
| NFR-002 | REG-050 | — | Not Run |
| NFR-003 | REG-005 | RISK-005 | Not Run |
| NFR-004 | REG-051 | — | Not Run |
| NFR-005 | REG-047 | RISK-008, 009 | Not Run |
| NFR-006 | REG-048 | — | Not Run |
| NFR-007 | REG-044 | RISK-003, 008 | Not Run |
| NFR-008 | REG-052–054 | — | Not Run |

## 11. Покрытие требований

| Module | Requirements | Linked Requirements |
|---|---:|---:|
| Auth | 5 | 5 |
| Campaign | 6 | 6 |
| Budget | 10 | 10 |
| Integration | 7 | 7 |
| Reporting | 5 | 5 |
| Billing | 5 | 5 |
| Notification | 4 | 4 |
| Non-functional | 8 | 8 |
| Total | 50 | 50 |

Requirements Coverage =
Linked Requirements / Total Requirements × 100%

Предварительное покрытие требований
запланированными проверками: 100%.

Наличие связанной проверки не гарантирует
полноту тестового покрытия требования.

## 12. Покрытие выполненными проверками

| Метрика | Значение |
|---|---:|
| Всего требований | 50 |
| Требований со связанными проверками | 50 |
| Требований с выполненными проверками | 0 |
| Design Coverage | 100% |
| Execution Coverage | 0% |

Фактическое тестирование ещё не проводилось.

## 13. Связь критических рисков с проверками

| Risk | Checklist | Test Case | Regression |
|---|---|---|---|
| RISK-001 | CL-BUD-015–023 | TC-BUD-004 | REG-016, 055 |
| RISK-002 | — | Требуется разработка | REG-012, 027, 056 |
| RISK-003 | CL-BUD-033, 034, 041, 042 | TC-BUD-007, 008, 010 | REG-022, 044 |
| RISK-004 | CL-BUD-025–028 | TC-BUD-005 | REG-019 |
| RISK-005 | — | Требуется разработка | REG-004, 005, 049 |
| RISK-006 | CL-BUD-035–038 | TC-BUD-009 | REG-045, 046, 057 |

## 14. Анализ неполного покрытия (Gap Analysis)

На текущем этапе выявлены следующие направления
для расширения тестовой документации:

- Подробные тест-кейсы авторизации и JWT.
- Проверка пользовательских ролей.
- Проверка изоляции данных клиентов.
- Проверка повторного создания рекламных кампаний.
- Проверка обработки таймаутов внешнего API.
- Проверка повторного зачисления платежей.
- Проверка асинхронных событий.
- Проверка формирования отчётности.
- Проверка отправки уведомлений.
- Расширение негативных API-сценариев.

Также необходимо согласовать открытые вопросы
из документа Requirements.

Наличие регрессионной проверки не заменяет
детальное покрытие позитивных, негативных,
граничных и альтернативных сценариев.

## 15. Анализ влияния изменений

При изменении требования необходимо:

1. Найти его идентификатор в RTM.
2. Определить связанные тестовые проверки.
3. Определить связанные бизнес-риски.
4. Проверить актуальность тестовых данных.
5. Обновить тестовую документацию.
6. Определить необходимый объём регресса.
7. Выполнить проверки.
8. Актуализировать результаты.

## 16. Вывод. Бизнес-ценность матрицы трассируемости

Матрица трассируемости позволяет контролировать,
что важные для бизнеса требования не остаются
без тестовых проверок.

Для бизнеса это означает:

- Снижение риска пропуска критических дефектов.
- Контроль качества финансовых операций.
- Прозрачность процесса тестирования.
- Обоснованную приоритизацию проверок.
- Оптимизацию затрат на регрессионное тестирование.
- Возможность оценивать риски перед релизом.
- Контроль соответствия продукта требованиям.

Матрица помогает принимать обоснованные решения
о готовности продукта к выпуску на основании
фактических результатов тестирования.

## 17. Связанные документы

- [Описание проекта](README.md)
- [Архитектура](architecture.md)
- [Требования](requirements.md)
- [Стратегия тестирования](test-strategy.md)
- [План тестирования](test-plan.md)
- [Анализ рисков](risk-analysis.md)
- [Budget Service Checklist](../../01-checklists/adtech-platform/budget-service-checklist.md)
- [Budget Service Test Cases](../../02-test-cases/adtech-platform/budget-service-test-cases.md)
- [Bug Reports](../../03-bug-reports/adtech-platform/bug-reports.md)
- [REST API Specification](../../04-api-testing/adtech-platform/api-specification.md)
- [Postman Collection](../../04-api-testing/adtech-platform/adtech.postman_collection.json)
- [SQL Validation](../../05-sql/adtech-platform/database-validation.sql)
- [Regression Checklist](../../01-checklists/adtech-platform/regression-checklist.md)

---

Документ разработан специально для демонстрационного
QA-портфолио. Покрытие отражает запланированные,
а не фактически выполненные проверки.
