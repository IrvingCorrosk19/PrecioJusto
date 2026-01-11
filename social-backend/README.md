# SmartSpending Social Backend

Backend mínimo para funcionalidad social de la app. Recibe precios anónimos y calcula estadísticas sociales.

## 📡 Endpoints

### Health Check
```
GET /health
```
Responde: `{"status": "ok"}`

### Agregar Precio
```
POST /v1/prices
Header: X-API-KEY: tu_clave
Body:
{
  "product_name": "Arroz 5kg",
  "price": 6.45,
  "supermarket": "Super 99",
  "zone": "San Francisco",
  "observed_at": "2026-01-11"
}
```

### Estadísticas Sociales
```
GET /v1/prices/social?product=Arroz&zone=San%20Francisco
Header: X-API-KEY: tu_clave
```

Responde:
```json
{
  "total_reports": 14,
  "avg_price": 6.78,
  "min_price": 6.45,
  "cheapest_store": "Super 99",
  "last_seen": "2026-01-11"
}
```

## 🚀 Setup Local

### 1. Base de Datos PostgreSQL

Ejecuta el schema:
```bash
psql -U postgres -d smart_spending < sql/init.sql
```

### 2. Variables de Entorno

Copia `.env.example` a `.env` y configura:
```env
DATABASE_URL=postgresql://user:password@localhost:5432/smart_spending
API_KEY=tu_clave_secreta_aqui
```

### 3. Instalar Dependencias

```bash
pip install -r requirements.txt
```

### 4. Ejecutar Localmente

```bash
uvicorn app.main:app --reload --port 8080
```

### 5. Con Docker

```bash
docker build -t social-backend .
docker run -p 8080:8080 --env-file .env social-backend
```

## 🚀 Deploy Rápido

### Opción 1: Render (Recomendado)

1. Crear cuenta en [Render](https://render.com)
2. **New → Web Service**
3. Conectar tu repositorio o subir código
4. **Runtime**: Docker
5. **Environment Variables**:
   - `DATABASE_URL` (puedes usar Render PostgreSQL)
   - `API_KEY` (genera una clave secreta)
6. Deploy

**Tiempo**: 10-15 minutos

### Opción 2: Railway

1. Crear cuenta en [Railway](https://railway.app)
2. **New Project → Deploy from GitHub**
3. Agregar **PostgreSQL** plugin
4. **Variables**:
   - `DATABASE_URL` (automático del plugin)
   - `API_KEY` (genera una clave)
5. Deploy

**Tiempo**: 10-15 minutos

### Opción 3: Fly.io

1. Instalar [flyctl](https://fly.io/docs/getting-started/installing-flyctl/)
2. `fly launch`
3. Configurar variables de entorno
4. Deploy

## ✅ Verificación

### 1. Health Check
```bash
curl https://tu-backend.com/health
# Debe responder: {"status": "ok"}
```

### 2. Agregar Precio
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

### 3. Estadísticas Sociales
```bash
curl "https://tu-backend.com/v1/prices/social?product=Arroz%205kg&zone=San%20Francisco" \
  -H "X-API-KEY: tu_clave"
# Debe responder con stats o {} si no hay datos
```

## 🔒 Seguridad

- ✅ API Key requerida en todos los endpoints (excepto `/health`)
- ✅ Sin autenticación de usuarios (totalmente anónimo)
- ✅ Sin PII (Personally Identifiable Information)
- ⚠️ En producción, considera agregar:
  - Rate limiting
  - Logging estructurado
  - CORS configurado
  - HTTPS obligatorio

## 📝 Notas

- Este es un MVP mínimo y funcional
- Escalable: la base de datos puede crecer sin problemas
- Sin dependencias complejas
- Listo para producción con las mejoras de seguridad mencionadas

## 🔗 Integración con Flutter

Una vez deployado, configura en `lib/core/constants/api_config.dart`:

```dart
class ApiConfig {
  static const String baseUrl = 'https://tu-backend.com';
  static const String apiKey = 'tu_clave_secreta';
  
  static bool get isEnabled => baseUrl.isNotEmpty && apiKey.isNotEmpty;
}
```

