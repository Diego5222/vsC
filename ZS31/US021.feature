Feature: US-21 Registro de inspecciones en modo offline

Scenario Outline: Guardado local de formulario sin red
Given que el Técnico de Mantenimiento se encuentra en el socavón
And el dispositivo móvil detecta una señal de red <estado_red>
When el técnico presiona el botón Guardar Inspección
Then la aplicación debe almacenar los datos en la <tipo_almacenamiento> de forma segura.

Examples:
  | estado_red               | tipo_almacenamiento            |
  | "nula (sin WiFi ni datos)" | "base de datos local (SQLite)" |