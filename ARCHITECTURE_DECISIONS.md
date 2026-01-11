# Decisiones de Arquitectura - MVP

## 🏗️ Arquitectura: Clean Architecture (Simplificada)

**Decisión**: Capas separadas pero sin sobreingeniería
**POR QUÉ**: 
- Escalable cuando crezca
- Testeable
- Mantenible
- Pero sin abstracciones innecesarias en MVP

---

## 📁 Estructura de Carpetas

```
lib/
├── main.dart
├── core/
│   ├── database/
│   │   ├── database_helper.dart      # Configuración SQLite
│   │   └── migrations/                # Migraciones futuras
│   └── constants/
│       └── app_constants.dart        # Constantes (colores, strings)
├── data/
│   ├── models/                        # Modelos de datos
│   │   ├── budget.dart
│   │   ├── expense.dart
│   │   └── product_price.dart
│   └── repositories/                  # Acceso a datos (local)
│       ├── budget_repository.dart
│       ├── expense_repository.dart
│       └── product_price_repository.dart
├── domain/                            # Lógica de negocio (simple en MVP)
│   └── services/
│       ├── budget_service.dart        # Cálculo de presupuesto restante
│       └── price_comparison_service.dart
└── presentation/
    ├── screens/
    │   ├── home_screen.dart
    │   ├── budget_setup_screen.dart
    │   ├── expenses_list_screen.dart
    │   ├── add_expense_screen.dart
    │   ├── prices_list_screen.dart
    │   ├── add_price_screen.dart
    │   └── product_comparison_screen.dart
    └── widgets/
        ├── budget_card.dart
        ├── expense_item.dart
        └── price_item.dart
```

**POR QUÉ esta estructura**:
- **Separación clara**: data, domain, presentation
- **Escalable**: Fácil agregar backend después (solo cambiar repositories)
- **Testeable**: Cada capa se testea independientemente
- **Simple**: Sin interfaces complejas, sin inyección de dependencias pesada

---

## 🛠️ Stack Tecnológico

### Core
- **Flutter**: Framework multiplataforma
- **SQLite**: Base de datos local (`sqflite` package)
- **Provider**: Gestión de estado (simple y suficiente para MVP)

**POR QUÉ Provider y no Bloc/Riverpod**:
- Provider es más simple para MVP
- Suficiente para el estado necesario
- Fácil migrar a Bloc/Riverpod después si crece

### Packages Principales
```yaml
dependencies:
  flutter:
    sdk: flutter
  sqflite: ^2.3.0          # SQLite
  path: ^1.8.3              # Para rutas de DB
  provider: ^6.1.1          # Estado
  intl: ^0.18.1             # Formateo de fechas/monedas
```

---

## 🎯 Principios de Diseño

### 1. **Single Responsibility**
Cada clase tiene una responsabilidad clara:
- Repository: Solo acceso a datos
- Service: Solo lógica de negocio
- Screen: Solo UI

### 2. **Dependency Inversion (Simplificada)**
- Screens dependen de Services
- Services dependen de Repositories
- Repositories dependen de Database

**NO usamos interfaces en MVP** (sobreingeniería), pero la estructura permite agregarlas después.

### 3. **DRY pero sin obsesión**
- Reutilizar widgets comunes
- Pero no crear abstracciones "por si acaso"

---

## 🔄 Flujo de Datos

```
User Action (Screen)
    ↓
Service (Domain Logic)
    ↓
Repository (Data Access)
    ↓
Database (SQLite)
    ↓
Repository (Transform to Model)
    ↓
Service (Business Logic)
    ↓
Screen (Update UI via Provider)
```

**Ejemplo**: Usuario agrega un gasto
1. `AddExpenseScreen` captura input
2. Llama a `ExpenseService.addExpense()`
3. Service valida (monto > 0, etc.)
4. Service llama a `ExpenseRepository.insert()`
5. Repository inserta en SQLite
6. Repository retorna `Expense` model
7. Service actualiza estado (Provider)
8. Screen se actualiza automáticamente

---

## 🧪 Testing Strategy (Futuro)

**MVP**: Sin tests automatizados
**POR QUÉ**: Validación manual es suficiente para MVP

**Post-MVP**: 
- Unit tests en Services
- Integration tests en Repositories
- Widget tests en componentes críticos

---

## 🚀 Migración a Backend (Futuro)

**Estrategia**: Repository Pattern permite cambio transparente

1. Crear `RemoteRepository` que implementa misma interfaz
2. Agregar `SyncService` que sincroniza local ↔ remoto
3. Cambiar inyección de dependencias
4. UI no cambia

**POR QUÉ funciona**: La arquitectura ya está preparada.

---

## ✅ Checklist de Arquitectura

- ✅ Separación de responsabilidades
- ✅ Fácil de testear (cuando sea necesario)
- ✅ Escalable a backend
- ✅ Simple para MVP
- ✅ Mantenible
- ✅ Sin sobreingeniería

