# Predicados mitologicos

Son predicados **tan generales** que parecen hacer magia porque la misma definición sirve para varios modos (concantenar o partir, insertar o enumerar posiciones). Casi todos se scriben con dos cláusulas Horn - hecho + paso recursivo - y el árbol SLD se encarga del restp. `append/3`, `maplist/3` y `permutacion/2` son el puente con `mapcar` y las listas de Lisp: misma idea, otro motor.

## Ejemplos

1. `maplist`: El predicado **maplist** aplica un predicado a cada elemento de una lista y genera una listra transformada.

    ```prolog
    maplist(_, [], []).
    maplist(Predicado, [H1|T1], [H2|T2]) :- 
        call(Predicado, H1, H2), maplist(Predicado, T1, T2).
    ```

    Ejemplo: Calcular el cuadrado de cada numero en una lista.

    ```prolog
    cuadrado(X, Y) :- Y is X * X.
    ?- maplist(cuadrado, [1, 2, 3], Resultados).
    % Resultados = [1, 4, 9].
    ```

2. `permutacion`: Genera todas las permutaciones posibles de una lista.

   ```prolog
   permutacion([], []).
   permutacion([H|T], P) :- permutacion(T, R), insertar(H, R, P).
   insertar(X, L, [X|L]).
   insertar(X, [H|T], [H|R]) :- insertar(X, T, R).
   ```

    Ejemplo: Enumerar las permutaciones de una lista.

    ```prolog
    ?- permutacion([1, 2, 3], P).
   % P = [1, 2, 3];
   % P = [1, 3, 2];
   % P = [2, 1, 3];
   ```

3. `append`: El predicado append combina dos listas en una o las divide en dos partes.

    ```prolog
    append([], L, L).
    append([H|T], L, [H|R]) :-
        append(T, L, R).
    ```

    Ejemplo: Concatenar listas

    ```prolog
    ?- append([1, 2], [3, 4], Resultado).
    % Resultado = [1, 2, 3, 4].
    ```

    Ejemplo: Dividr una lista en dos partes.

    ```prolog
    ?- append(L1, L2, [1, 2, 3]).
    % L1 = [];
    % L2 = [1, 2, 3];
    % L1 = [1];
    % L2 = [2, 3];
    ```
