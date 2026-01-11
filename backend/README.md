# SmartSpending Social API - Backend MVP

Backend mínimo para funcionalidad social de la app.

## 🚀 Setup Rápido

### 1. Base de Datos PostgreSQL

Ejecuta el schema:

```bash
psql -U postgres -d smart_spending < schema.sql
```

O crea manualmente la tabla según `schema.sql`.

### 2. Variables de Entorno

Crea un archivo `.env`:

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
uvicorn main:app --reload --port 8080
```

### 5. Deploy con Docker

```bash
docker build -t smart-spending-api .
docker run -p 8080:8080 \
  -e DATABASE_URL=postgresql://... \
  -e API_KEY=tu_clave \
  smart-spending-api
```

## 📡 Endpoints

### POST /v1/prices
Agrega un precio al sistema.

**Headers:**
- `X-API-KEY`: Tu API key

**Body:**
```json
{
  "product_name": "Arroz 5kg",
  "price": 6.45,
  "supermarket": "Super 99",
  "zone": "San Francisco",
  "observed_at": "2026-01-11"
}
```

### GET /v1/prices/social
Obtiene estadísticas sociales de un producto en una zona.

**Headers:**
- `X-API-KEY`: Tu API key

**Query Params:**
- `product`: Nombre del producto
- `zone`: Zona (ej: "San Francisco")

**Response:**
```json
{
  "total_reports": 14,
  "avg_price": 6.78,
  "min_price": 6.45,
  "cheapest_store": "Super 99",
  "last_seen": "2026-01-11"
}
```

### GET /health
Health check del servicio.

## 🔒 Seguridad

- API Key requerida en todos los endpoints (excepto `/health`)
- Sin autenticación de usuarios (totalmente anónimo)
- Sin PII (Personally Identifiable Information)

## 📝 Notas

- Este es un MVP mínimo
- No incluye rate limiting (agregar en producción)
- No incluye logging estructurado (agregar en producción)
- La base de datos es simple y escalable

