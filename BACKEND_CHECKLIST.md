# ✅ Checklist de Backend Mínimo

Verifica que tu backend esté "listo" con estos puntos:

## 🔍 Endpoints del Backend

### 1. `/health` responde ok
```bash
curl https://tu-backend.com/health
# Debe responder: {"status": "ok"}
```

### 2. `POST /v1/prices` inserta correctamente
```bash
curl -X POST https://tu-backend.com/v1/prices \
  -H "Content-Type: application/json" \
  -H "X-API-KEY: tu_clave" \
  -d '{
    "product_name": "Arroz 5kg",
    "price": 6.45,
    "supermarket": "Super 99",
    "zone": "San Francisco",
    "observed_at": "2026-01-11"
  }'
# Debe responder: {"status": "ok"}
```

### 3. `GET /v1/prices/social` devuelve stats con datos
```bash
curl "https://tu-backend.com/v1/prices/social?product=Arroz%205kg&zone=San%20Francisco" \
  -H "X-API-KEY: tu_clave"
# Debe responder con stats o {} si no hay datos
```

## 📱 Flutter App

### 4. Flutter guarda local siempre
- ✅ Al agregar precio, se guarda en SQLite inmediatamente
- ✅ `synced = 0` por defecto
- ✅ La app funciona sin backend

### 5. Sync no rompe UX
- ✅ Sincronización es fire-and-forget (asíncrona)
- ✅ No bloquea la pantalla
- ✅ No muestra errores al usuario si falla
- ✅ El usuario puede seguir usando la app normalmente

### 6. Fallback local funciona sin red
- ✅ Si no hay internet, usa stats locales
- ✅ Si el backend falla, usa stats locales
- ✅ Si el backend no tiene datos, usa stats locales
- ✅ La app siempre muestra algo útil

## 🧪 Pruebas Recomendadas

### Test 1: Sin Backend Configurado
1. Deja `ApiConfig.baseUrl` vacío
2. Agrega un precio → debe guardarse local
3. Busca el producto → debe mostrar stats locales

### Test 2: Con Backend, Sin Red
1. Configura `ApiConfig` correctamente
2. Desactiva WiFi/datos
3. Agrega un precio → debe guardarse local
4. Busca el producto → debe mostrar stats locales (fallback)

### Test 3: Con Backend y Red
1. Configura `ApiConfig` correctamente
2. Activa WiFi/datos
3. Agrega un precio → debe guardarse local y sincronizar en segundo plano
4. Busca el producto → debe mostrar stats remotas si hay datos

### Test 4: Backend con Datos
1. Agrega varios precios del mismo producto
2. Espera a que se sincronicen
3. Busca el producto → debe mostrar stats agregadas del backend

## ✅ Estado Final

Si todos los puntos pasan:
- ✅ Backend está listo
- ✅ App funciona offline-first
- ✅ Sincronización transparente
- ✅ Fallback automático
- ✅ Listo para usuarios reales

