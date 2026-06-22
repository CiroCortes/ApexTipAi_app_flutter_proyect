# Especificaciones MVP: ApexTip AI (Flutter App para Android)

Este documento define la arquitectura, diseño y conexión para el desarrollo de la aplicación móvil de **ApexTip AI** desarrollada en Flutter (exclusivamente orientada a Android para el MVP).

## 1. Conexión Backend <-> Dispositivo Físico

Ya que conectarás **tu teléfono físico a la computadora para el desarrollo**, NO puedes usar `localhost` ni `10.0.2.2`. Existen dos formas de conectar el teléfono al backend de FastAPI (`uvicorn`) que corre en tu PC:

**Opción A (Recomendada: ADB Reverse Port Forwarding):**
Conecta tu teléfono por cable USB y ejecuta este comando en tu terminal:
```bash
adb reverse tcp:8000 tcp:8000
```
Con esto, tu app en el teléfono podrá apuntar directamente a `http://localhost:8000` o `http://127.0.0.1:8000` y todo el tráfico será redirigido mágicamente a tu computadora.

**Opción B (Usar la IP Local):**
Asegúrate de que el teléfono y tu PC estén en la misma red Wi-Fi. 
1. Obtén la IP de tu PC (ejecuta `ipconfig` en la terminal, busca la dirección IPv4, ej: `192.168.1.50`).
2. En tu app de Flutter, apunta el backend a: `http://192.168.1.50:8000`.
*(Nota: Debes arrancar tu backend con `uvicorn app.main:app --host 0.0.0.0 --port 8000` para que acepte conexiones externas de la red).*

### Endpoints Principales a Consumir
```http
GET /api/v1/ai/predictions?date=2026-06-21
```
*Respuesta:* Retorna los partidos del día y sus datos completos.

## 2. Diseño de la Interfaz de Usuario (UI) - Android

La App debe transmitir una sensación "Premium", institucional y matemática. 
**Esquema de Colores:** Dark Mode obligatorio (Negros y grises profundos), acentos en dorado para datos Premium, y toques de verde neón para victorias y ganancias.

### Pantalla Principal (Home / Feed)
- **Selector de Días (Rolling Window):** Menú horizontal (Tabs) en la parte superior para navegar entre Hoy, Mañana, y los próximos 4 días.
- **Lista de Tarjetas (Matches):**
  - Mostrar equipos, liga y el **Apex Velocity**.
  - **Etiqueta de Tier:** "Premium" (dorado) o "Free" (gris).
  - **Estado del Pick:**
    - Si `status == 'unconfirmed'`: Mostrar un Ícono de Candado 🔒 y el texto *"Confirmando 60 mins antes del partido"*. Ocultar el pick para generar misterio y evitar que la gente apueste a ciegas antes de que validemos las cuotas.
    - Si `status == 'pending'`: Mostrar el Pick abiertamente (ej. *Match Winner - Home a cuota 1.85*).
    - Si `status == 'won' / 'lost'`: Mostrar un ✅ verde o una ❌ roja.

> **🌟 TOP MATCHES:** Si un partido tiene `is_top_match = True` (ej. Mundial, Champions), ponle una etiqueta destellante para captar la atención de los usuarios gratuitos.

### Pantalla de Detalle (Radiografía Apex)
Al tocar un partido `pending`, el usuario entra a la "Radiografía":
1. **Gráfico Radar / Barras de Progreso:** 
   Grafica los porcentajes entregados por Gemini:
   - Match Winner: `confidence_winner` %
   - Over de Goles: `confidence_over` %
   - Corners: `confidence_corners` %
   - Ambos Anotan: `confidence_btts` %
2. **Análisis de la IA:** Un recuadro elegante de texto con el campo `ai_justification`, detallando las "Trampas de Las Vegas", líneas de dinero y el Apex Velocity.

## 3. Lógica Comercial (Reglas de Oro en Flutter)

1. **Ocultamiento de Picks:** La aplicación NUNCA debe mostrar el resultado principal de un partido Premium a un usuario que no ha pagado. Mostrar un *Paywall* con un candado.
2. **Paciencia:** Nadie, ni siquiera los usuarios Premium, deben ver el pronóstico mientras el estado sea `unconfirmed`. La excusa oficial es *"La IA está evaluando posibles lesiones de última hora y caídas de cuotas"*.

## 4. Opciones de Arquitectura
Para mayor facilidad y actualizaciones en tiempo real (Sockets), considera usar el SDK `supabase-flutter` conectando la App móvil **directamente a tu base de datos de Supabase**, ignorando el backend en FastAPI para tareas de solo lectura. Así, cuando el Cronjob actualice un partido, la pantalla del usuario en Android se actualizará sola sin que toque ningún botón.
