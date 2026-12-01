
# AdTech Platform — QA Case Study

![Project](https://img.shields.io/badge/Project-AdTech-blue)
![Testing](https://img.shields.io/badge/Testing-Manual_QA-green)
![Architecture](https://img.shields.io/badge/Architecture-Microservices-orange)
![API](https://img.shields.io/badge/API-REST-blue)
![Database](https://img.shields.io/badge/Database-PostgreSQL-blue)
![Status](https://img.shields.io/badge/Status-In_Progress-yellow)

## 1. Описание проекта

AdTech Platform — демонстрационная платформа
управления интернет-рекламой, рекламными кампаниями,
финансами и аналитикой.

Основной акцент проекта сделан на тестировании
финансовой бизнес-логики, REST API,
микросервисных интеграций и целостности данных.

Проект разработан специально для QA-портфолио.
Все данные, требования и архитектурные решения
являются демонстрационными.

## 2. Бизнес-цели продукта

- Централизованное управление рекламными кампаниями.
- Контроль рекламных бюджетов и дневных лимитов.
- Предотвращение финансового перерасхода.
- Обеспечение точности денежных расчётов.
- Стабильная интеграция с внешними рекламными системами.
- Формирование достоверной статистики и отчётности.
- Снижение операционных и финансовых рисков.

## 3. Архитектура и технологический стек

| Категория | Технологии |
|---|---|
| Architecture | Microservices, Event-driven |
| API | REST, JSON, JWT |
| Database | PostgreSQL |
| Cache | Redis |
| Message Broker | RabbitMQ |
| Containerization | Docker |
| Orchestration | Kubernetes |
| CI/CD | GitLab CI/CD |
| Logging | Kibana |
| API Testing | Postman, Swagger |
| Database Testing | DBeaver, SQL |
| Web Testing | Chrome DevTools |
| Test Management | TestRail |
| Bug Tracking | Jira |
| Documentation | Confluence |
| Test Reporting | Allure |
| Version Control | Git, GitHub |

Стек описывает концептуальную архитектуру
и предполагаемые инструменты тестирования.
Не все компоненты реализованы на текущем этапе.

## 4. Проектная документация

| Документ | Описание |
|---|---|
| [Architecture](architecture.md) | Архитектура и взаимодействие микросервисов |
| [Requirements](requirements.md) | Функциональные и нефункциональные требования |
| [Test Strategy](test-strategy.md) | Стратегия тестирования |
| [Test Plan](test-plan.md) | План тестирования |
| [Risk Analysis](risk-analysis.md) | Анализ продуктовых и проектных рисков |
| [RTM](traceability-matrix.md) | Матрица трассируемости требований |

## 5. Тестовая документация

| Артефакт | Описание |
|---|---|
| [Budget Service Checklist](../../01-checklists/adtech-platform/budget-service-checklist.md) | 50 проверок бюджетирования |
| [Budget Service Test Cases](../../02-test-cases/adtech-platform/budget-service-test-cases.md) | 10 подробных тест-кейсов |
| [Bug Reports](../../03-bug-reports/adtech-platform/bug-reports.md) | 4 моделируемых дефекта |
| [REST API Specification](../../04-api-testing/adtech-platform/api-specification.md) | Спецификация REST API |
| [Postman Collection](../../04-api-testing/adtech-platform/adtech.postman_collection.json) | API-запросы и автоматические проверки |
| [SQL Validation](../../05-sql/adtech-platform/database-validation.sql) | 20 SQL-запросов для проверки данных |
| [Regression Checklist](../../01-checklists/adtech-platform/regression-checklist.md) | 58 регрессионных проверок |

## 6. Основные показатели проекта

| Метрика | Значение |
|---|---:|
| Функциональные требования | 42 |
| Нефункциональные требования | 8 |
| Продуктовые риски | 18 |
| Проверки Budget Service | 50 |
| Подробные тест-кейсы | 10 |
| Демонстрационные баг-репорты | 4 |
| REST API Endpoints | 25 |
| Postman Requests | 7 |
| SQL Queries | 20 |
| Regression Checks | 58 |
| Requirements Traceability | 100% |
| Execution Coverage | 0% |

Requirements Traceability отражает наличие
связанных проверок для каждого требования,
а не полноту покрытия всех возможных сценариев.

Количество проверок в разных документах
может пересекаться.

## 7. Демонстрируемые навыки

### Manual Testing

- Анализ требований.
- Планирование тестирования.
- Функциональное тестирование.
- Регрессионное тестирование.
- Исследовательское тестирование.
- Риск-ориентированное тестирование.

### Test Design

- Equivalence Partitioning.
- Boundary Value Analysis.
- Decision Table Testing.
- State Transition Testing.
- Error Guessing.
- Use Case Testing.

### API Testing

- Проверка REST API.
- Валидация контрактов.
- Позитивные и негативные сценарии.
- Проверка авторизации.
- Проверка финансовой бизнес-логики.
- Проверка идемпотентности.
- Обработка ошибок и таймаутов.

### Database Testing

- Проверка целостности данных.
- Поиск дубликатов.
- Проверка денежных расчётов.
- Проверка связей между таблицами.
- Проверка согласованности финансовых операций.

### Integration Testing

- Взаимодействие микросервисов.
- Асинхронная обработка событий.
- Retry-механизмы.
- Проверка консистентности данных.
- Проверка конкурентных операций.
- Моделирование ошибок внешних интеграций.

## 8. Ключевые бизнес-риски

| Риск | Потенциальное влияние |
|---|---|
| Потеря денежной точности | Финансовые расхождения |
| Дублирование кампаний | Дополнительные расходы клиента |
| Повторное резервирование | Некорректный доступный баланс |
| Превышение лимита | Финансовые потери |
| Рассинхронизация данных | Некорректные бизнес-решения |
| Ошибки авторизации | Нарушение конфиденциальности |
| Потеря событий | Нарушение бизнес-процессов |

## 9. Roadmap

- [x] Описание проекта
- [x] Концептуальная архитектура
- [x] Анализ требований
- [x] Test Strategy
- [x] Test Plan
- [x] Risk Analysis
- [x] Checklists
- [x] Test Cases
- [x] Демонстрационные Bug Reports
- [x] REST API Specification
- [x] Postman Collection
- [x] SQL Queries
- [x] Regression Checklist
- [x] Requirements Traceability Matrix
- [ ] Разработка тестового стенда
- [ ] Выполнение функционального тестирования
- [ ] Выполнение API-тестирования
- [ ] Проверка базы данных
- [ ] Воспроизведение дефектов
- [ ] Test Summary Report
- [ ] Автоматизация тестирования на Python
- [ ] Применение AI-агентов

## 10. Бизнес-ценность тестирования

Основная задача QA Engineer заключается
не только в поиске технических дефектов,
но и в защите бизнес-процессов продукта.

Особое внимание в данном проекте уделяется:

- Защите финансовых интересов клиентов.
- Предотвращению денежных потерь.
- Стабильности рекламных кампаний.
- Корректности финансовых операций.
- Достоверности аналитики.
- Снижению количества инцидентов после релиза.
- Сохранению доверия клиентов к продукту.

Качество продукта оценивается не только
работоспособностью отдельных компонентов,
но и корректностью бизнес-процессов в целом.

## 11. Текущий статус

Проект находится в процессе развития.

Тестовая документация подготовлена.
Тестовый стенд находится на этапе планирования.

Фактические результаты проверок,
подтверждённые дефекты, скриншоты и отчёты
будут опубликованы после выполнения тестирования.

---

[Все проекты](../README.md) |
[Главная страница портфолио](../../README.md)
