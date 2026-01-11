# Configuración del Backend - Guía Rápida

## 📋 Pasos para Activar el Backend Social

### 1. Deploy del Backend

Sigue las instrucciones en `backend/README.md` para:
- Crear base de datos PostgreSQL
- Deployar el backend (Docker, Railway, Render, etc.)
- Obtener la URL del backend (ej: `https://tu-backend.com`)

### 2. Configurar en Flutter

Edita `lib/core/constants/api_config.dart`:

```dart
class ApiConfig {
  static const String baseUrl = 'https://tu-backend.com'; // Tu URL aquí
  static const String apiKey = 'tu_clave_secreta'; // Tu API key aquí

  static bool get isEnabled => baseUrl.isNotEmpty && apiKey.isNotEmpty;
}
```

### 3. Probar

1. Agrega un precio en la app
2. Verifica que se sincronice (fire-and-forget, no bloquea)
3. Busca un producto y verifica que muestre stats sociales

## 🔄 Cómo Funciona

### Sincronización (Fire-and-Forget)

Cuando el usuario guarda un precio:
1. ✅ Se guarda localmente inmediatamente
2. 🔄 En segundo plano intenta subir al backend
3. ✅ Si sube: marca como sincronizado
4. ⚠️ Si falla: queda pendiente (se reintentará después)

### Búsqueda con Fallback

Cuando el usuario busca un producto:
1. 🌐 Intenta obtener stats del backend
2. ⚠️ Si falla o no hay red: usa stats locales
3. ✅ Siempre muestra algo (offline-first)

## 🧪 Testing Local

Si quieres probar localmente sin deploy:

1. Ejecuta el backend localmente:
```bash
cd backend
uvicorn main:app --reload
```

2. Configura en Flutter:
```dart
static const String baseUrl = 'http://10.0.2.2:8080'; // Android emulator
// o 'http://localhost:8080' para iOS simulator
```

## 📝 Notas

- El backend es opcional: la app funciona 100% offline
- Si no configuras `baseUrl` y `apiKey`, solo usa datos locales
- La sincronización es asíncrona y no bloquea la UX

