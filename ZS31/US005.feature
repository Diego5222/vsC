Feature: US-05 Visualización de telemetría en tiempo real

Scenario Outline: Actualización de datos de baja latencia
Given que el Ingeniero de Mantenimiento está visualizando el dashboard de una máquina encendida
And el sensor transmite un <evento_transmision>
When la plataforma recibe la información
Then los gráficos deben actualizarse en <tiempo_respuesta> sin recargar la página web.

Examples:
  | evento_transmision       | tiempo_respuesta      |
  | "nuevo paquete de datos" | "menos de 2 segundos" |