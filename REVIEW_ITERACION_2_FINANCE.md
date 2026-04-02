# REVIEW ITERACIÓN 2 — VERTIX SIMULADOR FINANCIERO
**Auditoría:** Wealth Management (15+ años)
**Fecha:** 2026-03-30

---

## RESUMEN EJECUTIVO

Los cambios de la iteración 1 (disclaimer, labels) son insuficientes. 
El simulador sigue siendo un juguete con cálculos pseudo-científicos 
que NO cumple estándares de disclosure regulatorio ni de buena práctica 
profesional en wealth management.

**Severity:** 🔴 CRÍTICO — Exposición legal + potencial queja regulatoria

---

## ISSUE 1: LABEL "Lo que habrías GANADO" SIGUE PRESENTE

**Ubicación:** `simulador_result_screen.dart` línea ~127

```dart
Text(
  esPositivo
      ? 'Lo que habrías GANADO'
      : 'Lo que habrías perdido',
```

**Problema:** El issue de la iteración 1 decía que se cambió a "Simulación de retorno" pero el código NO refleja ese cambio. Sigue siendo "Lo que habrías GANADO".

**Impacto:** 
- Violación de老爷子s de behavioural finance
- Lenguaje que induce error del cliente ("habrías ganado" implica certeza)
- No neutral ni profesional

**Recomendación:**
```dart
Text(
  'Simulación de retorno',
  style: TextStyle(...)
)
```
Eliminar completamente "GANADO/PERDIDO".

---

## ISSUE 2: DISLAIMER INSUFICIENTE — FALTAN FEES, TAXES, RISK

**Ubicación:** `simulador_result_screen.dart` (~línea 199-211)

**Disclaimer actual:**
```
⚠️ Los resultados son simulaciones basadas en datos históricos y no 
representan promesas ni garantías de rendimiento futuro.
```

**Qué falta:**

| Elemento | Estado |
|----------|--------|
| Fees/expenses (management fee, TER) | ❌ NO |
| Taxes (capital gains, income tax) | ❌ NO |
| Inflation impact en "real returns" | ❌ NO |
| Past performance ≠ future results (estándar) | ❌ NO |
| Market risk / loss of principal | ❌ NO |
| Liquidity risk | ❌ NO |
| Diversification risk | ❌ NO |
| No guarantee of any kind | ❌ NO |
| Regulatory disclosure (SEC/FINRA language) | ❌ NO |
| Company/advisor name | ❌ NO |

**Recomendación disclaimer profesional:**
```
⚠️ IMPORTANTE: Esta simulación es solo un ejercicio educativo. No constituye 
asesoría financiera, oferta ni solicitud de compra/venta de valores.

- Los rendimientos mostrados son proyecciones basadas en datos históricos 
  y no garantizan rendimientos futuros.
- Las ganancias están sujetas a impuestos según la jurisdicción del cliente.
- Los fees de gestión, custodia y fondo no están reflejados y reducen 
  el retorno real.
- El capital invertido puede perder valor. Rentabilidades pasadas NO 
  garantizan rentabilidades futuras.
- Esta herramienta no reemplaza el consejo de un asesor financiero registrado.

Consulte siempre con un profesional registrado antes de tomar decisiones.
```

---

## ISSUE 3: RANDOM() PARA "SIMULAR VARIACIÓN" — INACEPTABLE

**Ubicación:** `simulador_service.dart` línea ~24

```dart
final variacion = (Random().nextDouble() - 0.5) * 0.04; // -2% a +2%
```

**Problema:** 
- Usa `Random()` de Dart para simular variación de rendimiento
- **El resultado no es reproducible** — mismo input → diferentes outputs
- No tiene base en datos reales ni distribución estadística
- Un asesor financiero NUNCA usaría esto

**Por qué importa:**
1. Un cliente ejecuta la simulación 2 veces → obtiene resultados diferentes
2. No hay justificación de por qué ±2% (histórico? arbitrario?)
3. ¿Qué distribución? ¿Normal? ¿Log-normal? ¿No paramétrica?
4. No hay desviación estándar, no hay置信区间

**Recomendación:**
- Eliminar Random() completamente
- Usar rendimiento medio histórico con desviación estándar del perfil
- O mostrar rango de resultados (optimista/pesimista/base case)
- Incluir metodología documentada

---

## ISSUE 4: FALTAN MÉTRICAS DE RIESGO PROFESIONALES

**Qué se muestra actualmente:**
- Monto final
- Retorno total
- Retorno anualizado (CAGR)
- Comparativas vs inflación y cuenta de ahorro

**Qué falta (estándar wealth management):**

| Métrica | Relevancia |
|---------|------------|
| Volatilidad anual (σ) | Riesgo del portafolio |
| Sharpe Ratio | Retorno ajustado por riesgo |
| Max Drawdown | Peor caída histórica del perfil |
| Sortino Ratio | Upside/downside asymmetry |
| Probabilidad de pérdida | % de años con retorno negativo |
| Real Return (inflación ajustada) | Poder de compra real |
| IRR vs TVM | Valor tiempo del dinero |

**Recomendación:**
Agregar sección "Métricas de riesgo" con datos del perfil.

---

## ISSUE 5: NO HAY CONTEXTO DE IMPUESTOS

**Problema:**
- No se solicita información fiscal del cliente
- No se muestra impact de impuestos sobre las ganancias
- No hay distinción entre:
  - Return nominal (bruto)
  - Return real (después de inflación)
  - Return after-tax (después de impuestos)

**Profesionales siempre muestran:**
```
Ganancia bruta:          $50,000
Impuestos (capital gains ~20%): -$10,000
Inflación (~3% anual):    -$8,000
-----------------------
Ganancia REAL:           $32,000
```

**Recomendación:**
- Agregar selector de bracket fiscal o mencionar taxes en disclaimer
- Mostrar "net return after taxes" estimado

---

## ISSUE 6: FALTAN SCENARIOS (BEST/BASE/WORST)

**Problema:**
- Solo se muestra 1 resultado (media)
- Un plan financiero serio siempre presenta:
  - 📈 Escenario optimista (percentil 90)
  - 📊 Escenario base (percentil 50)
  - 📉 Escenario pesimista (percentil 10)

**Recomendación:**
Usar desviación estándar del perfil para calcular rangos:
```dart
final rendimientoMax = perfil.rendimientoMedio + (perfil.desviacionEstandar * 1.28); // 90th percentile
final rendimientoMin = perfil.rendimientoMedio - (perfil.desviacionEstandar * 1.28);
```

---

## ISSUE 7: NO SE MUESTRA DIVERSIFICACIÓN NI ASSET ALLOCATION

**Problema:**
- La simulación solo dice "perfil X" (conservador/moderado/agresivo)
- No muestra:
  - Cómo se distribuyen los activos ($X en acciones, $Y en bonos, etc.)
  - Qué ETFs/fondos específicos representan el perfil
  - Costos de cada vehículo (expense ratios)
  - 벤다이지 (benchmark) del perfil

**Recomendación:**
Mostrar breakdown por asset class cuando se selecciona perfil:
```
Perfil Moderado:
- 60% Acciones (VTI): $6,000
  Expense ratio: 0.03%
  Benchmark: S&P 500
  
- 30% Bonos (BND): $3,000
  Expense ratio: 0.035%
  Benchmark: Bloomberg Aggregate
  
- 10% Efectivo: $1,000
```

---

## ISSUE 8: NO HAY MENCIÓN DE REBALANCING

**Problema:**
- Un portafolio real requiere rebalancing periódico
- La simulación asume asignación estática sin rebalance
- No menciona:
  - Frecuencia de rebalancing recomendada
  - Tax drag de rebalancing
  - Drift y su impacto

**Recomendación:**
En los resultados anuales, mostrar:
- Asset allocation al inicio del año
- Drift si no se rebalancea
- Recomendación de rebalancear

---

## ISSUE 9: COMPARATIVAS SON DÉBILES

**Ubicación actual:** `obtenerComparativas()` — solo vs inflación (3%) y cuenta de ahorro (0.45%)

**Problema:**
- No incluye benchmarks estándar (S&P 500, MSCI World, 60/40 portfolio)
- No hay attributed performance (por qué el perfil supera o no)

**Recomendación:**
```dart
// Comparativas profesionales
final comparacionS&P500 = ((montoFinal / montoInicial) - 1) * 100 - retornoS&P500;
final comparacion60_40 = ((montoFinal / montoInicial) - 1) * 100 - retorno60_40;

// Mostrar en UI
_ComparativaRow("vs S&P 500", "$comparacionS&P500%", color)
```

---

## ISSUE 10: NO EXISTE "SCENARIO PLANNING" NI MONTE CARLO

**Problema:**
- No hay simulación de Monte Carlo (estándar en financial planning)
- No hay probability distribution de outcomes
- No hay confidence intervals

**Recomendación profesional:**
Para cada resultado, mostrar:
- Probability of achieving goal (%)
- Confidence interval (5th-95th percentile)
- Downside risk (probability of loss)

---

## ISSUE 11: FALTAN DISCLOSURES REGULATORIOS

**Qué falta para cumplimiento básico:**

1. **No mention de registro regulatorio:**
   - "Vertix no está registrado como asesor de inversiones"
   - o "Vertix es un simulador educativo, no asesoría financiera"

2. **No privacy policy link**

3. **No terms of service**

4. **No FINRA/SEC required language:**
   - "Las inversiones envolvem riesgo de pérdida"
   - "Rendimientos pasados no garantizan rendimientos futuros"

5. **No asset class risks específicos:**
   - Acciones: market risk, company risk
   - Bonos: interest rate risk, credit risk
   - Commodities: volatility, leverage

---

## PRIORIZACIÓN

| Priority | Issue | Impact |
|----------|-------|--------|
| 🔴 CRÍTICO | Random() para variación | Legal/científico |
| 🔴 CRÍTICO | Disclaimer incompleto | Compliance |
| 🟡 ALTO | Métricas riesgo faltantes | Profesionalismo |
| 🟡 ALTO | Sin tax context | Completitud |
| 🟡 ALTO | Escenarios únicos | Precisión |
| 🟢 MEDIO | Comparativas débiles | Valor agregado |
| 🟢 MEDIO | Sin asset allocation | Profesionalismo |
| 🟢 MEDIO | Sin rebalancing | Completitud |

---

## CONCLUSIÓN

El simulador tiene potencial pero está muy lejos de estándares profesionales 
de wealth management. Los cambios de iteración 1 fueron cosmetics superficiales.

**Lo mínimo viable para mostrar como "financieramente serio":**
1. Eliminar Random() — usar rangos determinísticos basados en datos históricos
2. Disclaimer completo con fees + taxes + riesgos
3. Agregar métricas de riesgo (volatilidad, Sharpe, max drawdown)
4. Mostrar 3 escenarios (optimista/base/pesimista)
5. Incluir tax-adjusted returns

**Sin estos cambios, el simulador no debería presentarse como herramienta 
de planificación financiera.**