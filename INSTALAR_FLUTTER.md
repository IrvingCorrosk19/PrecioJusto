# 📥 Instalar Flutter en Windows

## ⚠️ Importante

**Yo NO puedo instalar software en tu sistema.** Tú debes instalarlo siguiendo estos pasos.

---

## 🚀 Instalación Rápida (Paso a Paso)

### Paso 1: Descargar Flutter

1. **Ve a:** https://docs.flutter.dev/get-started/install/windows
2. **Descarga Flutter SDK** (archivo ZIP, ~1.5 GB)
3. **Descomprime** en una ubicación permanente:
   - Recomendado: `C:\src\flutter`
   - **NO lo descompongas en:** `C:\Program Files\` (permisos especiales)
   - **NO lo descompongas en:** Desktop o Documentos

### Paso 2: Agregar Flutter al PATH

1. **Abre "Variables de entorno":**
   - Presiona `Windows + R`
   - Escribe: `sysdm.cpl`
   - Enter
   - Pestaña "Opciones avanzadas"
   - Botón "Variables de entorno"

2. **Edita "Path" en Variables del sistema:**
   - Selecciona "Path"
   - Click "Editar"
   - Click "Nuevo"
   - Agrega: `C:\src\flutter\bin` (o donde descompongas Flutter)
   - Click "Aceptar" en todas las ventanas

3. **Cierra y reabre PowerShell** (o cualquier terminal)

### Paso 3: Verificar Instalación

Abre **PowerShell nuevo** y ejecuta:

```powershell
flutter doctor
```

Deberías ver información sobre el estado de Flutter.

---

## ✅ Requisitos Previos

Flutter necesita:

### 1. Git
- **Descarga:** https://git-scm.com/download/win
- **Instala** con opciones por defecto
- **Verifica:** `git --version` en PowerShell

### 2. Android Studio (Para desarrollo Android)

1. **Descarga:** https://developer.android.com/studio
2. **Instala** Android Studio
3. **Abre Android Studio:**
   - Selecciona "More Actions" → "SDK Manager"
   - En "SDK Platforms": marca "Android 14.0 (API 34)" o superior
   - En "SDK Tools": marca "Android SDK Build-Tools", "Android Emulator", "Android SDK Platform-Tools"
   - Click "Apply" y espera la descarga

4. **Configura Android SDK:**
   - Flutter doctor te dirá dónde está
   - O busca: `C:\Users\TuUsuario\AppData\Local\Android\Sdk`

### 3. Licencia Android (Opcional pero recomendado)

Ejecuta:
```powershell
flutter doctor --android-licenses
```
Acepta todas las licencias (presiona `y` varias veces)

---

## 🔧 Verificar Instalación Completa

Ejecuta:
```powershell
flutter doctor
```

Deberías ver algo como:

```
Doctor summary (to see all details, run flutter doctor -v):
[✓] Flutter (Channel stable, ...)
[✓] Android toolchain - develop for Android devices
[✓] Chrome - develop for the web
[✓] Visual Studio - develop for Windows
[✓] Android Studio
[✓] VS Code
[✓] Connected device
[✓] Network resources
```

### ❌ Si hay errores:

- **"cmdline-tools component is missing"**
  → Abre Android Studio → SDK Manager → SDK Tools → marca "Android SDK Command-line Tools"

- **"Android license status unknown"**
  → Ejecuta: `flutter doctor --android-licenses`

- **"Flutter not found"**
  → Verifica que agregaste Flutter al PATH correctamente

---

## 📱 Instalar Emulador Android (Opcional)

Para probar sin dispositivo físico:

1. **Abre Android Studio**
2. **Tools → Device Manager**
3. **Create Device**
4. **Selecciona un dispositivo** (ej: Pixel 5)
5. **Selecciona sistema** (API 34 o superior)
6. **Finish**
7. **Start** el emulador

---

## ✅ Verificar que Todo Funciona

Después de instalar:

1. **Abre PowerShell nuevo**

2. **Verifica Flutter:**
   ```powershell
   flutter --version
   ```

3. **Verifica dispositivos:**
   ```powershell
   flutter devices
   ```
   Deberías ver al menos un dispositivo (emulador o físico)

4. **En tu proyecto, ejecuta:**
   ```powershell
   cd C:\Proyectos\Presupuesto
   flutter pub get
   flutter run
   ```

---

## 🆘 Problemas Comunes

### Flutter no se reconoce después de agregar al PATH

**Solución:**
1. Cierra TODAS las ventanas de PowerShell/terminal
2. Abre PowerShell nuevo
3. Prueba: `flutter --version`

### "Android SDK not found"

**Solución:**
```powershell
flutter config --android-sdk C:\Users\TuUsuario\AppData\Local\Android\Sdk
```
(Reemplaza "TuUsuario" con tu usuario)

### Permisos insuficientes

**Solución:**
- NO instales Flutter en `C:\Program Files\`
- Usa `C:\src\flutter` o `C:\flutter`

---

## 📚 Recursos Útiles

- **Documentación oficial:** https://docs.flutter.dev/get-started/install/windows
- **Troubleshooting:** https://docs.flutter.dev/get-started/install/windows#troubleshooting
- **Flutter doctor:** Ejecuta `flutter doctor -v` para ver detalles completos

---

## ⏱️ Tiempo Estimado

- **Descarga Flutter:** 10-30 minutos (depende de internet)
- **Instalación Android Studio:** 30-60 minutos
- **Configuración:** 15-30 minutos
- **Total:** ~1-2 horas (primera vez)

---

## ✅ Checklist de Instalación

- [ ] Flutter descargado y descomprimido
- [ ] Flutter agregado al PATH
- [ ] Git instalado
- [ ] Android Studio instalado
- [ ] Android SDK instalado
- [ ] `flutter doctor` muestra checkmarks verdes
- [ ] Emulador creado (opcional)
- [ ] `flutter devices` muestra dispositivo

**Una vez completado todo → Puedes ejecutar tu app con `flutter run` 🚀**

