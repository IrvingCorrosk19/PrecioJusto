# 🚀 Checklist de Inicio de Beta

## ✅ 1. Congelar Versión (AHORA MISMO)

### Acción Inmediata:
- [x] Versión actual: `1.0.0+1`
- [ ] **Etiquetar esta build como `v0.1.0-beta`**
- [ ] **Compromiso: NO tocar lógica durante 7 días**

### Regla de Hotfix:
- ✅ Solo bugs críticos (app no abre, datos se pierden)
- ❌ NO features nuevas
- ❌ NO refactorizaciones
- ❌ NO optimizaciones

---

## ✅ 2. Modo Beta Visible

### Estado Actual:
- [x] `AppFlags.isBeta = true` ✅
- [x] `AppFlags.showBetaNotice = true` ✅
- [x] Mensaje en onboarding ✅
- [x] Banner en Dashboard ✅
- [x] Botón de feedback en AppBar ✅

### Mensaje que Verán:
**Primera vez (Onboarding):**
> "Esta es una versión beta.  
> Tus datos se guardan localmente.  
> Queremos aprender contigo."

**Dashboard (siempre):**
> "Versión beta • Tus datos se guardan localmente"

**Objetivo cumplido:** ✅ Empatía + expectativas claras

---

## ✅ 3. Reclutar Testers (10-20 personas)

### Perfil Ideal:
- [ ] Compra supermercado regularmente
- [ ] NO es "tech" (no es early adopter profesional)
- [ ] Vive en una zona clara (ej: San Francisco, Bella Vista)
- [ ] Confía en ti (amigos, familia, conocidos)
- [ ] Se queja de precios (dolor real)

### ❌ Evitar:
- Early adopters profesionales
- Gente que solo dice "qué cool"
- Developers que "prueban" apps

### Mensaje para Enviar (CÓPIALO TAL CUAL):

```
Hola [Nombre],

Tengo una app que estoy desarrollando para ayudar a la gente a ahorrar dinero en supermercados. 

Necesito que la uses como usarías cualquier otra app.

No intentes probarla.

Si algo te confunde o te molesta, dime.

Gracias por ayudarme a aprender.

[Tu nombre]
```

**NO expliques features. NO hagas demo. Solo envía el APK/instalador.**

---

## ✅ 4. Tareas Silenciosas (NO se las digas)

### Observa si hacen (sin explicar):

1. **Configurar zona**
   - ¿Completaron el onboarding?
   - ¿Entendieron que es necesario?

2. **Registrar 1 gasto**
   - ¿Usaron el botón de agregar?
   - ¿Completaron el formulario?

3. **Buscar 1 producto**
   - ¿Usaron la búsqueda?
   - ¿Entendieron qué buscaban?

4. **Ver comparación social**
   - ¿Vieron la tarjeta de comparación?
   - ¿Entendieron qué significaba?

5. **Reaccionar a 1 alerta**
   - ¿Vieron una notificación?
   - ¿Fue útil o molesta?

### Resultados Esperados:
- **3/5 = viable** → Buen camino, iterar
- **4/5 = fuerte** → Muy bien, casi listo
- **5/5 = listo para crecer** → Validado, escalar

---

## ✅ 5. Registro de Observaciones (SIMPLE)

### Formato por Usuario:

**Usuario:** [Nombre]

**Zona configurada:** Sí / No

**¿Entendió el valor en 60s?:** Sí / No

**Primer punto de fricción:**
> [Texto literal de qué los confundió primero]

**Momento "ah, esto sirve":**
> [Texto literal de cuándo entendieron el valor]

**Comentario textual (literal):**
> [Copia exacta de lo que dijeron, sin interpretar]

**Patrones observados:**
- [ ] Mismo punto de fricción que otros
- [ ] Mismo momento "ah, esto sirve"
- [ ] Feedback único

---

## ✅ 6. Regla de Oro Durante la Beta

### ❌ NO hacer:
- ❌ Justificar decisiones
- ❌ Prometer "ya lo haremos"
- ❌ Añadir features
- ❌ Refactorizar
- ❌ Optimizar
- ❌ Marketing
- ❌ Escalar

### ✅ SÍ hacer:
- ✅ Escuchar patrones (no opiniones aisladas)
- ✅ Anotar fricciones (sin solucionarlas aún)
- ✅ Dormir sobre decisiones (no reaccionar inmediatamente)
- ✅ Observar sin interferir
- ✅ Aprender sin construir

---

## 📊 Dashboard de Validación (Después de 7 días)

### Métricas:
- [ ] Total de usuarios beta: _____
- [ ] Configuraron zona: _____ / _____ (___%)
- [ ] Agregaron 1+ gasto: _____ / _____ (___%)
- [ ] Buscaron 1+ producto: _____ / _____ (___%)
- [ ] Vieron comparación social: _____ / _____ (___%)
- [ ] Reaccionaron a alerta: _____ / _____ (___%)

### Resultado:
- **3/5 pasan** → Viable, iterar
- **4/5 pasan** → Fuerte, casi listo
- **5/5 pasan** → Listo para crecer

---

## 🎯 Hipótesis a Validar

1. **¿La gente entiende el valor sin que se lo expliquen?**
   - Métrica: % que completa onboarding y agrega 1+ gasto
   - Meta: > 60%

2. **¿Vuelven a usar la app después del primer día?**
   - Métrica: % que abre la app 2+ veces
   - Meta: > 40%

3. **¿El ahorro/alerta cambia decisiones reales?**
   - Métrica: Feedback textual sobre si cambiaron dónde compran
   - Meta: Al menos 2-3 historias claras

---

## 📝 Próximos Pasos (DESPUÉS de la beta)

**Si todas las hipótesis pasan:**
→ Producto validado
→ Iterar con confianza
→ Escalar

**Si alguna falla:**
→ Iterar en esa área específica
→ NO agregar más features
→ Volver a validar

---

## ⚠️ Recuerda

**El objetivo no es gustar.**  
**El objetivo es aprender rápido sin romper confianza.**

**No construyas. Observa. Aprende.**

