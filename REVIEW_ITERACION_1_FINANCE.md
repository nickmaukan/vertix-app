# VERTIX — REVISIÓN FINANCIERA / LEGAL
## Iteración 1 | Fecha: 2026-03-30
### Auditor: Wealth Management Subagent (15+ años experiencia)

---

## RESUMEN EJECUTIVO

La app VERTIX tiene un simulador de portafolio que presenta problemas **materiales** de credibilidad financiera, precisión de cálculos, y cumplimiento regulatorio. Los retornos proyectados se presentan como "históricos" pero sin fuente, periodo, ni metodología verificable. Existe riesgo significativo de demanda regulatoria y daño reputacional si esto se lanza sin correcciones.

**Calificación de riesgo general: 🔴 ALTO**

---

## ISSUE 1 — RETORNO "HISTÓRICO" SIN FUENTE NI PERIODO ESPECIFICADO
**Severidad: CRÍTICO | Tipo: Financial Accuracy + Legal**

**Descripción:**
Los perfiles muestran rangos de retorno (ej: "Conservador: 4-6%", "Agresivo: 8-12%") sin indicar:
- ¿Qué periodo histórico cubren? (1928-2023? 2000-2023? 2010-2023?)
- ¿Qué índice/market benchmark representa cada perfil?
- ¿Los returns son nominales o reales (ajustados por inflación)?
- ¿Los retornos brutos o netos de fees?

Decir "basado en datos históricos" sin citation es un claim **completamente inverificable** y potencialmente engañoso.

**Fix específico:**
- Agregar tooltip o modal que explique EXACTAMENTE:
  - "Rendimiento promedio anual del índice S&P 500 (1928-2023): ~10.5% nominal"
  - O referencia a benchmarks específicos (MSCI World, Bloomberg Aggregate, etc.)
  - Indicar si son gross (antes de fees) o net
- Si no se puede verificar la fuente, REMOVER el claim de "datos históricos"

---

## ISSUE 2 — "LO QUE HABRÍAS GANADO" FRAME ES LEGALMENTE PELIGROSO
**Severidad: CRÍTICO | Tipo: Legal/Compliance**

**Descripción:**
La pantalla de resultados muestra:
```
"Lo que habrías GANADO"
"+$${ganancia}"
```

Este framing sugiere que el usuario **ya perdió dinero** (en el contrafactual de no haber invertido), lo cual es una manipulación emocional y potencialmente una violación de reglas contra marketing engañoso en la mayoría de jurisdicciones financieras.

Reguladores como SEC (Rule 156), FINRA y reguladores latinoamericanos (SBS Ecuador, CNBV México) prohiben representaciones que:
- Imply guaranteed returns
- Use past performance to imply future results
- Create false urgency or emotional manipulation

**Fix específico:**
- Cambiar headline a: "Proyección hipotética de crecimiento" o "Simulación de rendimiento"
- Remover "Lo que habrías perdido" para resultados negativos
- Cambiar "+$X" a "Ganancia simulada: $X"
- Agregar disclaimer prominente: "Esta es una ilustración hipotética, no una promesa de rendimiento"

---

## ISSUE 3 — RANDOM VARIATION USA Math.random() SIN DISTRIBUCIÓN REAL DE MERCADO
**Severidad: ALTA | Tipo: Financial Accuracy**

**Descripción:**
En `simulador_service.dart` línea:
```dart
final variacion = (Random().nextDouble() - 0.5) * 0.04;
```
Esto genera una variación UNIFORME de ±2%, pero los retornos de mercado NO son uniformes — siguen una distribución log-normal (Black-Scholes). Un perfil "Conservador" con ±2% de variación anual es irreal: en 2008 los bonos cayeron -8%, no +2%.

Además: no hay seed, lo que significa que el mismo usuario que corre la simulación 2 veces obtiene resultados distintos. Esto destruye la reproducibilidad.

**Fix específico:**
- O usar una distribución log-normal con parámetros reales por perfil de riesgo:
  - Conservador: σ = 5% anual
  - Equilibrado: σ = 12% anual
  - Agresivo: σ = 20% anual
- O eliminar la variación aleatoria completamente y usar retorno determinístico (como lo hace la preview card)
- Si se mantiene aleatoriedad, usar seed fijo para reproducibilidad

---

## ISSUE 4 — NO SE CONSIDERAN FEES NI EXPENSE RATIOS
**Severidad: ALTA | Tipo: Financial Accuracy**

**Descripción:**
Los retornos mostrados son retornos BRUTOS. En el mundo real:
- Un ETF indexado cobra ~0.03-0.20% expense ratio
- Un fondo activo cobra ~0.50-1.50%
- Un advisor Robo-advisor cobra ~0.25-0.50%
- Un advisor humano cobra ~1% AUM

Si el usuario simula $100,000 en perfil Agresivo a 10% anual por 10 años:
- Sin fees: $259,374
- Con 1% fee anual: $234,187
- Diferencia: $25,187 (10% del resultado final)

**Fix específico:**
- Mostrar dos escenarios: "Retorno bruto (sin fees)" y "Retorno neto estimado (con fees promedio del 1%)"
- O hacer configurable el fee input
- Disclaimer: "Los retornos mostrados no consideran honorarios de gestión, custodia, ni costos de transacción"

---

## ISSUE 5 — DIVISIÓN POR CERO EN CAGR (EDGE CASE)
**Severidad: MEDIA | Tipo: Bug/Accuracy**

**Descripción:**
```dart
final retornoAnualizado = ((pow(valorActual / montoInicial, 1.0 / anos) - 1) * 100).toDouble();
```
Si `anos = 0` (no debería ocurrir con la UI actual, pero es un invariant no enforceable), hay división por cero. Aunque la UI no lo permite actualmente, esto es un bug que viola defensive programming principles.

Más importante: cuando `anos = 1`, el retorno anualizado = retorno total. matemáticamente correcto, pero puede confundir al usuario.

**Fix específico:**
- Validar en `calcular()` que `anos >= 1`
- Manejar el caso `anos == 1` mostrando una nota diferente

---

## ISSUE 6 — DISCLAIMER LEGAL INSUFICIENTE
**Severidad: ALTA | Tipo: Legal Compliance**

**Descripción:**
El disclaimer actual es:
```
"⚠️ Los resultados son simulaciones basadas en datos históricos y no representan promesas ni garantías de rendimiento futuro."
```

Esto es INSUFICIENTE para una app que muestra proyecciones financieras. Se requiere:

**Textos legales faltantes:**
1. Ausencia de nombre de entidad regulada (¿VERTIX es una RIA registrada? ¿Un broker-dealer? ¿Una fintech no registrada?)
2. No hay referencia a SEC/FINRA/SBS ni número de registro
3. No hay "Investment involves risk" explícito
4. No hay "Past performance does not guarantee future results" en formato regulatory-standard
5. No hay "No investment advice" disclaimer (la app NO es un RIA y NO debe dar advice)
6. No hay jurisdicción aplicable ("This service is not available in all jurisdictions")
7. En Ecuador, la Ley de Mercado de Valores (Ley 54) requiere autorización de la SBS para提供服务 de valores

**Fix específico:**
Reemplazar el disclaimer con texto tipo:
```
⚠️ INFORMACIÓN IMPORTANTE
VERTIX no es un asesor de inversiones registrado ni un broker-dealer. 
Las proyecciones mostradas son simulaciones hipotéticas basadas en 
rendimiento histórico de benchmarks referenciales y NO constituyen 
asesoría financiera, oferta ni solicitud de compra/venta de valores.
El rendimiento pasado no garantiza resultados futuros. 
Invertir implica riesgos, incluyendo la pérdida del capital.
Consulte con un asesor financiero autorizado en su jurisdicción 
antes de tomar decisiones de inversión.
```

---

## ISSUE 7 — COMPARATIVAS VS INFLACIÓN TIENEN NUMEROS ARBITRARIOS
**Severidad: MEDIA | Tipo: Financial Accuracy**

**Descripción:**
En `obtenerComparativas()`:
```dart
final inflacionAnual = 0.03;  // Hardcoded 3%
final tasaAhorro = 0.0045;    // Hardcoded 0.45%
```
- 3% inflación: ¿Anual? ¿Promedio histórico? ¿Proyección? ¿De qué país? USD? ¿EUR? ¿COP?
- 0.45% tasa de ahorro: En 2024 muchos mercados tienen tasas de 3-5% para savings accounts. Usar 0.45% hace que el portafolio parezca mejor de lo que es.

**Fix específico:**
- Indicar explícitamente: "Inflación anual promedio USD 1928-2023: ~3.1%"
- O usar inflación real del periodo seleccionado
- Actualizar la tasa de ahorro periódicamente (o eliminarla como benchmark)

---

## ISSUE 8 — NO HAY "NO INVESTMENT ADVICE" DISCLOSURE
**Severidad: ALTA | Tipo: Legal Compliance**

**Descripción:**
La app presenta recomendaciones en el Dashboard ("Recomendaciones", "Mi coach") y simulaciones de rendimiento. Esto constituye potencialmente "investment advice" bajo SEC Rule 206(4)-1 y regulaciones similares en LatAm.

Si VERTIX NO es un RIA o asesor registrado, NO puede:
- Hacer recomendaciones de portafolio
- Sugerir que hay un "coach" que prepara portafolios
- Mostrar "allocation" suggestions

**Fix específico:**
- Si la app NO está registrada como advisor: eliminar TODAS las recomendaciones y cualquier implication de advisory
- Si la app ESTÁ registrada: mostrar número de registro SEC/CRD/SBS
- Cambiar "Mi coach lo preparará" por "Tu asesor financiero independiente"

---

## ISSUE 9 — SHARE RESULTS NO TIENE WARNING SOBRE NATURALEZA HIPOTÉTICA
**Severidad: MEDIA | Tipo: Legal/Marketing**

**Descripción:**
Cuando el usuario comparte el resultado, el texto dice:
```
"Retorno: +15.4%"
"Ganado: +$15,400"
```
Sin la palabra "simulación", "hipotético", o "proyección". El receptor puede interpretar esto como rendimiento real de una cuenta.

**Fix específico:**
- Agregar al texto de share: "[SIMULACIÓN] Retorno proyectado..."
- Incluir disclaimer completo en el share: "⚠️ Ilustración hipotética, no rendimiento real"
- Warning antes de compartir: "Este resultado es una simulación, no un rendimiento real"

---

## ISSUE 10 — PERFIL "DEFENSIVO" USA EMOJI IGUAL QUE "CONSERVADOR"
**Severidad: BAJA | Tipo: UX/Branding**

**Descripción:**
```dart
case TipoPerfil.conservador: return '🛡️';
case TipoPerfil.defensivo: return '🛡️‍🛡️';  // También usa shield
```
Ambos usan shield (🛡️). El "defensivo" usa variant pero es indistinguible en muchos renderizados.

**Fix específico:**
- Defensivo: usar 💵 o 🏦 (cash/banco)
- Conservador: mantener 🛡️

---

## RECOMENDACIÓN GENERAL

**NO LANZAR sin resolver:**
1. Issues 1, 2, 6, 8 (críticos — riesgo regulatorio)
2. Issues 3, 4 (materiales — credibilidad financiera)

**MINIMUM VIABLE FIX antes de launch:**
- Cambiar todo el copy de "Lo que habrías ganado" a "Proyección hipotética"
- Agregar disclaimer completo con nombre de entidad y jurisdicción
- Especificar fuente y periodo de los retornos históricos
- Remover o clarificar la sección "Recomendaciones" / "Mi coach"
- Mostrar retornos netos (descontando fees estimados)

---

## PRÓXIMOS PASOS
- [ ] Verificar si VERTIX tiene registro como RIA/advisor/SEC
- [ ] Obtener benchmark source document para los retornos
- [ ] Legal review por attorney especializado en securities law
- [ ] Test con reguladores si aplica en mercado objetivo (Ecuador/SBS)
