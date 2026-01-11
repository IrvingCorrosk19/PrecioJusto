# 🤖 Configurar Android SDK

## ✅ Estado Actual

Tu `flutter doctor` muestra que **solo falta el Android SDK**. Todo lo demás está bien.

---

## 🚀 Pasos para Configurar Android SDK

### Paso 1: Instalar Android Studio

1. **Descarga Android Studio:**
   ```
   https://developer.android.com/studio
   ```

2. **Instala Android Studio:**
   - Ejecuta el instalador
   - Sigue el asistente (deja opciones por defecto)
   - **Espera a que descargue e instale** (puede tardar 10-20 minutos)

3. **Primera apertura:**
   - Android Studio se abre automáticamente
   - Te pedirá descargar Android SDK → **Acepta y descarga**

### Paso 2: Configurar SDK Components

1. **Abre Android Studio**

2. **Ve a SDK Manager:**
   - Click en "More Actions" → "SDK Manager"
   - O: File → Settings → Appearance & Behavior → System Settings → Android SDK

3. **En "SDK Platforms" (pestaña superior):**
   - ✅ Marca "Android 14.0 (UpsideDownCake)" o superior (API 34+)
   - ✅ Marca al menos una versión más antigua también (ej: API 33)

4. **En "SDK Tools" (pestaña superior):**
   - ✅ Android SDK Build-Tools
   - ✅ Android Emulator
   - ✅ Android SDK Platform-Tools
   - ✅ Android SDK Command-line Tools
   - ✅ Intel x86 Emulator Accelerator (si usas HAXM)

5. **Click "Apply" y espera** a que descargue todo (10-20 minutos)

### Paso 3: Aceptar Licencias

Abre PowerShell o CMD y ejecuta:

```bash
flutter doctor --android-licenses
```

Presiona `y` y Enter varias veces para aceptar todas las licencias.

### Paso 4: Verificar Instalación

Ejecuta de nuevo:

```bash
flutter doctor
```

Deberías ver:
```
[√] Android toolchain - develop for Android devices
```

---

## 📱 Crear Emulador (Opcional)

Para probar sin dispositivo físico:

1. **En Android Studio:**
   - Tools → Device Manager
   - Click "Create Device"
   - Selecciona un dispositivo (ej: Pixel 5)
   - Selecciona sistema (Android 14 o superior)
   - Click "Finish"

2. **Inicia el emulador:**
   - Click en ▶️ (Play) junto al dispositivo creado
   - Espera a que inicie completamente

3. **Verifica:**
   ```bash
   flutter devices
   ```
   Deberías ver tu emulador listado

---

## ✅ Verificación Final

Después de configurar todo, ejecuta:

```bash
flutter doctor
```

Deberías ver checkmarks verdes (✓) en todo, o solo advertencias menores.

---

## 🚀 Ejecutar Tu App

Una vez configurado, en tu proyecto:

```bash
cd C:\Proyectos\Presupuesto
flutter pub get
flutter run
```

Selecciona el dispositivo (emulador o físico) y la app debería correr.

---

## ⚠️ Si Android SDK Está en Ubicación Custom

Si instalaste Android SDK en otra ubicación:

1. **Encuentra la ubicación:**
   - Por defecto: `C:\Users\TuUsuario\AppData\Local\Android\Sdk`
   - O busca en Android Studio: File → Settings → Android SDK

2. **Configura Flutter:**
   ```bash
   flutter config --android-sdk C:\Users\TuUsuario\AppData\Local\Android\Sdk
   ```

---

## 🆘 Problemas Comunes

### "SDK location not found"

**Solución:**
```bash
flutter config --android-sdk C:\Users\TuUsuario\AppData\Local\Android\Sdk
```

### "License not accepted"

**Solución:**
```bash
flutter doctor --android-licenses
```

### "cmdline-tools component is missing"

**Solución:**
- Android Studio → SDK Manager → SDK Tools
- Marca "Android SDK Command-line Tools (latest)"
- Apply

---

## ⏱️ Tiempo Estimado

- **Instalar Android Studio:** 10-20 minutos
- **Descargar SDK components:** 10-20 minutos
- **Configurar:** 5 minutos
- **Total:** ~30-45 minutos

---

## ✅ Checklist

- [ ] Android Studio descargado
- [ ] Android Studio instalado
- [ ] SDK Platforms instalados (al menos API 34)
- [ ] SDK Tools instalados
- [ ] Licencias aceptadas (`flutter doctor --android-licenses`)
- [ ] `flutter doctor` muestra ✓ en Android toolchain
- [ ] Emulador creado (opcional)

**Una vez completado → Puedes ejecutar `flutter run` 🚀**

