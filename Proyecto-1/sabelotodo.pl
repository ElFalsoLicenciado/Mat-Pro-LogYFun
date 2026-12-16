eliza:-	writeln('Hola , mi nombre es  Eliza tu  chatbot,
	por favor ingresa tu consulta,
	usar solo minúsculas sin . al final:'),
	writeln('Escribe ayuda para ver ejemplos de lo que puedo responder.'),
	readln(Input),
	eliza(Input),!.
eliza(Input):- Input == ['Adios'],
	writeln('Adios. espero poder verte ayudado.'), !.
eliza(Input):- Input == ['Adios', '.'],
	writeln('Adios. espero poder verte ayudado.'), !.
eliza(Input):- Input == [adios],
	writeln('Adios. espero poder verte ayudado.'), !.
eliza(Input):- Input == [adios, '.'],
	writeln('Adios. espero poder verte ayudado.'), !.
eliza(Input) :-
	template(Stim, Resp, IndStim),
	match(Stim, Input),
	replace0(IndStim, Input, 0, Resp, R),
	imprimir(R),
	readln(Input1),
	eliza(Input1), !.

template([hola, mi, nombre, es, s(_), '.'], ['Hola', 0, 'como', estas, tu, '?'], [4]).
template([buendia, mi, nombre, es, s(_), '.'], ['buen dia', 'Como', estas, tu, 0, '?'], [4]).

template([hola, ',', mi, nombre, es, s(_), '.'], ['Hola', 0, 'Como', estas, tu, '?'], [5]).
template([buendia, ',', mi, nombre, es, s(_), '.'], ['Buendia', 'Como', estas, tu, 0, '?'], [5]).

template([hola, _], ['Hola', 'como', estas, tu, '?'], []).
template([buendia, _], ['Buendia', 'Como', estas, tu, '?'], []).

template([hola, s(_), yo, soy, s(_),'.'], [hola , 0, yo, soy , 1, '?'], [1, 4]).
template([yo, 'te' ,s(_), '.'], [why, do, you, 0, me ,'?'], [1]).
template([yo, soy, s(_),'.'], [porque, eres, 0, '?'], [2]).

template([te, gustan, las, s(_), _], [flagLike], [3]).
template([te, gustan, los, s(_), _], [flagLike], [3]).

template([te, gusta, s(_), _], [flagDo], [2]).
template([que, eres, tu, s(_)], [flagIs], [2]).
template([eres, s(_), '?'], [flagIs], [1]).

template([como, estas, tu, '?'], [yo, estoy, bien, ',', gracias, por, preguntar, '.'], []).

template([yo, pienso, que, _], [bueno, esa, es, tu, opinion], []).
template([porque, _], [esa, no, es, una, buena, razon, '.'], []).
template([i, have, s(_), with, s(_), '.'], ['You', have, to, deal, with, your, 0, and, your, 1, in, a, mature, way, '.'], [2, 4]).
template([i, s(_),  _], [i, can, recommend, you, a, book, about, that, issue], []).
template([please, s(_), _], ['No', i, can, not, help, ',', i, am, just, a, machine], []). 
template([tell, me, a, s(_), _], ['No', i, can, not, ',', i, am, bad, at, that], []).

template([my, name, is, _, s(_)], [but, everybody, calls, me, 0],[4]).
template([quiero, comer, s(_), y, beber, s(_), _], [al, chile, tu, 0, y, 1, saben, culero], [2,5]).
template([has, escuchado, a, s(_), s(_)],[no, 1, jamas, he, escuchado, a, 0],[3,4]).
template([mi, proposito, en, la, vida, es, s(_)], [waows, 0, suena, genial], [6]).
template([tengo, s(_), 'años'], [waows, durante, 0, 'años', has, sido, un, desperdicio], [1]).
template([dame, s(_), de, s(_)], [altoke, 0, de, 1, pa, el, werito], [1,3]).
template([estoy, haciendo, s(_)], [0, wacala], [2]).
template([tengo, ganas, de, _ ,s(_)], [te, picho, unos, 0, mi, carnal], [4]).
template([estoy, haciendo, _], [wacala], []).
template([me, llamo, s(_), y, soy, s(_)], [tu, te, llamas, 1, y, eres, xd], [2,5]).
template([me, debes, s(_)], [0, varos, '?', sacate, a, volar], [2]).

template([quien, es, el, padre, de, s(_)], [flagFam, padre], [5]).
template([quien, es, la, madre, de, s(_)], [flagFam, madre], [5]).
template([quienes, son, los, padres, de, s(_)], [flagFam, padres], [5]).
template([quienes, son, los, hijos, de, s(_)], [flagFam, hijos], [5]).
template([quienes, son, los, hermanos, de, s(_)], [flagFam, hermanos], [5]).
template([quienes, son, las, hermanas, de, s(_)], [flagFam, hermanas], [5]).
template([quienes, son, los, abuelos, de, s(_)], [flagFam, abuelos], [5]).
template([quienes, son, las, abuelas, de, s(_)], [flagFam, abuelas], [5]).
template([quienes, son, los, tios, de, s(_)], [flagFam, tios], [5]).
template([quienes, son, las, tias, de, s(_)], [flagFam, tias], [5]).
template([quienes, son, los, sobrinos, de, s(_)], [flagFam, sobrinos], [5]).
template([quienes, son, las, sobrinas, de, s(_)], [flagFam, sobrinas], [5]).

template([que, mascotas, tiene, s(_)], [flagMascotas], [3]).
template([cuales, son, las, mascotas, de, s(_)], [flagMascotas], [5]).
template([de, quien, es, s(_)], [flagDueno], [3]).
template([quien, es, el, dueno, de, s(_)], [flagDueno], [5]).
template([que, animal, es, s(_)], [flagTipo], [3]).

template([cuales, son, s(_), s(_), del, cancer, de, piel], [flagInfo, cancerpiel], [3]).
template([cuales, son, s(_), s(_), del, acido, urico], [flagInfo, acidourico], [3]).
template([cual, es, s(_), s(_), del, cancer, de, piel], [flagInfo, cancerpiel], [3]).
template([cual, es, s(_), s(_), del, acido, urico], [flagInfo, acidourico], [3]).
template([que, s(_), tiene, el, cancer, de, piel], [flagInfo, cancerpiel], [1]).
template([que, s(_), tiene, el, acido, urico], [flagInfo, acidourico], [1]).
template([que, s(_), hay, para, el, cancer, de, piel], [flagInfo, cancerpiel], [1]).
template([que, s(_), hay, para, el, acido, urico], [flagInfo, acidourico], [1]).
template([como, se, trata, el, cancer, de, piel], [flagInfo, cancerpiel, tratamientos], []).
template([como, se, trata, el, acido, urico], [flagInfo, acidourico, tratamientos], []).
template([como, me, cuido, del, cancer, de, piel], [flagInfo, cancerpiel, cuidados], []).
template([como, evito, el, cancer, de, piel], [flagInfo, cancerpiel, cuidados], []).
template([como, bajo, el, acido, urico], [flagInfo, acidourico, cuidados], []).
template([como, me, cuido, del, acido, urico], [flagInfo, acidourico, cuidados], []).
template([que, es, el, cancer, de, piel], [flagInfo, cancerpiel, descripcion], []).
template([que, es, el, acido, urico], [flagInfo, acidourico, descripcion], []).
template([por, que, da, el, cancer, de, piel], [flagInfo, cancerpiel, causas], []).
template([por, que, sube, el, acido, urico], [flagInfo, acidourico, causas], []).
template([por, que, me, sube, el, acido, urico], [flagInfo, acidourico, causas], []).

template([tengo, s(_)], [flagDiag], []).
template([siento, s(_)], [flagDiag], []).
template([me, duele, s(_)], [flagDiag], []).
template([me, salio, s(_)], [flagDiag], []).
template([me, aparecio, s(_)], [flagDiag], []).
template([mis, sintomas, son, s(_)], [flagDiag], []).
template([creo, que, tengo, s(_)], [flagDiag], []).

template([que, sintomas, conoces], [flagLista], []).
template([que, enfermedades, s(_)], ['Puedo', orientarte, sobre, 'cáncer de piel', y, 'ácido úrico alto', y, hablarte, de, mi, familia, '.'], []).
template([ayuda], ['Ejemplos: quienes son los hermanos de luis / quien es la madre de maria / quien es el padre de juan / quienes son los abuelos de carlos / quienes son los tios de luis / quienes son los sobrinos de pedro / que mascotas tiene luis / de quien es firulais / que sintomas tiene el cancer de piel / cuales son las causas del acido urico / como se trata el acido urico / tengo un lunar que sangra y me pica / que sintomas conoces. Familia: jose carmen ricardo lucia pedro ana miguel rosa elena sandra raul luis maria carlos diego sofia andres. Mascotas: firulais bola michi nemo rocky pelusa piolin'], []).

template([que], [so, jsjsjsjasdasdas, mamaste], []).
template([hey, just, wondering, you, got, your, photos, printed], [bogos,binted], []).
template([what], [alien], []).
template([arremangala, arrepujala, si], [arremangala, arrepujala, no], []).
template([arremangala], [arrepujala], []).

template(_, ['Please', explain, a, little, more, '.'], []). 

elizaLikes(X, R):- likes(X), R = ['Si', 'me', 'gustan', 'l@s' ,X].
elizaLikes(X, R):- \+likes(X), R = ['No', 'me', 'gustan', 'l@s', X].
likes(manzanas).
likes(ponis).
likes(zombies).
likes(tamales).
likes(maruchan).
likes(computadoras).
likes(trocas).

elizaDoes(X, R):- does(X), R = ['Si', 'yo', X, 'y', 'me', 'encanta'].
elizaDoes(X, R):- \+does(X), R = ['No', 'yo', 'no', 'soy', X ,'.', 'es', 'bien', 'dificil'].
does(estudiar).
does(cocinar).
does(chambear).
does(follar).
does(chupar).

elizaIs(X, R):- is0(X), R = ['Si', yo, soy, X].
elizaIs(X, R):- \+is0(X), R = ['No', 'yo', 'no', 'soy', X].
is0(boba).
is0(rara).
is0(buena).
is0(genial).
is0(feliz).
is0(ambigua).

hombre(jose).
hombre(ricardo).
hombre(pedro).
hombre(miguel).
hombre(raul).
hombre(luis).
hombre(carlos).
hombre(diego).
hombre(andres).

mujer(carmen).
mujer(lucia).
mujer(ana).
mujer(rosa).
mujer(elena).
mujer(sandra).
mujer(maria).
mujer(sofia).

padrede(jose, pedro).
padrede(jose, miguel).
padrede(jose, rosa).
padrede(ricardo, ana).
padrede(ricardo, elena).
padrede(pedro, luis).
padrede(pedro, maria).
padrede(pedro, carlos).
padrede(miguel, diego).
padrede(miguel, sofia).
padrede(raul, andres).

madrede(carmen, pedro).
madrede(carmen, miguel).
madrede(carmen, rosa).
madrede(lucia, ana).
madrede(lucia, elena).
madrede(ana, luis).
madrede(ana, maria).
madrede(ana, carlos).
madrede(sandra, diego).
madrede(sandra, sofia).
madrede(elena, andres).

mascota(firulais, perro).
mascota(bola, conejo).
mascota(michi, gato).
mascota(nemo, pez).
mascota(rocky, perro).
mascota(pelusa, gato).
mascota(piolin, pajaro).

mascotade(firulais, luis).
mascotade(bola, luis).
mascotade(michi, maria).
mascotade(nemo, carlos).
mascotade(rocky, miguel).
mascotade(pelusa, elena).
mascotade(piolin, carmen).

persona(X):- hombre(X).
persona(X):- mujer(X).

progenitor(X, Y):- padrede(X, Y).
progenitor(X, Y):- madrede(X, Y).

hermanode(X, Y):- padrede(P, X), padrede(P, Y), madrede(M, X), madrede(M, Y), X \== Y.
abuelode(X, Y):- progenitor(P, Y), progenitor(X, P).
tiode(X, Y):- progenitor(P, Y), hermanode(X, P).
sobrinode(X, Y):- tiode(Y, X).

relfam(padre, X, P):- padrede(X, P).
relfam(madre, X, P):- madrede(X, P).
relfam(padres, X, P):- progenitor(X, P).
relfam(hijos, X, P):- progenitor(P, X).
relfam(hermanos, X, P):- hermanode(X, P).
relfam(hermanas, X, P):- hermanode(X, P), mujer(X).
relfam(abuelos, X, P):- abuelode(X, P).
relfam(abuelas, X, P):- abuelode(X, P), mujer(X).
relfam(tios, X, P):- tiode(X, P).
relfam(tias, X, P):- tiode(X, P), mujer(X).
relfam(sobrinos, X, P):- sobrinode(X, P).
relfam(sobrinas, X, P):- sobrinode(X, P), mujer(X).

reltexto(padre, [el, padre], es).
reltexto(madre, [la, madre], es).
reltexto(padres, [los, padres], son).
reltexto(hijos, [los, hijos], son).
reltexto(hermanos, [los, hermanos], son).
reltexto(hermanas, [las, hermanas], son).
reltexto(abuelos, [los, abuelos], son).
reltexto(abuelas, [las, abuelas], son).
reltexto(tios, [los, tios], son).
reltexto(tias, [las, tias], son).
reltexto(sobrinos, [los, sobrinos], son).
reltexto(sobrinas, [las, sobrinas], son).

elizaFamilia(_, P, R):- \+ persona(P), mascota(P, _),
	R = [P, es, una, mascota, de, mi, familia, '.'].
elizaFamilia(_, P, R):- \+ persona(P), \+ mascota(P, _),
	R = ['No', conozco, a, P, en, mi, familia, '.'].
elizaFamilia(Rel, P, R):- persona(P),
	reltexto(Rel, T, V),
	findall(X, relfam(Rel, X, P), L),
	respuestafamilia(L, T, V, P, R).

respuestafamilia([], T, _, P, R):-
	append(T, [de, P], T1),
	R = ['No', tengo, registrado(s)|T1].
respuestafamilia([X|Xs], T, V, P, R):-
	coma([X|Xs], Lc),
	append(T, [de, P, V|Lc], T1),
	R = ['Segun', 'mis', 'informantes', ','|T1].

elizaMascotas(P, R):- \+ persona(P),
	R = ['No', conozco, a, P, en, mi, familia, '.'].
elizaMascotas(P, R):- persona(P),
	findall(M, mascotade(M, P), L),
	respuestamascotas(L, P, R).

respuestamascotas([], P, [P, no, tiene, mascotas, '.']).
respuestamascotas([X|Xs], P, R):-
	coma([X|Xs], Lc),
	R = [P, tiene, estas, mascotas, ':'|Lc].

elizaDueno(M, R):- \+ mascota(M, _),
	R = ['No', conozco, ninguna, mascota, llamada, M, '.'].
elizaDueno(M, R):- mascotade(M, D), mujer(D),
	R = ['La', 'dueña', de, M, es, D, '.'].
elizaDueno(M, R):- mascotade(M, D), hombre(D),
	R = ['El', 'dueño', de, M, es, D, '.'].

elizaTipo(M, R):- mascota(M, T),
	R = [M, es, un, T, '.'].
elizaTipo(M, R):- \+ mascota(M, _),
	R = ['No', conozco, ninguna, mascota, llamada, M, '.'].

nombre(cancerpiel, 'cáncer de piel').
nombre(acidourico, 'ácido úrico alto').

especialista(cancerpiel, 'un dermatólogo').
especialista(acidourico, 'un médico general o un reumatólogo').

descripcion(cancerpiel, 'Es el crecimiento anormal de las células de la piel, causado casi siempre por el daño de la luz ultravioleta. Los tipos más comunes son el carcinoma basocelular, el espinocelular y el melanoma, que es el más agresivo.').
descripcion(acidourico, 'Es un exceso de ácido úrico en la sangre (hiperuricemia), que se produce al descomponer unas sustancias llamadas purinas. Cuando forma cristales en las articulaciones causa gota y también puede formar cálculos en el riñón.').

sintomade(lunar, cancerpiel).
sintomade(mancha, cancerpiel).
sintomade(herida, cancerpiel).
sintomade(llaga, cancerpiel).
sintomade(costra, cancerpiel).
sintomade(sangra, cancerpiel).
sintomade(sangrado, cancerpiel).
sintomade(pica, cancerpiel).
sintomade(picazon, cancerpiel).
sintomade(bulto, cancerpiel).
sintomade(escamas, cancerpiel).
sintomade(irregular, cancerpiel).
sintomade(asimetrico, cancerpiel).
sintomade(oscuro, cancerpiel).
sintomade(crece, cancerpiel).
sintomade(cambia, cancerpiel).

sintomade(hinchazon, acidourico).
sintomade(hinchado, acidourico).
sintomade(inflamacion, acidourico).
sintomade(inflamado, acidourico).
sintomade(enrojecimiento, acidourico).
sintomade(rojo, acidourico).
sintomade(calor, acidourico).
sintomade(rigidez, acidourico).
sintomade(tofos, acidourico).
sintomade(piedras, acidourico).
sintomade(dedo, acidourico).
sintomade(articulacion, acidourico).
sintomade(articulaciones, acidourico).
sintomade(rodilla, acidourico).
sintomade(tobillo, acidourico).

sintomatexto(cancerpiel, 'lunar que cambia de tamaño o de color').
sintomatexto(cancerpiel, 'lunar asimétrico con bordes irregulares').
sintomatexto(cancerpiel, 'mancha o bulto rojizo o brillante').
sintomatexto(cancerpiel, 'herida o llaga que no cicatriza').
sintomatexto(cancerpiel, 'costras o escamas que sangran').
sintomatexto(cancerpiel, 'picazón o sangrado en una lesión de la piel').

sintomatexto(acidourico, 'muchas veces no da síntomas').
sintomatexto(acidourico, 'dolor intenso y repentino en una articulación, sobre todo en el dedo gordo del pie').
sintomatexto(acidourico, 'hinchazón y enrojecimiento de la articulación').
sintomatexto(acidourico, 'calor y rigidez en la zona afectada').
sintomatexto(acidourico, 'bultos duros bajo la piel llamados tofos').
sintomatexto(acidourico, 'dolor en la espalda baja por cálculos renales').

causade(cancerpiel, 'exposición excesiva al sol').
causade(cancerpiel, 'uso de camas de bronceado').
causade(cancerpiel, 'quemaduras solares frecuentes, sobre todo en la infancia').
causade(cancerpiel, 'piel clara con pocas defensas contra el sol').
causade(cancerpiel, 'tener muchos lunares').
causade(cancerpiel, 'antecedentes familiares de cáncer de piel').
causade(cancerpiel, 'sistema inmunológico debilitado').
causade(cancerpiel, 'exposición a químicos como el arsénico').

causade(acidourico, 'dieta rica en purinas como carnes rojas, vísceras y mariscos').
causade(acidourico, 'consumo de alcohol, sobre todo cerveza').
causade(acidourico, 'bebidas azucaradas con fructosa').
causade(acidourico, 'sobrepeso y obesidad').
causade(acidourico, 'poca hidratación').
causade(acidourico, 'enfermedad de los riñones').
causade(acidourico, 'algunos medicamentos como los diuréticos').
causade(acidourico, 'diabetes y presión alta').
causade(acidourico, 'factores genéticos').

tratamientode(cancerpiel, 'cirugía para quitar la lesión').
tratamientode(cancerpiel, 'cirugía de Mohs en casos especiales').
tratamientode(cancerpiel, 'crioterapia que congela la lesión').
tratamientode(cancerpiel, 'cremas tópicas recetadas por el dermatólogo').
tratamientode(cancerpiel, 'radioterapia').
tratamientode(cancerpiel, 'inmunoterapia o terapia dirigida en casos avanzados').
tratamientode(cancerpiel, 'quimioterapia en casos avanzados').
tratamientode(cancerpiel, 'todo tratamiento debe ser indicado por un dermatólogo u oncólogo').

tratamientode(acidourico, 'alopurinol o febuxostat para bajar el ácido úrico').
tratamientode(acidourico, 'colchicina para las crisis de gota').
tratamientode(acidourico, 'antiinflamatorios para el dolor agudo').
tratamientode(acidourico, 'corticoides en crisis fuertes').
tratamientode(acidourico, 'todo medicamento debe ser indicado por un médico').

cuidadode(cancerpiel, 'usa protector solar de amplio espectro con factor 30 o más todos los días').
cuidadode(cancerpiel, 'reaplica el protector cada 2 horas').
cuidadode(cancerpiel, 'evita el sol entre las 10 de la mañana y las 4 de la tarde').
cuidadode(cancerpiel, 'usa sombrero, gafas y ropa que cubra la piel').
cuidadode(cancerpiel, 'evita las camas de bronceado').
cuidadode(cancerpiel, 'revisa tu piel cada mes con ayuda de un espejo').
cuidadode(cancerpiel, 'visita al dermatólogo al menos una vez al año').

cuidadode(acidourico, 'toma de 2 a 3 litros de agua al día').
cuidadode(acidourico, 'reduce carnes rojas, vísceras y mariscos').
cuidadode(acidourico, 'evita el alcohol y las bebidas azucaradas').
cuidadode(acidourico, 'baja de peso poco a poco').
cuidadode(acidourico, 'haz ejercicio con regularidad').
cuidadode(acidourico, 'come más verduras, frutas y lácteos bajos en grasa').
cuidadode(acidourico, 'hazte análisis de sangre periódicos').
cuidadode(acidourico, 'durante una crisis reposa y aplica frío en la articulación').

informacion(E, descripcion, R):-
	nombre(E, N),
	descripcion(E, D),
	R = [N, ':', D].
informacion(E, sintomas, R):-
	nombre(E, N),
	findall(X, sintomatexto(E, X), L),
	coma(L, Lc),
	append(['Sintomas', de, N, ':'], Lc, R).
informacion(E, causas, R):-
	nombre(E, N),
	findall(X, causade(E, X), L),
	coma(L, Lc),
	append(['Causas', de, N, ':'], Lc, R).
informacion(E, tratamientos, R):-
	nombre(E, N),
	findall(X, tratamientode(E, X), L),
	coma(L, Lc),
	append(['Tratamientos', para, N, ':'], Lc, R).
informacion(E, cuidados, R):-
	nombre(E, N),
	findall(X, cuidadode(E, X), L),
	coma(L, Lc),
	append(['Cuidados', para, N, ':'], Lc, R).
informacion(E, sintoma, R):- informacion(E, sintomas, R).
informacion(E, causa, R):- informacion(E, causas, R).
informacion(E, tratamiento, R):- informacion(E, tratamientos, R).
informacion(E, cuidado, R):- informacion(E, cuidados, R).

coincidencias([], _, 0).
coincidencias([S|Ss], E, N):-
	sintomade(S, E), !,
	coincidencias(Ss, E, N1),
	N is N1 + 1.
coincidencias([_|Ss], E, N):-
	coincidencias(Ss, E, N).

nivel(1, baja).
nivel(2, media).
nivel(N, alta):- N >= 3.

diagnostico(Sint, R):-
	coincidencias(Sint, cancerpiel, C),
	coincidencias(Sint, acidourico, A),
	resultado(C, A, R).

resultado(0, 0, R):-
	R = ['No', reconozco, 'síntomas', de, 'cáncer de piel', ni, de, 'ácido úrico alto', en, lo, que, me, dices, '.', 'Escribe', que, sintomas, conoces, para, ver, las, palabras, que, entiendo, '.'], !.
resultado(C, A, R):-
	C > A,
	sospecha(cancerpiel, C, R), !.
resultado(C, A, R):-
	A > C,
	sospecha(acidourico, A, R), !.
resultado(C, C, R):-
	R = ['Tus', 'síntomas', coinciden, por, igual, con, 'cáncer de piel', y, 'ácido úrico alto', ':', C, coincidencias, en, cada, uno, '.', 'Cuéntame', mas, sintomas, y, consulta, a, un, medico, '.'].

sospecha(E, N, R):-
	nombre(E, Nom),
	nivel(N, Nv),
	especialista(E, Esp),
	R = ['Coincidencias', con, Nom, ':', N, ',', posibilidad, Nv, '.', 'Puedes', preguntarme, por, sus, causas, ',', tratamientos, y, cuidados, '.', 'Esto', es, orientativo, ',', consulta, con, Esp, '.'].

coma([], []).
coma([X], [X]).
coma([X, Y|Z], [X, ','|R]):- coma([Y|Z], R).

puntuacion(',').
puntuacion(':').
puntuacion('.').
puntuacion('?').

imprimir([]):- nl.
imprimir([X, P|Xs]):-
	puntuacion(P), !,
	write(X), write(P), write(' '),
	imprimir(Xs).
imprimir([X]):- !,
	write(X), nl.
imprimir([X|Xs]):-
	write(X), write(' '),
	imprimir(Xs).

match([],[]).
match([], _):- true.

match([S|Stim],[I|Input]) :-
	atom(S),
	S == I,
	match(Stim, Input),!.

match([S|Stim],[_|Input]) :-
	\+atom(S),
	match(Stim, Input),!.

replace0([], _, _, [flagInfo, Enf, Asp], R):-
	informacion(Enf, Asp, R), !.

replace0([], Input, _, [flagDiag], R):-
	diagnostico(Input, R), !.

replace0([], _, _, [flagLista], R):-
	findall(S, sintomade(S, cancerpiel), L1),
	findall(S, sintomade(S, acidourico), L2),
	coma(L1, C1),
	coma(L2, C2),
	append(['Para', 'cáncer de piel', reconozco, ':'|C1], ['.', 'Para', 'ácido úrico alto', reconozco, ':'|C2], R), !.

replace0([], _, _, Resp, R):- append(Resp, [], R),!.

replace0([I|_], Input, _, Resp, R):-
	nth0(I, Input, Atom),
	nth0(0, Resp, X),
	X == flagLike,
	elizaLikes(Atom, R).

replace0([I|_], Input, _, Resp, R):-
	nth0(I, Input, Atom),
	nth0(0, Resp, X),
	X == flagDo,
	elizaDoes(Atom, R).

replace0([I|_], Input, _, Resp, R):-
	nth0(I, Input, Atom),
	nth0(0, Resp, X),
	X == flagIs,
	elizaIs(Atom, R).

replace0([I|_], Input, _, Resp, R):-
	nth0(I, Input, Atom),
	nth0(0, Resp, X),
	X == flagFam,
	nth0(1, Resp, Rel),
	elizaFamilia(Rel, Atom, R).

replace0([I|_], Input, _, Resp, R):-
	nth0(I, Input, Atom),
	nth0(0, Resp, X),
	X == flagMascotas,
	elizaMascotas(Atom, R).

replace0([I|_], Input, _, Resp, R):-
	nth0(I, Input, Atom),
	nth0(0, Resp, X),
	X == flagDueno,
	elizaDueno(Atom, R).

replace0([I|_], Input, _, Resp, R):-
	nth0(I, Input, Atom),
	nth0(0, Resp, X),
	X == flagTipo,
	elizaTipo(Atom, R).

replace0([I|_], Input, _, Resp, R):-
	nth0(I, Input, Atom),
	nth0(0, Resp, X),
	X == flagInfo,
	nth0(1, Resp, Enf),
	informacion(Enf, Atom, R).

replace0([I|Index], Input, N, Resp, R):-
	length(Index, M), M =:= 0,
	nth0(I, Input, Atom),
	select(N, Resp, Atom, R1), append(R1, [], R),!.

replace0([I|Index], Input, N, Resp, R):-
	nth0(I, Input, Atom),
	length(Index, M), M > 0,
	select(N, Resp, Atom, R1),
	N1 is N + 1,
	replace0(Index, Input, N1, R1, R),!.