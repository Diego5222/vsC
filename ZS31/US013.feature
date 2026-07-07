Feature: US-13 Alerta visual y sonora de riesgo crítico en cabina

Scenario Outline: Alarma intrusiva por fallo inminente
Given que el motor de la IA detecta una falla inminente de nivel crítico
And la tablet del operador se encuentra en <configuracion_audio>
When la notificación de riesgo llega al dispositivo de la cabina
Then la aplicación debe reproducir una alarma al <volumen_reproduccion>.

Examples:
  | configuracion_audio | volumen_reproduccion    |
  | "modo silencio"     | "volumen máximo (100%)" |