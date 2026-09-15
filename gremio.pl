% --- PERSONAJES (nombre, nivel, vida) ---
personaje('Elara',5,100).
personaje('Kael',3,80).
personaje('Rin',7,120).
% --- MISIONES (id, nombre, dificultad, XP)---
mision(m1,'Bosque de Sombras',2,50).
mision(m2,'Cueva del Dragón',5,120).
mision(m3,'Torre Arcana',7,200).
% --- INVENTARIOS (personaje, lista de objetos)---
inventario('Elara',[espada,escudo,pocion]).
inventario('Kael',[arco,flechas]).
inventario('Rin',[varita,grimorio,pocion,amuleto]).
% --- OBJETOS REQUERIDOS POR MISIÓN ---
requiere(m2,escudo). requiere(m2,pocion).
requiere(m3,grimorio). requiere(m3,pocion).

% --- PERSONAJE MIO ---
personaje('Juanito',7,100).
arma('P90',19,rayo).
tiene('Juanito',arma('P90',19,rayo)).
inventario('Juanito',[espada,pocion,anillo,'P90']).

% --- CLASE JUEVES 10/09/2026 ---
xp_para_subir(NivelActual,XP):-
    XP is NivelActual*30.

vida_restante(VidaMax,Danio,Final):-
    Final is VidaMax-Danio.

xp_acumulada(0,0).
xp_acumulada(N,Total):-
    N>0,
    N1 is N-1,
    xp_acumulada(N1,Prev),
    Total is Prev+(30*N).

dano_acumulado(0,0).
dano_acumulado(N,Total):-
    N>0,
    N1 is N-1,
    dano_acumulado(N1,Prev),
    Total is Prev+(10*N).

%¿Dos personajes distintos con el mismo nivel exacto?
mismo_nivel(P1,P2):-
    personaje(P1,N,_),
    personaje(P2,N,_),
    P1\==P2.

%¿Un personaje con vida exactamente balancedada (100)?
es_balanceado(P):-
    personaje(P,_,Vida),
    Vida=:=100.

% EJERCICIO 2
mas_fuerte(P1,P2):-
    personaje(P1,N1,_),
    personaje(P2,N2,_),
    N1>N2.

mismo_objeto(P1,P2,Obj):-
    inventario(P1,L1),
    inventario(P2,L2),
    member(Obj,L1),
    member(Obj,L2).

% --- CLASE MARTES 15/09/2026

% Conjugar_accion
ser(presente,tercera,singular,"es").
ser(pasado,tercera,singular,"fue").

conjugar_accion(Verbo,Tiempo,Persona,Numero,C):-
    (Verbo="ser"->
        ser(Tiempo,Persona,Numero,C)
    ; C=Verbo).

% 1. Verificación de nivel (operador relacional >=)
puede_aceptar(Personaje,ID_Mision):-
    personaje(Personaje,Nivel,_),
    mision(ID_Mision,_,Dificultad,_),
    Nivel>=Dificultad.

% 2. ¿Tiene el objeto que la misión requiere? (member/2)
tiene_requerido(Personaje,Objeto):-
    inventario(Personaje,Lista),
    member(Objeto,Lista).

% 1. Fusionar inventarios de dos personajes con append/3
fusionar_equipo(P1,P2,EquipoFusionado):-
    inventario(P1,L1), inventario(P2,L2),
    append(L1,L2,EquipoFusionado).

% 2. Reporte narrativo combinando todo lo anterior
generar_reporte(Personaje,MisionID,Mensaje):-
    puede_aceptar(Personaje,MisionID),
    mision(MisionID,Nombre,_,XP),
    conjugar_accion("ser",presente,tercera,singular,F),
    atomic_list_concat([Personaje,F,"capaz de completar",Nombre,"por",XP,"XP"],' ',Mensaje).
    