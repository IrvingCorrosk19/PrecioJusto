# Modelo de Datos - MVP

## 🗄️ Arquitectura de Datos

**Decisión**: SQLite local (sin backend en MVP)
**POR QUÉ**: 
- Funciona offline (crítico en Panamá donde puede haber problemas de conectividad)
- Rápido de implementar
- Escalable: cuando crezca, migramos a backend sin cambiar la lógica de negocio
- Sin costos de infraestructura en MVP

---

## 📋 Esquema de Base de Datos

### Tabla: `budgets`
**Propósito**: Almacenar el presupuesto mensual del usuario

| Campo | Tipo | Descripción | Restricciones |
|-------|------|-------------|---------------|
| `id` | INTEGER | Primary Key, Auto-increment | NOT NULL, UNIQUE |
| `month` | INTEGER | Mes (1-12) | NOT NULL |
| `year` | INTEGER | Año (ej: 2024) | NOT NULL |
| `amount` | REAL | Monto del presupuesto en PAB | NOT NULL, > 0 |
| `created_at` | TEXT | Timestamp ISO 8601 | NOT NULL |
| `updated_at` | TEXT | Timestamp ISO 8601 | NOT NULL |

**Índices**:
- UNIQUE(month, year) - Solo un presupuesto por mes/año

**POR QUÉ esta estructura**:
- Separar mes/año permite consultas simples
- Timestamps para auditoría futura
- Solo un presupuesto activo por mes (simplicidad)

---

### Tabla: `expenses`
**Propósito**: Registrar gastos del usuario

| Campo | Tipo | Descripción | Restricciones |
|-------|------|-------------|---------------|
| `id` | INTEGER | Primary Key, Auto-increment | NOT NULL, UNIQUE |
| `amount` | REAL | Monto gastado en PAB | NOT NULL, > 0 |
| `description` | TEXT | Descripción breve | NOT NULL, max 200 chars |
| `type` | TEXT | Tipo: "supermarket" o "other" | NOT NULL |
| `date` | TEXT | Fecha ISO 8601 (YYYY-MM-DD) | NOT NULL |
| `created_at` | TEXT | Timestamp ISO 8601 | NOT NULL |

**Índices**:
- INDEX(date) - Para filtrar por mes rápidamente
- INDEX(type) - Para filtrar por tipo

**POR QUÉ esta estructura**:
- `date` como TEXT (ISO 8601) es más flexible que DATE en SQLite
- `type` como TEXT permite agregar tipos fácilmente después
- Sin categorías complejas en MVP (simplicidad)

---

### Tabla: `product_prices`
**Propósito**: Almacenar precios de productos registrados por el usuario

| Campo | Tipo | Descripción | Restricciones |
|-------|------|-------------|---------------|
| `id` | INTEGER | Primary Key, Auto-increment | NOT NULL, UNIQUE |
| `product_name` | TEXT | Nombre del producto | NOT NULL, max 200 chars |
| `price` | REAL | Precio en PAB | NOT NULL, > 0 |
| `supermarket` | TEXT | Nombre del supermercado | NOT NULL, max 100 chars |
| `location` | TEXT | Ubicación/barrio | NOT NULL, max 100 chars |
| `date` | TEXT | Fecha de registro (YYYY-MM-DD) | NOT NULL |
| `created_at` | TEXT | Timestamp ISO 8601 | NOT NULL |

**Índices**:
- INDEX(product_name) - Para búsquedas rápidas
- INDEX(price) - Para ordenar por precio
- INDEX(date) - Para filtrar por fecha

**POR QUÉ esta estructura**:
- `product_name` sin normalización (texto libre) = simplicidad
- `supermarket` y `location` como texto libre = flexibilidad
- `date` permite saber cuándo se registró (precios pueden cambiar)

---

## 🔄 Relaciones

**NO hay Foreign Keys en MVP**
**POR QUÉ**: 
- Simplicidad máxima
- SQLite las soporta pero no son críticas para MVP
- Cuando migremos a backend, las agregamos

---

## 📐 Diagrama Conceptual

```
┌─────────────┐
│  budgets    │  (1 presupuesto por mes/año)
└─────────────┘

┌─────────────┐
│  expenses   │  (muchos gastos, sin relación FK)
└─────────────┘

┌─────────────┐
│product_prices│ (muchos precios, sin relación FK)
└─────────────┘
```

**Relaciones implícitas** (en código, no en DB):
- `expenses.date` se relaciona con `budgets.month/year` para calcular presupuesto restante
- `product_prices.product_name` agrupa precios del mismo producto (en queries)

---

## 🔍 Queries Críticas del MVP

### 1. Obtener presupuesto del mes actual
```sql
SELECT * FROM budgets 
WHERE month = ? AND year = ?
LIMIT 1;
```

### 2. Calcular total gastado en el mes
```sql
SELECT SUM(amount) FROM expenses
WHERE strftime('%Y-%m', date) = ?;
```

### 3. Buscar productos por nombre
```sql
SELECT * FROM product_prices
WHERE product_name LIKE ?
ORDER BY price ASC;
```

### 4. Obtener todos los precios de un producto
```sql
SELECT * FROM product_prices
WHERE LOWER(product_name) = LOWER(?)
ORDER BY price ASC, date DESC;
```

---

## 🚀 Consideraciones para Escalabilidad Futura

1. **Normalización futura**: Cuando haya backend, crear tabla `products` con nombres normalizados
2. **Geolocalización**: Agregar campos `latitude` y `longitude` cuando se implementen mapas
3. **Usuarios**: Agregar tabla `users` cuando se implemente sincronización
4. **Historial**: Las tablas ya soportan historial (por `date`), solo falta UI

---

## ✅ Validación del Modelo

**Preguntas que debe responder**:
- ✅ ¿Puedo calcular presupuesto restante? → Sí (budgets - expenses)
- ✅ ¿Puedo buscar productos? → Sí (product_prices con índice)
- ✅ ¿Puedo comparar precios? → Sí (query por product_name)
- ✅ ¿Es simple de implementar? → Sí (3 tablas, sin FKs)
- ✅ ¿Escala a backend? → Sí (migración directa)

