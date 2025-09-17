# Video: BPO - RFC High Value (Mercado Libre)

## Objetivo
Explicar la iniciativa High Value: segmentación, modelo de recomendación, flujo, observabilidad y fechas clave.

## Tono y estilo
- Claro, directo y orientado a negocio-producto.
- Visual alineado a UI Mercado Libre: tipografía, colores y componentes.
- Duración objetivo: 90–120s.

## Guion (locución)
[0:00–0:06]
High Value es una nueva solución pensada para nuestros usuarios de mayor valor en Mercado Libre.

[0:06–0:16]
Identificamos a estos usuarios como Active Buyer High: con actividad sostenida y 10 o más compras en los últimos 180 días.

[0:16–0:28]
Nuestro objetivo: recomendar el medio de pago con mayor probabilidad de aprobación y mínima fricción, para maximizar la conversión de este segmento.

[0:28–0:45]
¿Cómo lo hacemos? En el Step 1 calculamos puntajes por medio de pago considerando dos señales personales del usuario en los últimos 180 días: frecuencia de uso y tasa de aprobación.

[0:45–0:58]
La frecuencia proviene del historial de compras vía fraud-bank-approval. La aprobación se obtiene desde approval, y si hay errores, usamos un fallback configurado en Fury Config. El campo reason_score indica si un cero es legítimo o por limitación técnica.

[0:58–1:08]
En próximos pasos exploraremos alternativas como modelos de Machine Learning o LLMs y nuevas señales para enriquecer la recomendación.

[1:08–1:20]
En el flujo general, si el usuario cumple las condiciones de High Value, ejecutamos esta solución y un experimento decide entre los modelos actuales y High Value para puntuar medios de pago.

[1:20–1:33]
Para usuarios que no son High Value, mantenemos el comportamiento actual definido por scoring_model_selector. No participan del nuevo experimento.

[1:33–1:45]
Medimos todo en DataDog: aplicabilidad y control de encendido para garantizar observabilidad y rollout seguro.

[1:45–1:55]
Fechas clave: 15 de septiembre, iniciativa lista. 16, demo con whitelist. 22, encendido en producción.

[1:55–2:00]
High Value: aprobación con mínima fricción para nuestros usuarios más valiosos.

## Notas visuales por bloque
- Usar componentes nativos de UI Meli: barras superiores, tarjetas, chips, tablas compactas.
- Animaciones sutiles: fade, slide, count-up.
- Íconos: compras, tarjeta, escudo de aprobación, reloj 180d, experimento A/B, métricas.
