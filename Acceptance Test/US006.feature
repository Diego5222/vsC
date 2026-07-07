Feature: US-06 Indicador simplificado de estado para el operador

Scenario Outline: Cambio de estado visual para el operador
Given que el Operador de Maquinaria mantiene la aplicación abierta en la cabina
And los componentes mecánicos se encuentran en <estado_parametros>
When el sistema procesa el estado general del equipo
Then la interfaz debe mostrar únicamente un círculo luminoso de <color_indicador>.

Examples:
  | estado_parametros     | color_indicador |
  | "parámetros normales" | "color verde"   |
  | "riesgo o anomalía"   | "color rojo"    |