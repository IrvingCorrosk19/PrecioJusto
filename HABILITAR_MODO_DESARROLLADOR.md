# 🔧 Habilitar Modo de Desarrollador en Windows

## ⚠️ Problema

Flutter necesita crear symlinks (enlaces simbólicos) para los plugins, y Windows requiere el Modo de Desarrollador activado.

---

## 🚀 Solución Rápida

### Paso 1: Abrir Configuración

Ya se abrió la ventana de configuración. Si no, ejecuta:
```
start ms-settings:developers
```

### Paso 2: Habilitar Modo de Desarrollador

1. **En la ventana que se abrió:**
   - Busca "Modo de desarrollador" o "Developer Mode"
   - Activa el **interruptor** (toggle) a "Activado" o "On"

2. **Windows te pedirá confirmación:**
   - Click "Sí" o "Yes"
   - Puede pedir reiniciar (generalmente no es necesario)

### Paso 3: Verificar

Cierra y reabre PowerShell/terminal, luego ejecuta:
```bash
flutter run -d windows
```

---

## 📝 Pasos Manuales (Si no se abrió la ventana)

1. **Presiona `Windows + I`** (abre Configuración)
2. **Busca:** "Modo de desarrollador" o "Developer Mode"
3. **Activa el interruptor**
4. **Confirma** cuando Windows lo pida

---

## ✅ Después de Habilitar

Una vez activado el Modo de Desarrollador:

1. **Cierra y reabre** tu terminal/PowerShell
2. **Ejecuta de nuevo:**
   ```bash
   flutter run -d windows
   ```

La app debería compilar y ejecutarse correctamente.

---

## 🆘 Si No Aparece la Opción

Algunas versiones de Windows tienen la opción en otro lugar:

1. **Configuración → Actualización y seguridad → Para desarrolladores**
2. O busca "Developer" en la barra de búsqueda de Windows

---

## ⚠️ Nota de Seguridad

El Modo de Desarrollador permite:
- Crear symlinks (necesario para Flutter)
- Acceso a funciones de desarrollo

**Es seguro activarlo** si estás desarrollando apps. Puedes desactivarlo después si quieres.

---

## ✅ Listo

Una vez activado, vuelve y ejecuta:
```bash
flutter run -d windows
```

