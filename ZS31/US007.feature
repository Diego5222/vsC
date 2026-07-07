Feature: US-07 Visualización de temperatura de alto contraste

Scenario Outline: Legibilidad automática en condiciones de riesgo
Given que el operador visualiza la temperatura en la tablet
And el valor registrado <nivel_temperatura> el límite de seguridad
When el sistema recibe la alerta de temperatura
Then la tipografía de los números debe cambiar a <color_tipografia>.

Examples:
  | nivel_temperatura | color_tipografia               |
  | "supera (>90°C)"  | "color rojo de alto contraste" |
  | "se mantiene bajo"  | "color estándar"               |