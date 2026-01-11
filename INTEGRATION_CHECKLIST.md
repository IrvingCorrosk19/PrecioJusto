# ✅ Checklist de Integración Backend - Flutter

Verifica que la integración esté completa y funcionando.

## 🔧 Configuración

### 1. Backend Configurado
- [ ] Edita `lib/core/config/app_config.dart`
- [ ] Configura `baseUrl` con tu backend deployado
- [ ] Configura `apiKey` con tu clave secreta

```dart
class AppConfig {
  static const String baseUrl = 'https://tu-backend.com';
  static const String apiKey = 'tu_clave_secreta';
}
```

## 🧪 Pruebas del Backend

### 2. Health Check
```bash
curl https://tu-backend.com/health
# Debe responder: {"status": "ok"}
```

### 3. POST /v1/prices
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

### 4. GET /v1/prices/social
```bash
curl "https://tu-backend.com/v1/prices/social?product=Arroz%205kg&zone=San%20Francisco" \
  -H "X-API-KEY: tu_clave"
# Debe responder con stats o {} si no hay datos
```

## 📱 Pruebas de la App

### 5. Guardar Precio Sin Internet
- [ ] Desactiva WiFi/datos
- [ ] Agrega un precio en la app
- [ ] Debe guardarse localmente sin errores
- [ ] `synced = 0` en la base de datos

### 6. Sincronización con Internet
- [ ] Activa WiFi/datos
- [ ] Abre la lista de precios
- [ ] Los precios pendientes deben sincronizarse automáticamente
- [ ] Verifica en la DB que `synced = 1` para los precios sincronizados

### 7. Stats Sociales con Internet
- [ ] Con internet activo
- [ ] Busca un producto que tenga datos en el backend
- [ ] Debe mostrar stats del backend (más reportes, datos agregados)

### 8. Stats Sociales sin Internet (Fallback)
- [ ] Desactiva WiFi/datos
- [ ] Busca un producto
- [ ] Debe mostrar stats locales (fallback automático)
- [ ] No debe crashear ni mostrar errores

### 9. Sync al Guardar
- [ ] Con internet activo
- [ ] Agrega un nuevo precio
- [ ] Debe guardarse local y sincronizarse en segundo plano
- [ ] No debe bloquear la UI

## ✅ Estado Final

Si todos los puntos pasan:
- ✅ Backend integrado correctamente
- ✅ App funciona offline-first
- ✅ Sincronización transparente
- ✅ Fallback automático funciona
- ✅ Listo para usuarios reales

## 🔍 Debugging

### Verificar Sincronización
Puedes agregar logs temporales en `PriceSyncService.syncPending()`:

```dart
print('Sincronizando ${pending.length} precios...');
```

### Verificar Stats
Puedes agregar logs en `PricesListScreen._search()`:

```dart
print('Stats remotas: $socialStats');
print('Stats locales: ${await _repository.getSocialStats(...)}');
```

## 📝 Notas

- La zona del usuario está fija en `'San Francisco'` (MVP)
- Siguiente paso: implementar configuración de zona con SharedPreferences
- El sync es fire-and-forget: no bloquea la UI
- Si falla el sync, se reintenta la próxima vez que se abre la lista

