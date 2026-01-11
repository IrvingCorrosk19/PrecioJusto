# 🚀 Guía de Deployment - Flutter App

## 📱 Opciones de Deployment

### Para MVP / Pruebas con Usuarios:

1. **Android APK** (Recomendado para MVP)
   - ✅ Fácil de generar
   - ✅ Instalable directamente en cualquier Android
   - ✅ No requiere Google Play Store
   - ✅ Perfecto para pruebas con 5-10 personas

2. **iOS** (Más complejo)
   - ⚠️ Requiere cuenta de desarrollador ($99/año)
   - ⚠️ Requiere Mac para compilar
   - ⚠️ Más pasos de configuración

---

## 🤖 Android APK (Recomendado para MVP)

### Paso 1: Configurar App

#### 1.1 Editar `android/app/build.gradle`

Abre `android/app/build.gradle` y verifica:

```gradle
android {
    compileSdkVersion 34  // o superior
    
    defaultConfig {
        applicationId "com.presupuesto.app"  // Cambia esto
        minSdkVersion 21
        targetSdkVersion 34
        versionCode 1
        versionName "1.0.0"
    }
}
```

#### 1.2 Configurar nombre de la app

Edita `android/app/src/main/AndroidManifest.xml`:

```xml
<application
    android:label="Presupuesto"
    android:name="${applicationName}"
    android:icon="@mipmap/ic_launcher">
```

### Paso 2: Generar APK

#### Opción A: APK Debug (Rápido, para pruebas)

```bash
flutter build apk --debug
```

**Ubicación del APK:**
```
build/app/outputs/flutter-apk/app-debug.apk
```

#### Opción B: APK Release (Optimizado, para distribución)

```bash
flutter build apk --release
```

**Ubicación del APK:**
```
build/app/outputs/flutter-apk/app-release.apk
```

### Paso 3: Instalar en Dispositivos

#### Método 1: USB (Recomendado)
1. Conecta el dispositivo Android por USB
2. Activa "Depuración USB" en el dispositivo
3. Ejecuta: `flutter install`

#### Método 2: Compartir APK
1. Copia el archivo `.apk` al dispositivo
2. Abre el archivo desde el administrador de archivos
3. Permite "Instalar desde fuentes desconocidas" si te lo pide
4. Instala

#### Método 3: Google Drive / WhatsApp
1. Sube el APK a Google Drive
2. Comparte el link
3. Descarga e instala desde el dispositivo

---

## 📦 iOS (Si tienes Mac)

### Requisitos:
- Mac con Xcode instalado
- Cuenta de desarrollador Apple (gratis para desarrollo, $99/año para App Store)

### Pasos:

1. **Abrir proyecto en Xcode:**
```bash
open ios/Runner.xcworkspace
```

2. **Configurar Bundle ID:**
   - En Xcode: Runner → Signing & Capabilities
   - Cambia Bundle Identifier (ej: `com.presupuesto.app`)

3. **Generar IPA:**
```bash
flutter build ios --release
```

4. **Distribuir:**
   - TestFlight (recomendado para pruebas)
   - App Store (para producción)

---

## 🔧 Configuraciones Importantes

### 1. Permisos de Cámara (para OCR)

En `android/app/src/main/AndroidManifest.xml`, asegúrate de tener:

```xml
<uses-permission android:name="android.permission.CAMERA"/>
<uses-feature android:name="android.hardware.camera" android:required="false"/>
```

### 2. Internet (para backend, opcional)

```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

### 3. Versión de la App

En `pubspec.yaml`:
```yaml
version: 1.0.0+1
# Formato: version_name+build_number
```

---

## 📋 Checklist Pre-Deployment

- [ ] App compila sin errores (`flutter build apk`)
- [ ] Probaste todas las funcionalidades
- [ ] OCR funciona (permisos de cámara)
- [ ] Base de datos funciona offline
- [ ] No hay crashes obvios
- [ ] Nombre de la app está correcto
- [ ] Versión actualizada en `pubspec.yaml`
- [ ] Backend configurado (si lo usas) o deshabilitado

---

## 🧪 Testing del APK

Antes de compartir con usuarios:

1. **Instala en tu dispositivo:**
```bash
flutter install
```

2. **Prueba flujo completo:**
   - [ ] Abre la app
   - [ ] Configura zona
   - [ ] Registra gasto
   - [ ] Prueba OCR
   - [ ] Busca producto
   - [ ] Verifica que no crashee

3. **Prueba en dispositivo diferente:**
   - Instala en otro Android
   - Verifica que funcione sin tu entorno de desarrollo

---

## 📤 Compartir APK con Usuarios

### Opción 1: Google Drive (Recomendado)
1. Sube `app-release.apk` a Google Drive
2. Comparte link (con permiso de descarga)
3. Envía link por WhatsApp

### Opción 2: WhatsApp Directo
1. Comparte el archivo `.apk` directamente
2. El usuario descarga e instala

### Opción 3: QR Code
1. Sube APK a un servicio de hosting
2. Genera QR code con el link
3. Usuario escanea e instala

---

## ⚠️ Notas Importantes

### Seguridad:
- APK debug es más grande pero funciona igual
- APK release está optimizado y es más pequeño
- Para pruebas, debug es suficiente

### Tamaño del APK:
- Debug: ~50-80 MB
- Release: ~20-40 MB (optimizado)

### Compatibilidad:
- Android 5.0 (API 21) o superior
- Funciona en 99% de dispositivos Android actuales

---

## 🚀 Comandos Rápidos

```bash
# Limpiar build anterior
flutter clean

# Obtener dependencias
flutter pub get

# Build APK Release
flutter build apk --release

# Build APK Debug (más rápido)
flutter build apk --debug

# Instalar directamente
flutter install

# Ver información del build
flutter build apk --release --verbose
```

---

## 📝 Para Usuarios de Prueba

**Instrucciones que puedes enviar:**

```
Para instalar la app:

1. Descarga el archivo .apk
2. Abre el archivo desde "Descargas"
3. Si te pide "Permitir instalar desde fuentes desconocidas", acepta
4. Toca "Instalar"
5. Abre la app desde el menú

Si tienes problemas, avísame.
```

---

## ✅ Listo para Deployment

Una vez generes el APK:
1. ✅ Pruébalo en tu dispositivo
2. ✅ Compártelo con 1-2 personas de confianza primero
3. ✅ Si funciona, compártelo con el resto
4. ✅ Observa y recopila feedback

**Tu app está lista para el mundo real. 🚀**

