Feature: US-09 Estimación de vida útil de componentes

Scenario Outline: Cálculo predictivo exitoso con data suficiente
Given que el Gerente de Operaciones accede al panel de diagnóstico de la maquinaria
And el motor cuenta con <volumen_datos> de datos históricos
When el algoritmo de Machine Learning procesa la información
Then el sistema debe mostrar <resultado_estimado> de vida útil restante en pantalla.

Examples:
  | volumen_datos   | resultado_estimado                              |
  | "más de 30 días" | "la cantidad de días estimados"                 |
  | "menos de 7 días"  | "el mensaje 'Calculando estimación inicial...'" |