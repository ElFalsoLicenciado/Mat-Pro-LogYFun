(defparameter *arbol*
    '(es-aleman                                                                      ; Es aleman?
        (si                                                                             ; Si es aleman: Tiger I, Jagdtiger, Pz IV y Stug III 
            (es-pesado                                                                  ; Es pesado?
                (si                                                                         ; Si es pesado: Tiger I o Jagdtiger
                    (es-cazacarros                                                          ; Es cazacarros?
                        (si jagdtiger)                                                          ; Si es cazacarros: Jagdtiger
                        (no tiger-i)))                                                          ; No es cazacarros: Tiger 1
                (no                                                                         ; No es pesado: Stug III, Panzer IV y Panther
                    (es-cazacarros                                                          ; Es cazacarros?
                        (si stug-iii)                                                           ; Si es cazacarros: Stug III
                        (no                                                                     ; No es cazacarros: Panther o Panzer IV
                            (despues-del-42                                                     ; Despues del 42?
                                (si panther)                                                        ; Si: Panther
                                (no panzer-iv)))))))                                                ; No: Panzer IV
        (no                                                                             ; No es aleman: M4 Sherman, Sherman Firefly, T-34, KV-1, SU-152, Churchill y M10 
            (es-americano                                                               ; Es americano?                                  
                (si                                                                         ; Si es americano: M4 Sherman o M10
                    (es-cazacarros                                                          ; Es cazacarros?
                        (si m10)                                                                ; Si es cazacarros: M10
                        (no m4-sherman)))                                                       ; No es cazacarros: M4 Sherman
                (no                                                                         ; No es americano: Sherman Firefly ,T-34, KV-1, SU-152 o Churchill
                    (es-ruso                                                                ; Es ruso?
                        (si                                                                     ; Si es ruso: T-34, KV-1 y SU-152
                            (es-pesado                                                          ; Es pesado?
                                (si                                                                 ; Si es pesado: KV-1 y SU-152
                                    (es-cazacarros                                                  ; Es cazacarros?
                                        (si su-152)                                                     ; Si es cazacarros: SU-152
                                        (no kv-1)))                                                     ; No es cazacarros: KV-1
                                (no t-34)))                                                         ; No es pesado: T-34
                        (no                                                                     ; No es ruso: Sherman Firefly o Churchill 
                            (es-pesado
                                (si churchill)
                                (no sherman-firefly)))))))))

; NODOS Y SUS CADENAS PARA IMPRIMIR (Declaracion global)
(defparameter *preguntas*
  '((es-aleman       . "¿Es un tanque alemán?")
    (es-americano    . "¿Es un tanque estadounidense?")
    (es-ruso         . "¿Es un tanque soviético?")
    (es-pesado       . "¿Es un tanque pesado?")
    (es-cazacarros   . "¿Es un cazacarros (sin torreta)?")
    (despues-del-42  . "¿Entró en servicio después de 1942?")))

; HOJAS Y SUS CADENAS A IMPRIMIR (Declaracion global)
(defparameter *tanques*
  '((tiger-i         . "Tiger I")
    (jagdtiger       . "Jagdtiger")
    (stug-iii        . "StuG III")
    (panther         . "Panther")
    (panzer-iv       . "Panzer IV")
    (m4-sherman      . "M4 Sherman")
    (m10             . "M10")
    (t-34            . "T-34")
    (kv-1            . "KV-1")
    (su-152          . "SU-152")
    (churchill       . "Churchill")
    (sherman-firefly . "Sherman Firefly")))

; FUNCION PARA OBTENER CADENAS
(defun obtener-cadena (clave tabla)
    ; El or devuelve el valor de la primera expresión que no sea NIL.
    ; Primero  busca el valor de la clave para imprimir dicho valor, sino la encuentra, imprime la clave
    (or (cdr (assoc clave tabla))
        (string clave)))

; GUARDAR EL ARBOL PARA MANIPULARLO
(defun raiz(arabol)
    (car arabol ))

; OBTENER UN SUB-ARBOL DE UN ARBOL
(defun sub-arabol (arabol atributo)
    ; (atributo -->valor<--). Obtener el valor de
    (second 
        ; el atributo especificado. Para eso se quita el nodo raiz.
        (assoc atributo (cdr arabol))))

; VERIFICAR QUE EL NODO ES UNA HOJA
(defun es-hoja (arabol)
    (atom arabol))


; FUNCION PARA REALIZAR LA PREGUNTA Y RECIBIR EL INPUT DEL USUARIO.
; CICLO QUE SE REPITE SI LA RESPUESTA NO SE ENCUENTRA ENTRE LAS OPCIONES.
(defun responder (pregunta)
  (loop
    ; Imprime primero la pregunta y luego (si/no)
    (format t "~a (si/no): " pregunta)
    (finish-output)
    ; Pasar todas las letras a minusculas y quitar espacios
    (let ((resp (string-downcase (string-trim " " (read-line)))))
      (cond ((member resp '("si" "sí" "s")           :test #'string=) (return 'si))
            ((member resp '("no" "n")                :test #'string=) (return 'no))
            ((member resp '("exit" "close" "q")      :test #'string=) (exit))
            (t (format t "Por favor responde si o no.~%"))))))

; FUNCION DE RECORRIDO DEL ARBOL. MANDA A LLAMAR A LAS FUNCIONES DE:
; es-hoja (Verificar si terminamos de recorrer el arbol)
; obtener-cadena (En base a que atributo nos encontramos en el arbol, obtener su cadena correspondiente)
; sub-arbol (Al ir recorriendo el arbol, se debe ir haciendo mas chico, ya seria mas dificil si usaramos el mismo arbol y guardaramos las instrucciones de recorrido)
(defun jugar (&optional (arbol *arbol*))
  (if (es-hoja arbol)
      ; Caso verdadero: Se llego a una hoja del arbol, se imprime la adivinacion. 
      (format t "~%¡Tu tanque es: ~a!~%" (obtener-cadena arbol *tanques*))
      ; Caso falso: Se sigue recorriendo el arbol, para ello se obtiene la pregunta.
      ; Primero, se realiza la pregunta y espera su respuesta: si/no
      (let* ((pregunta (obtener-cadena (raiz arbol) *preguntas*))
             ; En base a la respuesta, se obtiene el subarbol que deriva de esa respuesta.
             (rama     (responder pregunta)))
        ; Volvemos a empezar de nuevo mandando el sub-arbol.
        (jugar (sub-arabol arbol rama)))))
