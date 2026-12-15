%    • Pedro padece gripe.
%    • Pedro padece hepatitis
%    • Juan padece hepatitis
%    • María padece gripe
%    • Carlos padece intoxicacion
%    • La fiebre es síntoma de gripe
%    • El cansancio es síntoma de hepatitis
%    • La diarrea es síntoma de intoxicacion
%    • El cansancio es síntoma de gripe
%    • La aspirina suprime la fiebre
%    • El Lomotil suprime la diarrea

% • Un fármaco alivia una enfermedad si la enfermedad tiene un síntoma que
%   sea suprimido por el fármaco.
% • Una persona debería tomar un fármaco si padece una enfermedad que sea
%   aliviada por el fármaco.

% ENFERMEDAES

enfermedad(gripe).
enfermedad(hepatitis).
enfermedad(intoxicacion).

% SINTOMAS

sintomade(fiebre, gripe).
sintomade(cansancio, gripe).

sintomade(cansancio, hepatitis).

sintomade(diarrea, intoxicacion).

% MEDICAMENTOS

medicamento(aspirina).
medicamento(lomotil).

% QUE ALIVIA QUE

tomarpara(aspirina, fiebre).

tomarpara(lomotil, diarrea).

% QUIEN PADECE QUE

padecede(pedro, gripe).
padecede(pedro, hepatitis).

padecede(juan, hepatitis).

padecede(maria, gripe).

padecede(carlos, intoxicacion).

% REGLA: Un fármaco (X) alivia una enfermedad (Y) si la enfermedad tiene un síntoma (Z) que sea suprimido por el fármaco.

alivia(X,Y):- sintomade(Z,Y), tomarpara(X,Y).

% REGLA: Una persona (X) debería tomar un fármaco (Y) si padece una enfermedad (Z) que sea aliviada por el fármaco.

puedetomar(X,Y):- padecede(X,Z), alivia(Y,Z).

% REGLA: Una persona (X) tiene una enfermedad (Y) con ciertos sintomas (Z)

tienesintomas(X,Y,Z) :- padecede(X,Y), sintomade(Z,Y).

% 1) ¿Podemos conocer qué dolencia tiene Pedro? ¿Y María?
% findall(X, padecede(pedro, X), Enfermedades).
% findall(X, padecede(maria, X), Enfermedades).

% 2) ¿Quién padece gripe?
% findall(X, padecede(X,gripe), Enfermos).

% 3) ¿Qué síntomas tiene Pedro?
% findall(X, tienesintomas(pedro, _, X), Sintomas).

% 4) ¿Quién padece diarrea?
% findall(X, tienesintomas(X, _, diarrea), Sufre).

% 5) ¿Y quién está cansado?
% 6) ¿Hay algún fármaco que alivie a Pedro?
% 7) ¿Hay algún síntoma que compartan Juan y María?
