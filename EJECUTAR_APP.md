# ▶️ Cómo Ejecutar la App Aquí Mismo

## 🚀 Opción 1: VS Code (Recomendado)

### Paso a Paso:

1. **Abre VS Code en esta carpeta:**
   ```
   C:\Proyectos\Presupuesto
   ```

2. **Abre el terminal integrado:**
   - Presiona `Ctrl + Ñ` (tilde invertida)
   - O: Terminal → New Terminal
   - **El terminal de VS Code tiene Flutter en PATH automáticamente**

3. **Verifica dispositivos disponibles:**
   ```bash
   flutter devices
   ```

4. **Ejecuta la app:**
   ```bash
   flutter run
   ```

### Si hay múltiples dispositivos:
```bash
flutter run -d <device-id>
```

---

## 🚀 Opción 2: Android Studio

### Paso a Paso:

1. **Abre Android Studio**
2. **Abre el proyecto:**
   - File → Open
   - Selecciona la carpeta `C:\Proyectos\Presupuesto`
3. **Espera a que indexe** (primera vez tarda)
4. **En la parte superior:**
   - Selecciona dispositivo (emulador o dispositivo físico)
   - Click en el botón ▶️ **Run** (verde)

---

## 📱 Preparar Dispositivo

### Opción A: Emulador Android (Sin dispositivo físico)

1. **Abre Android Studio**
2. **Tools → Device Manager**
3. **Create Device**
4. **Selecciona un dispositivo** (ej: Pixel 5)
5. **Download** si te pide descargar sistema
6. **Start** el emulador

### Opción B: Dispositivo Android Físico

1. **Conecta tu Android por USB**
2. **En el teléfono:**
   - Ve a Configuración → Acerca del teléfono
   - Toca "Número de compilación" 7 veces (activa modo desarrollador)
   - Ve a Configuración → Opciones de desarrollador
   - Activa "Depuración USB"
3. **Acepta la conexión** cuando aparezca el diálogo

---

## ⚡ Comandos Rápidos (Terminal de VS Code)

### Ver dispositivos disponibles:
```bash
flutter devices
```

### Ejecutar app:
```bash
flutter run
```

### Hot Reload (mientras corre):
- Presiona `r` en la terminal donde corre la app

### Hot Restart:
- Presiona `R` (mayúscula) en la terminal

### Detener:
- Presiona `q` en la terminal

---

## 🔧 Si Tienes Problemas

### Error: "No devices found"

**Solución 1: Inicia emulador**
```bash
# En Android Studio: Tools → Device Manager → Start
```

**Solución 2: Conecta dispositivo USB**
- Activa "Depuración USB" en el teléfono

**Solución 3: Verifica ADB**
```bash
adb devices
# Debe mostrar tu dispositivo
```

### Error: "Flutter not found"

**Solución: Usa terminal de VS Code**
- El terminal integrado de VS Code tiene Flutter en PATH
- No uses PowerShell directamente

### Error: "Gradle sync failed"

**Solución:**
```bash
flutter clean
flutter pub get
flutter run
```

---

## ✅ Verificación Rápida

Antes de ejecutar:

1. **Verifica que tienes dispositivo:**
   ```bash
   flutter devices
   ```
   Debe mostrar al menos uno (emulador o físico)

2. **Verifica que compila:**
   ```bash
   flutter pub get
   ```
   No debe dar errores

3. **Ejecuta:**
   ```bash
   flutter run
   ```

---

## 🎯 Método Más Fácil (Android Studio)

1. Abre Android Studio
2. Abre esta carpeta como proyecto
3. Click en ▶️ Run
4. Selecciona dispositivo
5. ¡Listo! 🚀

---

## 💡 Tips

- **VS Code es más rápido** para desarrollo
- **Android Studio es más visual** (recomendado si eres nuevo)
- **Hot Reload** guarda tiempo (presiona `r` para ver cambios)
- **Primera ejecución** tarda más (descarga dependencias)

---

## 🎉 Una Vez que Corra

La app debería:
- ✅ Abrir en tu dispositivo/emulador
- ✅ Mostrar el Dashboard
- ✅ Permitir configurar zona
- ✅ Registrar gastos
- ✅ Usar OCR
- ✅ Buscar precios

**¡Listo para probar! 🚀**

