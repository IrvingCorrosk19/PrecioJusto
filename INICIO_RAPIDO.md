# ⚡ Cómo Ejecutar la App Ahora Mismo

## 🎯 Método Más Fácil: VS Code

### 1. Abre VS Code
- Abre la carpeta: `C:\Proyectos\Presupuesto`

### 2. Abre el Terminal Integrado
- Presiona `Ctrl + Ñ` (tilde invertida)
- O: Terminal → New Terminal
- **El terminal de VS Code tiene Flutter en PATH automáticamente**

### 3. Ejecuta estos comandos:

```bash
flutter pub get
```

```bash
flutter devices
```

Si ves un dispositivo (emulador o físico conectado), ejecuta:

```bash
flutter run
```

---

## 📱 Si No Tienes Dispositivo:

### Opción A: Iniciar Emulador Android

**En Android Studio:**
1. Tools → Device Manager
2. Create Device (si no tienes)
3. Start el emulador
4. Espera a que inicie completamente
5. Vuelve a VS Code y ejecuta `flutter run`

### Opción B: Conectar Teléfono Android

1. **En tu teléfono Android:**
   - Configuración → Acerca del teléfono
   - Toca "Número de compilación" 7 veces (activa modo desarrollador)
   - Configuración → Opciones de desarrollador → Depuración USB ✅

2. **Conecta por USB**

3. **Acepta la conexión** en el teléfono

4. **En VS Code:**
   ```bash
   flutter devices
   flutter run
   ```

---

## 🚨 Si Te Sale Error de "android/" o "ios/" faltante:

El proyecto necesita las carpetas de plataforma. Ejecuta:

```bash
flutter create .
```

Esto genera las carpetas necesarias sin borrar tu código.

---

## ✅ Una Vez que Corra:

La app debería abrir y mostrar:
- ✅ Dashboard de presupuesto
- ✅ Botón para configurar zona
- ✅ Botón para agregar gasto
- ✅ Botón para ver precios

**¡Listo para probar! 🚀**

---

## 💡 Hot Reload (Mientras Corre):

Cuando la app esté corriendo, puedes:
- Presionar `r` → Recarga rápida (Hot Reload)
- Presionar `R` → Reinicia completa (Hot Restart)
- Presionar `q` → Detiene la app

Esto te permite hacer cambios y verlos inmediatamente.

---

## 🆘 Si Tienes Problemas:

**Error: "No devices found"**
→ Inicia emulador o conecta dispositivo USB

**Error: "Flutter not found"**
→ Usa el terminal de VS Code (Ctrl + Ñ)

**Error: "Gradle sync failed"**
```bash
flutter clean
flutter pub get
flutter run
```

**La app crashea al abrir**
→ Revisa la consola de VS Code para ver el error

---

## 🎉 Listo para Empezar:

1. Abre VS Code en esta carpeta
2. Abre terminal (Ctrl + Ñ)
3. Ejecuta: `flutter devices`
4. Si ves dispositivo: `flutter run`
5. ¡Disfruta tu app! 🚀

