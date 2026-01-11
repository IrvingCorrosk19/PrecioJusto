# MVP - Definición Exacta

## 🎯 Objetivo del MVP
Crear una aplicación móvil que permita a personas en Panamá **controlar su presupuesto mensual** y **compartir precios de productos** para generar inteligencia colectiva básica.

---

## ✅ Funcionalidades Core del MVP (v1.0)

### 1. **Registro de Presupuesto Mensual**
- Usuario define un presupuesto mensual (monto en PAB - Balboas panameños)
- Visualización simple del presupuesto restante
- **NO incluye**: Categorías, múltiples presupuestos, historial de meses anteriores

**POR QUÉ**: Es la base. Sin control de presupuesto, el resto no tiene sentido. Lo más simple posible.

---

### 2. **Registro de Gastos**
- Usuario ingresa manualmente:
  - Monto (PAB)
  - Descripción breve
  - Fecha (por defecto: hoy)
  - Tipo: "Supermercado" o "Otro"
- Lista de gastos del mes actual
- Suma automática de gastos vs presupuesto

**POR QUÉ**: Manual al inicio es más rápido de desarrollar y validar. La foto de ticket viene después.

---

### 3. **Registro de Precios de Productos**
- Usuario ingresa manualmente:
  - Nombre del producto (ej: "Arroz 1kg")
  - Precio (PAB)
  - Supermercado (texto libre: "Riba Smith", "Super 99", etc.)
  - Ubicación (texto libre: "Albrook", "Costa del Este", etc.)
- Lista de precios registrados por el usuario
- Búsqueda simple por nombre de producto

**POR QUÉ**: La inteligencia colectiva empieza con datos. Manual primero, foto después. Texto libre para evitar complejidad de catálogos.

---

### 4. **Visualización Básica de Comparación de Precios**
- Al buscar un producto, mostrar:
  - Todos los precios registrados por el usuario
  - Ordenados por precio (menor a mayor)
  - Mostrar supermercado y ubicación

**POR QUÉ**: Valor inmediato para el usuario. Aunque solo vea sus propios datos, ya entiende el concepto.

---

## ❌ NO incluye en MVP (Fases Futuras)
- Foto de ticket / OCR
- Backend / sincronización
- Comparación con datos de otros usuarios
- Mapas / geolocalización
- Cálculo de costos de transporte
- Categorías de gastos
- Historial de meses anteriores
- Notificaciones
- Autenticación de usuarios

**POR QUÉ**: MVP debe validar el concepto con el mínimo esfuerzo. Si funciona, escalamos.

---

## 📱 Pantallas del MVP

1. **Home / Dashboard**
   - Presupuesto mensual configurado
   - Presupuesto restante (grande y claro)
   - Resumen: Total gastado, % usado
   - Accesos rápidos: "Agregar Gasto", "Ver Precios"

2. **Configurar Presupuesto**
   - Input numérico para monto mensual
   - Guardar

3. **Lista de Gastos**
   - Lista de gastos del mes
   - Botón flotante: "Agregar Gasto"
   - Cada item: fecha, descripción, monto

4. **Agregar Gasto**
   - Formulario simple: monto, descripción, tipo, fecha

5. **Lista de Precios**
   - Lista de productos con precios
   - Barra de búsqueda
   - Botón flotante: "Agregar Precio"

6. **Agregar Precio**
   - Formulario: producto, precio, supermercado, ubicación

7. **Detalle de Producto / Comparación**
   - Al tocar un producto, ver todos sus precios registrados
   - Ordenados por precio

---

## 🎨 Principios de UX para el MVP

1. **Números grandes y claros**: El presupuesto restante debe ser lo primero que se vea
2. **Máximo 2 taps** para acciones comunes (agregar gasto, ver precios)
3. **Colores semánticos**: Verde = bien, Rojo = cuidado, Gris = neutro
4. **Sin scroll infinito**: Listas simples, máximo 20-30 items visibles
5. **Feedback inmediato**: Confirmación visual al guardar

---

## 📊 Métricas de Éxito del MVP

- Usuario puede configurar presupuesto y verlo claramente
- Usuario registra al menos 5 gastos en una semana
- Usuario registra al menos 3 precios de productos
- Usuario busca un producto y ve la comparación
- Tiempo para agregar un gasto: < 30 segundos

---

## 🚀 Siguiente Fase (v1.1 - Post-MVP)

- Foto de ticket con OCR básico
- Sincronización simple con backend (Firebase o similar)
- Comparación con precios de otros usuarios (anónima)
- Mejoras de UX basadas en feedback real

