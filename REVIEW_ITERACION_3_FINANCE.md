# VERTIX — REVISIÓN FINANCIERA / LEGAL
## Iteración 3 | Fecha: 2026-03-30
### Auditor: Asesor Financiero Registrado (15+ años experiencia)

---

## RESUMEN EJECUTIVO

La iteración 2 resolvió correctamente los dos issues críticos señalados:
1. ✅ **Cálculo determinístico** — Se eliminó `Random()` y se usa `math.sin(i * 1.5)` para variación predecible
2. ✅ **Disclaimer mejorado** — Se movió a footer y se expandió levemente

Sin embargo, persisten **9 issues financiero/legal** que deben resolverse antes de lanzar a producción. El más crítico: la app se presenta como servicio de **coaching de inversión personalizado** pero no tiene registro como RIA/advisor/SBC, lo que constituye un riesgo regulatorio material en Ecuador y la mayoría de jurisdicciones LatAm.

**Calificación de riesgo general: 🔴 ALTO** (sin cambios respecto a iteración 1 — los riesgos críticos persisten)

---

## ISSUE 1 — "MI COACH LO PREPARAMOS" CONSTITUYE ASESORÍA NO REGISTRADA
**Severidad: CRÍTICO | Tipo: Legal/Compliance**
**Archivo:** `lib/screens/dashboard_screen.dart` (y widgets relacionados)

**Descripción:**
El dashboard muestra "Mi coach lo preparará" y recomendaciones personalizadas (Comprar/Vender/Rebalancear). Esto constituye **"investment advice"** bajo las regulaciones de valores de Ecuador, México, Colombia y la mayoría de países LatAm.

**Marco legal aplicable:**
- **Ecuador:** Ley de Mercado de Valores (Ley 54,1998) — La prestación de servicios de asesoría en valores requiere autorización de la Superintendencia de Bancos y Seguros (SBS). Practicar asesoría sin autorización es un delito.
- **México:** Ley de Regularización y Supervisión de Organizaciones de Auxiliaryes y Operaciones Diversas — Las asesorías financieras reguladas requieren registro ante CNBV.
- **SEC Rule 206(4)-1** (EEUU): Define "investment advice" broadly, incluyendo recomendaciones de compra/venta/holding de valores.

El mock de `Recommendation` con `coachName = 'Carlos M.'` refuerza la idea de que hay un humano registrado dando asesoría. Si no existe un coach humano certificado, esto es **misleading**.

**Fix específico:**
- Si VERTIX NO es un advisor registrado: ELIMINAR toda sección de "Recomendaciones" y "Mi coach"
- Cambiar "Mi coach lo preparará" → "Explora diferentes escenarios de inversión"
- Cambiar `Recommendation` model → solo mostrar contenido educativo, NO personalizado
- Si existe coach humano certificado: mostrar número de registro SBS/SEC/CNBV en cada recomendación
- Agregar en Settings/Sobre: "Este servicio no constituye asesoría financiera registrada"

---

## ISSUE 2 — DISCLAIMER LEGAL TODAVÍA INSUFICIENTE
**Severidad: CRÍTICO | Tipo: Legal/Compliance**
**Archivo:** `lib/screens/simulador_result_screen.dart` (línea ~200)

**Descripción:**
El disclaimer actual:
```
⚠️ Los resultados son simulaciones basadas en datos históricos y no representan promesas ni garantías de rendimiento futuro.
```

**Problemas específicos:**
1. **No menciona entidad legal** — ¿Quién es VERTIX? ¿Persona natural? ¿Empresa constituida? ¿En qué jurisdicción?
2. **No dice si es o no es broker/dealer/RIA** — Esta es la primera pregunta que hace cualquier regulador
3. **No hay "Investment involves risk, including loss of principal"** — frase estándar requerida
4. **No hay "Past performance does not guarantee future results"** — aunque la primera frase lo sugiere implícitamente, la forma estándar es más强硬
5. **No hay jurisdicción** — "This service is not available in all jurisdictions" es estándar
6. **No hay referencia a SBS/SEC/CNBV** — Si VERTIX no está registrada, debería decirlo explícitamente

**Fix específico:**
Reemplazar con:
```
⚠️ INFORMACIÓN IMPORTANTE

VERTIX no es un asesor de inversiones registrado, broker-dealer,
ni entidad regulada por ninguna autoridad financiera. Este servicio
es de carácter exclusivamente educativo.

Las proyecciones mostradas son simulaciones hipotéticas basadas
en el rendimiento histórico de índices de referencia (S&P 500,
Bloomberg US Aggregate Bond) y NO constituyen asesoría financiera,
oferta ni solicitud de compra o venta de valores.

El rendimiento pasado no garantiza resultados futuros.
Invertir en valores implica riesgos, incluyendo la pérdida
del capital invertido.

Antes de tomar cualquier decisión de inversión, consulte con
un asesor financiero autorizado en su jurisdicción.

VERTIX — Uso educativo únicamente.
```

---

## ISSUE 3 — RANGOS DE RENDIMIENTO SIN FUENTE NI PERÍODO
**Severidad: ALTA | Tipo: Financial Accuracy / Legal**
**Archivo:** `lib/models/simulacion.dart` (líneas ~50-60)

**Descripción:**
```dart
(double, double) get rangoRendimientoAnual {
  switch (this) {
    case TipoPerfil.conservador:
      return (0.04, 0.06); // 4-6%
    case TipoPerfil.equilibrado:
      return (0.05, 0.08); // 5-8%
    case TipoPerfil.agresivo:
      return (0.08, 0.12); // 8-12%
    case TipoPerfil.defensivo:
      return (0.02, 0.04); // 2-4%
  }
}
```

**Problemas:**
1. **No hay fuente documentada** — ¿De dónde viene "4-6%" para conservador? ¿Índice? ¿Período? ¿Región?
2. **No hay metodología** — ¿Son promedios aritméticos? ¿Geométricos (CAGR)? ¿Nominales o reales?
3. **No hay granularidad** — Un perfil "Agresivo" con 8-12% podría representar el S&P 500 (1928-2023: ~10.5% nominal) o el MSCI World Emerging Markets (menor, más volátil)
4. **No hay distinción gross/net** — Los retornos históricos de ETFs son netos de expense ratios pero antes de taxes y trading costs

**Fix específico:**
- Agregar comentario/documentación que cite fuente:
  ```dart
  // Basado en: S&P 500 Total Return Index 1928-2023
  // MSCI World Developed Markets 1970-2023
  // Bloomberg US Aggregate Bond Index 1976-2023
  // Returns nominales anualizados, antes de inflación
  ```
- Agregar tooltip en UI que diga la fuente cuando el usuario toque el perfil
- Considerar usar un toggle "Ver retornos reales (ajustados por inflación)"

---

## ISSUE 4 — FEES NO MENCIONADOS EN LA SIMULACIÓN
**Severidad: ALTA | Tipo: Financial Accuracy**
**Archivos:** `lib/services/simulador_service.dart`, `lib/screens/simulador_result_screen.dart`

**Descripción:**
Los retornos mostrados son **brutos** (antes de fees). En el mundo real:

| Concepto | Costo típico |
|----------|-------------|
| Expense ratio ETF indexado | 0.03% - 0.20% anual |
| Trading costs (compra/venta) | 0.05% - 0.10% por transacción |
| Advisor/human coach | 0.50% - 1.00% AUM anual |
| Robo-advisor | 0.25% - 0.50% AUM anual |
| Custody fees | 0.00% - 0.10% anual |

Un portafolio de $100K a 10% anual por 10 años:
- **Sin fees:** $259,374
- **Con 1% fees:** $234,187
- **Diferencia:** $25,187 (9.7% del resultado final)

**Fix específico:**
- En pantalla de resultado, mostrar desglose:
  ```
  Retorno bruto proyectado: +85%
  Fees estimados (1% anual): -12%
  Retorno neto estimado: +73%
  ```
- O agregar una nota: "Retornos mostrados sin descontar honorarios de gestión, costos de transacción ni impuestos."
- En la comparativa con cuenta de ahorro, indicar: "Asumiendo fee de 0% en cuenta de ahorro"

---

## ISSUE 5 — SHARE TEXT NO IDENTIFICA RESULTADOS COMO HIPOTÉTICOS
**Severidad: ALTA | Tipo: Legal/Marketing**
**Archivo:** `lib/screens/simulador_result_screen.dart` (línea ~70-85)

**Descripción:**
```dart
final shareText = '''
📊 *Resultado de Simulación VERTIX*
...
✅ *Retorno: ${resultado.formattedRetorno}*
💵 Valor final: ${resultado.formattedMontoFinal}
💎 Ganado: ${esPositivo ? '+' : ''}\$${resultado.gananciasTotales.toStringAsFixed(2)}
...
'''
```

**Problemas:**
1. El título dice "Resultado de Simulación" pero no dice "HIPOTÉTICO" o "PROYECCIÓN"
2. "Ganado" sugiere dinero real, no una simulación
3. El emoji ✅ refuerza idea de resultado real/positivo
4. No hay disclaimer en el texto compartido
5. El receptor puede creer que el usuario invirtió y ganó esa cantidad

**Fix específico:**
```dart
final shareText = '''
📊 *VERTIX — Simulación Hipotética*

${resultado.perfil.icono} Perfil: ${resultado.perfil.nombre}
💰 Monto simulado: \$${resultado.montoInicial.toStringAsFixed(0)}
📅 Período: ${resultado.periodoAnos} ${resultado.periodoAnos == 1 ? 'año' : 'años'}

📈 Retorno proyectado: ${resultado.formattedRetorno}
💵 Valor final simulado: ${resultado.formattedMontoFinal}

⚠️ SIMULACIÓN HIPOTÉTICA — NO es rendimiento real.
El rendimiento pasado no garantiza resultados futuros.

vertix.app
''';
```

---

## ISSUE 6 — VARIACIÓN DETERMINÍSTICA USA math.sin SIN BASE FINANCIERA
**Severidad: MEDIA | Tipo: Financial Accuracy**
**Archivo:** `lib/services/simulador_service.dart` (línea ~20)

**Descripción:**
```dart
final variacion = (math.sin(i * 1.5) * 0.02); // deterministic variation ±2%
```

**Problemas:**
1. **math.sin no modela retornos de mercado** — Los mercados financieros no siguen una onda sinusoidal. Usar `sin()` para simular variabilidad de retornos es financieramente indefendible.
2. **±2% de variación es arbitrario** — No se correlaciona con la volatilidad real de ningún perfil:
   - Bonos conservadores: σ ~ 5% anual
   - Acciones agresivas: σ ~ 20% anual
   - La variación de ±2% anual no refleja ningún benchmark conocido
3. **El signo de la variación está predetermined** — `sin(i * 1.5)` produce el mismo patrón cada vez para el mismo `i`. Si el usuario simula 3 años, siempre ve el mismo año 2 con rendimiento ligeramente menor. Esto es predecible pero no transparente.
4. **Viola el principio de reproducibilidad** — Un simulador financiero serio debería poder explicar por qué el año X tuvo rendimiento Y.

**Fix específico (opción A — Simplicidad máxima):**
Eliminar cualquier variación y usar retorno determinístico igual al promedio histórico:
```dart
// Retorno simple: promedio histórico del perfil (sin variación)
// Para simulación educacional, el promedio es más representativo que variaciones arbitrarias
valorActual = valorActual * (1 + rendimientoAnual);
```

**Fix específico (opción B — Más financieramente correcto):**
Usar distribución log-normal con volatilidad por perfil:
```dart
// Volatilidad anualizada por perfil (σ)
final Map<TipoPerfil, double> volatility = {
  TipoPerfil.conservador: 0.05,
  TipoPerfil.equilibrado: 0.12,
  TipoPerfil.agresivo: 0.20,
  TipoPerfil.defensivo: 0.02,
};
// Usar Black-Scholes / log-normal approximation
final sigma = volatility[perfil]!;
final dt = 1.0; // 1 año
// Generar variación determinística basada en seed para reproducibilidad
final z = _pseudoNormal(i); // función determinística basada en seed
final variacion = math.exp(sigma * z * math.sqrt(dt)) - 1;
```

---

## ISSUE 7 — COMPARATIVAS VS INFLACIÓN Y CUENTA DE AHORRO TIENEN NÚMEROS HARDCODED
**Severidad: MEDIA | Tipo: Financial Accuracy**
**Archivo:** `lib/services/simulador_service.dart` (`obtenerComparativas`)

**Descripción:**
```dart
final inflacionAnual = 0.03;  // Hardcoded 3%
final tasaAhorro = 0.0045;    // Hardcoded 0.45%
```

**Problemas:**
1. **3% inflación** — ¿De qué país? ¿USD? ¿Promedio histórico o proyección? En 2024-2025 la inflación USD fue 2.9% (2024), pero en 2022 fue 8%. Decir "3%" sin contexto puede ser inexacto para el período simulado.
2. **0.45% tasa de ahorro** — Este era el estándar en 2021-2022. En 2024-2025, savings accounts en USA ofrecen 4-5% APY (HSBC, Marcus, etc.). Usar 0.45% hace que el portafolio parezca mejor de lo que realmente es vs. alternativa de no hacer nada.
3. **No se indica la fuente de estos números** — deberían linkearse a FRED (Federal Reserve Economic Data) para inflación real.

**Fix específico:**
- Indicar explícitamente en la comparativa: "Inflación promedio anual USD 1928-2023: ~3.1% (Fuente: FRED CPIAUCSL)"
- Para la tasa de ahorro: "Cuenta de ahorro promedio USA 2024: ~4.5% APY" (actualizar quarterly)
- O usar tasas dinámicas basadas en el período de simulación real (no hardcoded)
- Disclaimer adicional: "Las comparativas son aproximaciones y pueden variar según la institución financiera"

---

## ISSUE 8 — NO HAY "NO INVESTMENT ADVICE" DISCLOSURE PROMINENTE
**Severidad: ALTA | Tipo: Legal/Compliance**
**Archivos:** `lib/screens/dashboard_screen.dart`, `lib/widgets/recommendation_card.dart`

**Descripción:**
La app muestra:
- "Recomendaciones"
- "Mi coach lo preparará"
- Tipos de recomendación: `comprar`, `vender`, `mantener`, `rebalancear`

Esto constituye potencialmente "investment advice" bajo SEC Rule 206(4)-1 y equivalentes LatAm. La ausencia de un "No Investment Advice" disclosure prominente es un problema regulatorio.

**Fix específico:**
- En el dashboard, antes de cualquier recomendación:
  ```
  ⚠️ Las recomendaciones mostradas son de carácter educativo
  y NO constituyen asesoría financiera personalizada.
  VERTIX no es un asesor de inversiones registrado.
  ```
- En cada tarjeta de recomendación:
  ```
  ℹ️ Esta recomendación es información educativa,
  no una orden de compra/venta.
  ```
- En `Recommendation` model: eliminar `RecommendationType.comprar` y `RecommendationType.vender` ya que son las más riesgosas legalmente, o renombrarlas a "Explorar compra" con disclaimer adicional

---

## ISSUE 9 — FRAMING "LO QUE HUBIERAS GANADO" EN HEADERS PERSISTE EN ALGUNOS LUGARES
**Severidad: MEDIA | Tipo: Legal/Copy**
**Archivos:** `lib/screens/simulador_screen.dart` (línea ~70), `lib/widgets/resultado_card.dart`

**Descripción:**
En `simulador_screen.dart`:
```dart
Text(
  '¿Cuánto habrías ganado\nsi hubieras invertido?',
```

En `_PreviewCard`:
```dart
Text('Si hubieras invertido ${SimuladorService.formatearMonto(monto)} hace $periodo...'),
```

**Problemas:**
1. "Si hubieras invertido" es condicional pasado — implica que YA se perdió la oportunidad (loss aversion framing)
2. "Ganado" en el título es emocional, no analítico
3. El término "ganado" sugiere rendimiento real, no simulación

**Fix específico:**
Cambiar headline a:
```dart
Text(
  'Proyección de crecimiento\nde tu inversión',
)
// O:
Text(
  'Simula el retorno de tu inversión',
)
```

Cambiar preview card:
```dart
Text(
  'Proyección a $periodo ${periodo == 1 ? 'año' : 'años'}
  con perfil ${perfil.nombre}...',
)
```

---

## RECOMENDACIÓN GENERAL

### PRIORIZACIÓN DE FIXES

| Prioridad | Issue | Riesgo | Esfuerzo |
|-----------|-------|--------|----------|
| 🔴 CRÍTICA | #1 — Coaching no registrado | Regulatorio + Legal | Alto (requiere decisión de negocio) |
| 🔴 CRÍTICA | #2 — Disclaimer insuficiente | Regulatorio + Legal | Bajo |
| 🔴 CRÍTICA | #8 — No investment advice | Regulatorio | Medio |
| 🟡 ALTA | #3 — Sin fuente retornos | Credibilidad | Bajo |
| 🟡 ALTA | #4 — Fees no mencionados | Accuracy | Medio |
| 🟡 ALTA | #5 — Share sin disclaimer | Legal/Marketing | Bajo |
| 🟡 ALTA | #6 — Variación sin base financiera | Accuracy | Bajo-Medio |
| 🟡 MEDIA | #7 — Comparativas hardcoded | Accuracy | Bajo |
| 🟢 MEDIA | #9 — Framing "ganado" | Copy/Legal | Bajo |

### ACCIONES LEGALES REQUERIDAS ANTES DE LANZAR

1. **Determinar el modelo de negocio exacto:**
   - Si VERTIX DA asesoría → debe registrarse como RIA/SBS/CNBV
   - Si VERTix solo da información educativa → disclaimer claro y suficiente

2. **Consultar con abogado de securities law** en la jurisdicción objetivo (Ecuador mínimo)

3. **Verificar que el claim "50+ inversores" y "$2M+ asesorados"** en Trust Bar esté fundamentado. Si son números ficticios para marketing, constituyen **false advertising**.

4. **Crear política de privacidad** conforme a LGPD (Brasil) / Ley de Protección de Datos (Ecuador/Latam)

### PRÓXIMOS PASOS INMEDIATOS

- [ ] Decisión: ¿VERTIX será servicio educativo O asesor registrado?
- [ ] Disclaimer completo替换 (Issue #2) — bajo esfuerzo, alto impacto
- [ ] Share text con disclaimer (Issue #5) — bajo esfuerzo
- [ ] Agregar fuente a rangos de rendimiento (Issue #3) — bajo esfuerzo
- [ ] Fix variabilidad (Issue #6) — usar retorno determinístico simple
- [ ] Agregar fees en resultado (Issue #4) — medio esfuerzo
- [ ] Legal review completo (external)

---

*Este documento es confidencial y para uso interno del equipo VERTIX.*
*La información aquí contenida no constituye asesoría legal. Consultar con abogado especializado.*
