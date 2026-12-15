%=====================================================================
% SISTEMA EXPERTO: ACIDO URICO ALTO Y CANCER DE PIEL
% Uso educativo: NO sustituye una valoracion medica profesional.
% Para iniciar: ?- consulta.
%=====================================================================

:- discontiguous sintomade/2.
:- discontiguous causade/2.

%---------------------------------------------------------------------
% 1. ENFERMEDADES
%---------------------------------------------------------------------
enfermedad(acido_urico).
enfermedad(cancer_piel).

nombre(acido_urico, 'Acido urico alto (hiperuricemia / gota)').
nombre(cancer_piel, 'Cancer de piel').

%---------------------------------------------------------------------
% 2. SINTOMAS:  sintomade(Sintoma, Enfermedad)
%---------------------------------------------------------------------
% Acido urico alto
sintomade(dolor_articulaciones,     acido_urico).
sintomade(dolor_dedo_gordo_pie,     acido_urico).
sintomade(hinchazon_articulacion,   acido_urico).
sintomade(enrojecimiento,           acido_urico).
sintomade(sensacion_calor,          acido_urico).
sintomade(rigidez_articular,        acido_urico).
sintomade(dolor_nocturno_intenso,   acido_urico).
sintomade(nodulos_bajo_piel,        acido_urico).

% Cancer de piel
sintomade(lunar_que_cambia,         cancer_piel).
sintomade(mancha_asimetrica,        cancer_piel).
sintomade(bordes_irregulares,       cancer_piel).
sintomade(color_variado,            cancer_piel).
sintomade(diametro_mayor_6mm,       cancer_piel).
sintomade(herida_que_no_cicatriza,  cancer_piel).
sintomade(sangrado_en_lesion,       cancer_piel).
sintomade(bulto_brillante,          cancer_piel).
sintomade(costra_o_escama,          cancer_piel).
sintomade(comezon_en_lunar,         cancer_piel).

%---------------------------------------------------------------------
% 3. CAUSAS / FACTORES DE RIESGO:  causade(Causa, Enfermedad)
%---------------------------------------------------------------------
% Acido urico alto
causade(dieta_rica_en_purinas,      acido_urico).  % carnes rojas, visceras, mariscos
causade(consumo_de_alcohol,         acido_urico).  % sobre todo cerveza
causade(bebidas_azucaradas,         acido_urico).  % fructosa
causade(obesidad,                   acido_urico).
causade(insuficiencia_renal,        acido_urico).
causade(deshidratacion,             acido_urico).
causade(uso_de_diureticos,          acido_urico).
causade(predisposicion_genetica,    acido_urico).

% Cancer de piel
causade(exposicion_excesiva_al_sol, cancer_piel).  % radiacion UV
causade(quemaduras_solares,         cancer_piel).
causade(camas_de_bronceado,         cancer_piel).
causade(piel_clara,                 cancer_piel).
causade(muchos_lunares,             cancer_piel).
causade(historial_familiar,         cancer_piel).
causade(sistema_inmune_debil,       cancer_piel).
causade(exposicion_a_arsenico,      cancer_piel).

%---------------------------------------------------------------------
% 4. MEDICAMENTOS:  medicinade(Medicamento, Enfermedad)
%---------------------------------------------------------------------
medicinade(alopurinol,              acido_urico).
medicinade(febuxostat,              acido_urico).
medicinade(colchicina,              acido_urico).  % crisis agudas
medicinade(aines,                   acido_urico).  % antiinflamatorios (ej. naproxeno)

medicinade(imiquimod_crema,         cancer_piel).
medicinade(fluorouracilo_topico,    cancer_piel).
medicinade(inmunoterapia,           cancer_piel).
medicinade(quimioterapia,           cancer_piel).

%---------------------------------------------------------------------
% 5. TRATAMIENTOS NO FARMACOLOGICOS:  tratamientode(Tratamiento, Enfermedad)
%---------------------------------------------------------------------
tratamientode(dieta_baja_en_purinas,  acido_urico).
tratamientode(hidratacion_abundante,  acido_urico).
tratamientode(reducir_alcohol,        acido_urico).
tratamientode(bajar_de_peso,          acido_urico).
tratamientode(reposo_y_hielo,         acido_urico).

tratamientode(cirugia_de_escision,    cancer_piel).
tratamientode(cirugia_mohs,           cancer_piel).
tratamientode(criocirugia,            cancer_piel).
tratamientode(radioterapia,           cancer_piel).
tratamientode(proteccion_solar,       cancer_piel).

%---------------------------------------------------------------------
% 6. ESPECIALISTAS:  especialistade(Especialista, Enfermedad)
%---------------------------------------------------------------------
especialistade(reumatologo,  acido_urico).
especialistade(nefrologo,    acido_urico).
especialistade(dermatologo,  cancer_piel).
especialistade(oncologo,     cancer_piel).

%=====================================================================
% REGLAS
%=====================================================================

% Lista de sintomas / causas / medicinas / tratamientos de una enfermedad
sintomas_de(E, L)      :- findall(S, sintomade(S, E), L).
causas_de(E, L)        :- findall(C, causade(C, E), L).
medicinas_de(E, L)     :- findall(M, medicinade(M, E), L).
tratamientos_de(E, L)  :- findall(T, tratamientode(T, E), L).
especialistas_de(E, L) :- findall(X, especialistade(X, E), L).

% Cantidad total de sintomas de una enfermedad
cant_sintomas(E, N) :- sintomas_de(E, L), length(L, N).

% Cuantos de los sintomas del paciente coinciden con la enfermedad
coincidencias(Sintomas, E, N) :-
    enfermedad(E),
    findall(S, (member(S, Sintomas), sintomade(S, E)), L),
    length(L, N).

% Porcentaje de probabilidad segun los sintomas del paciente
diagnostico(Sintomas, E, Porcentaje) :-
    coincidencias(Sintomas, E, N),
    cant_sintomas(E, T),
    T > 0,
    Porcentaje is N * 100 / T.

% Receta segun sintoma: que medicina corresponde si tengo cierto sintoma
recetade(M, S) :- sintomade(S, E), medicinade(M, E).

% Que especialista atiende cierto sintoma
atiende_especialista(Esp, S) :- sintomade(S, E), especialistade(Esp, E).

% Informacion completa para una enfermedad
mereceta(Esp, M, E) :- medicinade(M, E), especialistade(Esp, E).

% Un diagnostico se considera probable si coincide con >= 40% de sintomas
probable(Sintomas, E) :- diagnostico(Sintomas, E, P), P >= 40.

%=====================================================================
% INTERFAZ INTERACTIVA
%=====================================================================

% Lista de todos los sintomas distintos
todos_los_sintomas(L) :- setof(S, E^sintomade(S, E), L).

% Pregunta si/no. Responder con:  s.  o  n.
pregunta_si(S) :-
    format("¿Presenta ~w? (s/n): ", [S]),
    read(R),
    R == s.

% Recolecta los sintomas del paciente
preguntar_sintomas(Lista) :-
    todos_los_sintomas(Todos),
    findall(S, (member(S, Todos), pregunta_si(S)), Lista).

% Punto de entrada
consulta :-
    nl, writeln('=== SISTEMA EXPERTO: ACIDO URICO / CANCER DE PIEL ==='),
    writeln('Responda con  s.  o  n.  (con punto final)'), nl,
    preguntar_sintomas(Sintomas),
    nl, writeln('--- RESULTADOS ---'),
    diagnosticar(Sintomas).

% Version no interactiva:  ?- diagnosticar([hinchazon_articulacion, enrojecimiento]).
diagnosticar(Sintomas) :-
    forall(enfermedad(E),
           ( diagnostico(Sintomas, E, P),
             nombre(E, Nombre),
             format("~w: ~1f% de coincidencia~n", [Nombre, P]) )),
    ( \+ ( enfermedad(E), probable(Sintomas, E) )
    -> writeln('Ninguna enfermedad es probable con los sintomas dados.')
    ;  forall(( enfermedad(E), probable(Sintomas, E) ),
              detalle(E)) ),
    nl,
    writeln('Aviso: este sistema es educativo; consulte a un medico.').

detalle(E) :-
    nombre(E, Nombre),
    nl, format("** Posible: ~w **~n", [Nombre]),
    causas_de(E, C),        format("Causas:         ~w~n", [C]),
    medicinas_de(E, M),     format("Medicamentos:   ~w~n", [M]),
    tratamientos_de(E, T),  format("Tratamientos:   ~w~n", [T]),
    especialistas_de(E, X), format("Especialistas:  ~w~n", [X]).

%=====================================================================
% CONSULTAS DE EJEMPLO
%=====================================================================
% ?- sintomade(S, acido_urico).            % sintomas del acido urico
% ?- causade(C, cancer_piel).              % causas del cancer de piel
% ?- medicinade(M, acido_urico).           % medicamentos
% ?- tratamientode(T, cancer_piel).        % tratamientos
% ?- sintomade(hinchazon_articulacion, E). % a que enfermedad pertenece
% ?- recetade(M, bulto_brillante).         % medicina segun sintoma
% ?- atiende_especialista(X, enrojecimiento).
% ?- diagnostico([lunar_que_cambia, bordes_irregulares, sangrado_en_lesion], cancer_piel, P).
% ?- diagnosticar([dolor_articulaciones, hinchazon_articulacion, sensacion_calor]).
% ?- consulta.