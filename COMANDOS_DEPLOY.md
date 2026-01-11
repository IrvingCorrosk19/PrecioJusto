# 🚀 Comandos para Generar APK

## ⚡ Comandos Rápidos (Copia y Pega)

### 1. Verificar que Flutter funciona
```bash
flutter doctor
```

### 2. Obtener dependencias (si no lo has hecho)
```bash
flutter pub get
```

### 3. Limpiar build anterior (opcional, si hay problemas)
```bash
flutter clean
flutter pub get
```

### 4. Generar APK para Pruebas (Debug - Más rápido)
```bash
flutter build apk --debug
```

**El APK estará en:**
```
build/app/outputs/flutter-apk/app-debug.apk
```

### 5. Generar APK para Distribución (Release - Optimizado)
```bash
flutter build apk --release
```

**El APK estará en:**
```
build/app/outputs/flutter-apk/app-release.apk
```

---

## 📱 Instalar en Tu Dispositivo

### Opción 1: USB (Más fácil)
1. Conecta tu Android por USB
2. Activa "Depuración USB" en el dispositivo
3. Ejecuta:
```bash
flutter install
```

### Opción 2: Copiar APK Manualmente
1. Copia el archivo `.apk` a tu dispositivo
2. Abre el archivo desde el administrador de archivos
3. Permite "Instalar desde fuentes desconocidas" si te lo pide
4. Instala

---

## 🔧 Si Flutter no está en PATH

### Windows (PowerShell):
1. Abre PowerShell como Administrador
2. Agrega Flutter al PATH o usa la ruta completa:
```powershell
C:\ruta\a\flutter\bin\flutter build apk --release
```

### O usa el terminal de tu IDE:
- VS Code: Terminal integrado
- Android Studio: Terminal integrado
- Estos suelen tener Flutter en PATH automáticamente

---

## ✅ Verificación Rápida

Antes de compartir, prueba:

1. **Instala en tu dispositivo:**
```bash
flutter install
```

2. **Prueba estas funciones:**
   - [ ] Abre la app
   - [ ] Configura zona
   - [ ] Registra un gasto
   - [ ] Prueba OCR (si tienes ticket)
   - [ ] Busca un producto
   - [ ] Verifica que no crashee

---

## 📤 Compartir con Usuarios

### Método 1: Google Drive
1. Sube `app-release.apk` a Google Drive
2. Comparte link (con permiso de descarga)
3. Envía link por WhatsApp

### Método 2: WhatsApp Directo
1. Comparte el archivo `.apk` directamente
2. El usuario descarga e instala

---

## 📝 Instrucciones para Usuarios

**Envía esto junto con el APK:**

```
Para instalar la app:

1. Descarga el archivo .apk que te envié
2. Abre el archivo desde "Descargas" o "Archivos"
3. Si te aparece "Permitir instalar desde fuentes desconocidas", toca "Permitir"
4. Toca "Instalar"
5. Cuando termine, toca "Abrir"

Si tienes problemas, avísame.
```

---

## ⚠️ Si Hay Errores

### Error: "No se encuentra Flutter"
- Usa el terminal de VS Code o Android Studio
- O agrega Flutter al PATH de Windows

### Error: "Gradle build failed"
```bash
flutter clean
flutter pub get
flutter build apk --release
```

### Error: "SDK not found"
- Abre Android Studio
- Ve a Tools → SDK Manager
- Instala Android SDK

---

## 🎯 Resumen

**Para generar APK ahora mismo:**

1. Abre terminal (VS Code o Android Studio)
2. Ejecuta:
```bash
flutter build apk --release
```
3. Espera a que termine (2-5 minutos)
4. El APK estará en: `build/app/outputs/flutter-apk/app-release.apk`
5. Compártelo con tus usuarios

**¡Listo! 🚀**

