# Akinator en Lisp

Para este proyecto, se pidió la realización de un programa el cual funcione como un Akinator en base a una temática. 

## Elección de temática

Como elección para la temática de los personajes, se eligió los tanques de guerra, especialmente de la Segunda Guerra Mundial. De estos se eligieron 12 vehículos diferentes que comparten una que otra característica. Hay un total de 6 preguntas para diferenciar los vehículos, aunque no todas se usan para adivinar un vehículo.

## Solución del problema

Akinator te va realizando preguntas, en base a la respuesta se muestran diferentes preguntas hasta llegar a tu respuesta. 

| Es aleman | Es americano | Es ruso | Es pesado | Es cazacarros | Despues del '42 | Tanque          |
| --------- | ------------ | ------- | --------- | ------------- | --------------- | --------------- |
| 1         | —            | —       | 1         | 0             | —               | Tiger I         |
| 1         | —            | —       | 0         | 0             | 1               | Panther         |
| 1         | —            | —       | 0         | 0             | 0               | Panzer IV       |
| 1         | —            | —       | 0         | 1             | —               | Stug III        |
| 1         | —            | —       | 1         | 1             | —               | Jagdtiger       |
| 0         | 1            | —       | —         | 0             | —               | M4 Sherman      |
| 0         | 0            | 0       | 0         | —             | —               | Sherman Firefly |
| 0         | 0            | 1       | 0         | —             | —               | T-34            |
| 0         | 0            | 1       | 1         | 0             | —               | KV-1            |
| 0         | 0            | 1       | 1         | 1             | —               | SU-152          |
| 0         | 0            | 0       | 1         | —             | —               | Churchill       |
| 0         | 1            | —       | —         | 1             | —               | M10             |

## Arbol de decisiones

![](../arbol%20de%20decisiones.svg)