:- use_module(library(plunit)).
% Para correr: ?- run_tests.

:- begin_tests(predicates).

% ================================================================
% Parte 1 - Base de Dados
% ================================================================

test(numGenerosDistintos_1) :-
    numGenerosDistintos(N),
    assertion(N == 9).

test(numFaixasArtista_1) :-
    numFaixasArtista(nirvana, N),
    assertion(N == 11).

test(numFaixasArtista_2) :-
    numFaixasArtista(metallica, N),
    assertion(N == 50).

test(numFaixasArtista_3) :-
    numFaixasArtista(bTS, N),
    assertion(N == 155).

test(numFaixasArtista_4) :-
    numFaixasArtista(yuvanShankarRaja, N),
    assertion(N == 163).

test(numFaixasArtista_5) :-
    numFaixasArtista(redHotChiliPeppers, N),
    assertion(N == 81).

test(numFaixasArtista_6) :-
    numFaixasArtista(theBeachBoys, N),
    assertion(N == 73).

test(numFaixasArtista_7, [fail]) :-
    numFaixasArtista(artistaQueNaoExiste, _).

test(numFaixasArtista_8) :-
    numFaixasArtista(evanescence, N),
    assertion(N == 24).

test(numFaixasArtista_9) :-
    numFaixasArtista(kaliUchis, N),
    assertion(N == 5).

test(numFaixasArtista_10) :-
    numFaixasArtista(moliy, N),
    assertion(N == 13).

test(generosDoArtista_1) :-
    generosDoArtista(nirvana, Generos),
    assertion(Generos == [alternative,rock]).

test(generosDoArtista_2) :-
    generosDoArtista(metallica, Generos),
    assertion(Generos == [hardRock,metal,rock]).

test(generosDoArtista_3) :-
    generosDoArtista(bTS, Generos),
    assertion(Generos == [kPop]).

test(generosDoArtista_4) :-
    generosDoArtista(linkinPark, Generos),
    assertion(Generos == [alternative,metal]).

test(generosDoArtista_5) :-
    generosDoArtista(redHotChiliPeppers, Generos),
    assertion(Generos == [alternative,metal,rock]).

test(generosDoArtista_6) :-
    generosDoArtista(theBeachBoys, Generos),
    assertion(Generos == [rock]).

test(generosDoArtista_7, [fail]) :-
    generosDoArtista(artistaQueNaoExiste, _).

test(generosDoArtista_8) :-
    generosDoArtista(evanescence, Generos),
    assertion(Generos == [alternative,metal]).

test(generosDoArtista_9) :-
    generosDoArtista(gojira, Generos),
    assertion(Generos == [alternative,deathMetal,metal]).

test(generosDoArtista_10) :-
    generosDoArtista(scorpions, Generos),
    assertion(Generos == [hardRock,metal,rock]).

test(faixaMaisPopularArtista_1) :-
    faixaMaisPopularArtista(nirvana, Nome, Popularidade),
    assertion(Nome == smellsLikeTeenSpirit),
    assertion(Popularidade == 83).

test(faixaMaisPopularArtista_2) :-
    faixaMaisPopularArtista(metallica, Nome, Popularidade),
    assertion(memberchk(Nome, [enterSandman,masterOfPuppets])),
    assertion(Popularidade == 81).

test(faixaMaisPopularArtista_3) :-
    faixaMaisPopularArtista(linkinPark, Nome, Popularidade),
    assertion(Nome == inTheEnd),
    assertion(Popularidade == 85).

test(faixaMaisPopularArtista_4) :-
    faixaMaisPopularArtista(bTS, Nome, Popularidade),
    assertion(memberchk(Nome, [dynamite,yetToCome])),
    assertion(Popularidade == 85).

test(faixaMaisPopularArtista_5) :-
    faixaMaisPopularArtista(redHotChiliPeppers, Nome, Popularidade),
    assertion(memberchk(Nome, [californication,cantStop,underTheBridge])),
    assertion(Popularidade == 82).

test(faixaMaisPopularArtista_6) :-
    faixaMaisPopularArtista(evanescence, Nome, Popularidade),
    assertion(Nome == bringMeToLife),
    assertion(Popularidade == 82).

test(faixaMaisPopularArtista_7, [fail]) :-
    faixaMaisPopularArtista(artistaQueNaoExiste, _, _).

test(faixaMaisPopularArtista_8) :-
    faixaMaisPopularArtista(theNeighbourhood, Nome, Popularidade),
    assertion(Nome == sweaterWeather),
    assertion(Popularidade == 93).

test(faixaMaisPopularArtista_9) :-
    faixaMaisPopularArtista(oneRepublic, Nome, Popularidade),
    assertion(Nome == iAintWorried),
    assertion(Popularidade == 96).

test(faixaMaisPopularArtista_10) :-
    faixaMaisPopularArtista(gunsNRoses, Nome, Popularidade),
    assertion(Nome == sweetChildOMine),
    assertion(Popularidade == 84).

test(faixaMaisEnergeticaArtista_1) :-
    faixaMaisEnergeticaArtista(nirvana, Nome, Energy),
    assertion(Nome == aboutAGirl),
    assertion(Energy =:= 0.93).

test(faixaMaisEnergeticaArtista_2) :-
    faixaMaisEnergeticaArtista(metallica, Nome, Energy),
    assertion(Nome == hardwired),
    assertion(Energy =:= 0.99).

test(faixaMaisEnergeticaArtista_3) :-
    faixaMaisEnergeticaArtista(weezer, Nome, Energy),
    assertion(Nome == myNameIsJonas),
    assertion(Energy =:= 0.95).

test(faixaMaisEnergeticaArtista_4) :-
    faixaMaisEnergeticaArtista(imagineDragons, Nome, Energy),
    assertion(Nome == onTopOfTheWorld),
    assertion(Energy =:= 0.93).

test(faixaMaisEnergeticaArtista_5) :-
    faixaMaisEnergeticaArtista(bTS, Nome, Energy),
    assertion(Nome == warOfHormone),
    assertion(Energy =:= 0.99).

test(faixaMaisEnergeticaArtista_6) :-
    faixaMaisEnergeticaArtista(redHotChiliPeppers, Nome, Energy),
    assertion(memberchk(Nome, [byTheWay,fireRemastered])),
    assertion(Energy =:= 0.99).

test(faixaMaisEnergeticaArtista_7, [fail]) :-
    faixaMaisEnergeticaArtista(artistaQueNaoExiste, _, _).

test(faixaMaisEnergeticaArtista_8) :-
    faixaMaisEnergeticaArtista(ghost, Nome, Energy),
    assertion(Nome == squareHammer),
    assertion(Energy =:= 0.9).

test(valenceMediaArtista_1) :-
    valenceMediaArtista(nirvana, Media),
    assertion(Media =:= 0.49).

test(valenceMediaArtista_2) :-
    valenceMediaArtista(theNeighbourhood, Media),
    assertion(Media =:= 0.35).

test(valenceMediaArtista_3) :-
    valenceMediaArtista(linkinPark, Media),
    assertion(Media =:= 0.47).

test(valenceMediaArtista_4) :-
    valenceMediaArtista(bTS, Media),
    assertion(Media =:= 0.52).

test(valenceMediaArtista_5) :-
    valenceMediaArtista(metallica, Media),
    assertion(Media =:= 0.39).

test(valenceMediaArtista_6) :-
    valenceMediaArtista(imagineDragons, Media),
    assertion(Media =:= 0.42).

test(valenceMediaArtista_7, [fail]) :-
    valenceMediaArtista(artistaQueNaoExiste, _).

test(valenceMediaArtista_8) :-
    valenceMediaArtista(theBeachBoys, Media),
    assertion(Media =:= 0.82).

test(faixasDancaveisEnergeticasArtista_1) :-
    faixasDancaveisEnergeticasArtista(linkinPark, Faixas, 0.7),
    assertion(Faixas == [hitTheFloor]).

test(faixasDancaveisEnergeticasArtista_2) :-
    faixasDancaveisEnergeticasArtista(bTS, Faixas, 0.8),
    length(Faixas, N),
    assertion(N == 3).

test(faixasDancaveisEnergeticasArtista_3) :-
    faixasDancaveisEnergeticasArtista(bTS, Faixas, 0.9),
    length(Faixas, N),
    assertion(N == 0).

test(faixasDancaveisEnergeticasArtista_4) :-
    faixasDancaveisEnergeticasArtista(imagineDragons, Faixas, 0.7),
    assertion(Faixas == [believer,bones,
                         enemyFromTheSeriesArcaneLeagueOfLegends,
                         enemyWithJIDFromTheSeriesArcaneLeagueOfLegends]).

test(faixasDancaveisEnergeticasArtista_5) :-
    faixasDancaveisEnergeticasArtista(metallica, Faixas, 0.5),
    assertion(Faixas == [enterSandman,forWhomTheBellTollsRemastered,
                         masterOfPuppets,sadButTrue,theUnforgiven,
                         whereverIMayRoam,whiskeyInTheJar]).

test(faixasDancaveisEnergeticasArtista_6, [fail]) :-
    faixasDancaveisEnergeticasArtista(artistaQueNaoExiste, _, 0.5).

test(faixasDancaveisEnergeticasArtista_7) :-
    faixasDancaveisEnergeticasArtista(evanescence, Faixas, 0.99),
    assertion(Faixas == []).

test(faixasDancaveisEnergeticasArtista_8) :-
    faixasDancaveisEnergeticasArtista(linkinPark, Faixas, 0.5),
    length(Faixas, N),
    assertion(N == 44).

test(faixasDancaveisEnergeticasArtista_9) :-
    faixasDancaveisEnergeticasArtista(theBeachBoys, Faixas, 0.6),
    assertion(Faixas == [kokomo]).

test(artistasMaisPopulares_1) :-
    artistasMaisPopulares(50, 3, ListaTop),
    assertion(ListaTop == [69.1-metallica,67.9-bTS,64.12-eNHYPEN]).

test(artistasMaisPopulares_2) :-
    artistasMaisPopulares(100, 2, ListaTop),
    assertion(ListaTop == [67.9-bTS,62.19-linkinPark]).

% ================================================================
% Parte 2 - Suguru: consultas, verificacoes e insercao
% ================================================================

test(obtemCelula_1) :-
    puzzle(easy33, Puzzle),
    obtemCelula((5,5), Puzzle, Celula),
    assertion(Celula == (5,5,4)).

test(obtemCelula_2) :-
    puzzle(medium33, Puzzle),
    obtemCelula((1,1), Puzzle, (1,1,Num)),
    assertion(var(Num)).

test(obtemRegiao_1) :-
    puzzle(easy33, Puzzle),
    obtemRegiao((1,1), Puzzle, Regiao),
    eliminaVarsPuzzle([Regiao], [RegiaoLimpa]),
    assertion(RegiaoLimpa ==
        [(1,1,1),(1,2,v),(2,1,3),(2,2,v),(3,1,v)]).

test(obtemRegiao_2) :-
    puzzle(difficult33, Puzzle),
    obtemRegiao((6,5), Puzzle, Regiao),
    assertion(Regiao == [(6,5,1)]).

test(naoPode_1) :-
    puzzle(easy33, Puzzle),
    naoPode(2, (1,1), Puzzle).

test(naoPode_2) :-
    puzzle(easy33, Puzzle),
    naoPode(3, (1,2), Puzzle).

test(naoPode_3) :-
    puzzle(easy33, Puzzle),
    naoPode(1, (2,2), Puzzle).

test(naoPode_4, [fail]) :-
    puzzle(easy33, Puzzle),
    naoPode(2, (1,2), Puzzle).

test(pode_1) :-
    puzzle(easy33, Puzzle),
    pode(2, (1,2), Puzzle).

test(pode_2, [fail]) :-
    puzzle(easy33, Puzzle),
    pode(3, (1,2), Puzzle).

test(insereNumero_1) :-
    puzzle(easy33, Puzzle),
    insereNumero(2, (1,1), Puzzle),
    eliminaVarsPuzzle(Puzzle, PuzzleLimpo),
    assertion(PuzzleLimpo ==
        [[(1,1,1),(1,2,v),(2,1,3),(2,2,v),(3,1,v)],
         [(1,3,v),(2,3,v),(3,2,1),(3,3,v),(4,3,v)],
         [(1,4,1),(1,5,v),(2,4,v),(2,5,v),(3,4,3)],
         [(3,5,2),(4,4,5),(4,5,v),(5,4,v),(5,5,4)],
         [(4,1,v),(4,2,v),(5,1,1),(5,2,v),(5,3,v)]]).

test(insereNumero_2) :-
    puzzle(easy33, Puzzle),
    insereNumero(5, (1,1), Puzzle),
    eliminaVarsPuzzle(Puzzle, PuzzleLimpo),
    assertion(PuzzleLimpo ==
        [[(1,1,1),(1,2,v),(2,1,3),(2,2,v),(3,1,v)],
         [(1,3,v),(2,3,v),(3,2,1),(3,3,v),(4,3,v)],
         [(1,4,1),(1,5,v),(2,4,v),(2,5,v),(3,4,3)],
         [(3,5,2),(4,4,5),(4,5,v),(5,4,v),(5,5,4)],
         [(4,1,v),(4,2,v),(5,1,1),(5,2,v),(5,3,v)]]).

test(insereNumero_3) :-
    puzzle(easy33, Puzzle),
    insereNumero(2, (1,2), Puzzle),
    eliminaVarsPuzzle(Puzzle, PuzzleLimpo),
    assertion(PuzzleLimpo ==
        [[(1,1,1),(1,2,2),(2,1,3),(2,2,v),(3,1,v)],
         [(1,3,v),(2,3,v),(3,2,1),(3,3,v),(4,3,v)],
         [(1,4,1),(1,5,v),(2,4,v),(2,5,v),(3,4,3)],
         [(3,5,2),(4,4,5),(4,5,v),(5,4,v),(5,5,4)],
         [(4,1,v),(4,2,v),(5,1,1),(5,2,v),(5,3,v)]]).

% ================================================================
% Parte 2 - Suguru: heuristicas
% ================================================================

test(unicoCandidato_1, [fail]) :-
    puzzle(easy33, Puzzle),
    unicoCandidato((1,2), Puzzle).

test(regiaoQuaseCompleta_1) :-
    Puzzle = [[(1,1,1),(1,2,_),(2,1,3),(2,2,_),(3,1,_)],
              [(1,3,_),(2,3,_),(3,2,1),(3,3,_),(4,3,_)],
              [(1,4,1),(1,5,_),(2,4,_),(2,5,_),(3,4,3)],
              [(3,5,2),(4,4,5),(4,5,1),(5,4,Falta),(5,5,4)],
              [(4,1,_),(4,2,_),(5,1,1),(5,2,_),(5,3,_)]],
    Regiao = [(3,5,2),(4,4,5),(4,5,1),(5,4,Falta),(5,5,4)],
    regiaoQuaseCompleta(Regiao, Puzzle),
    assertion(Regiao == [(3,5,2),(4,4,5),(4,5,1),(5,4,3),(5,5,4)]).

test(unicoSitioPossivel_1) :-
    Puzzle = [[(1,1,_),(1,2,3),(2,1,_)],
              [(1,3,_),(1,4,2),(2,4,3),(2,5,_),(2,6,5)],
              [(1,5,_),(1,6,_)],
              [(2,2,_),(3,1,_),(3,2,_),(4,1,_),(4,2,_)],
              [(2,3,5),(3,3,_),(3,4,2),(4,3,_),(4,4,4)],
              [(3,5,_),(3,6,_),(4,5,_)],
              [(4,6,_),(5,5,_),(5,6,5),(6,5,_),(6,6,_)],
              [(5,1,_),(6,1,3),(6,2,_)],
              [(5,2,_),(5,3,_),(5,4,_),(6,3,_),(6,4,5)]],
    Regiao = [(2,3,5),(3,3,_),(3,4,2),(4,3,_),(4,4,4)],
    unicoSitioPossivel(Regiao, 3, Puzzle),
    eliminaVarsPuzzle(Puzzle, PuzzleLimpo),
    assertion(PuzzleLimpo ==
        [[(1,1,v),(1,2,3),(2,1,v)],
         [(1,3,v),(1,4,2),(2,4,3),(2,5,v),(2,6,5)],
         [(1,5,v),(1,6,v)],
         [(2,2,v),(3,1,v),(3,2,v),(4,1,v),(4,2,v)],
         [(2,3,5),(3,3,v),(3,4,2),(4,3,3),(4,4,4)],
         [(3,5,v),(3,6,v),(4,5,v)],
         [(4,6,v),(5,5,v),(5,6,5),(6,5,v),(6,6,v)],
         [(5,1,v),(6,1,3),(6,2,v)],
         [(5,2,v),(5,3,v),(5,4,v),(6,3,v),(6,4,5)]]).

% ================================================================
% Parte 2 e 3 - Resolucao
% ================================================================

test(resolve_1) :-
    puzzle(easy33, Puzzle),
    resolve(Puzzle),
    assertion(Puzzle ==
        [[(1,1,1),(1,2,2),(2,1,3),(2,2,4),(3,1,5)],
         [(1,3,3),(2,3,5),(3,2,1),(3,3,2),(4,3,4)],
         [(1,4,1),(1,5,2),(2,4,4),(2,5,5),(3,4,3)],
         [(3,5,2),(4,4,5),(4,5,1),(5,4,3),(5,5,4)],
         [(4,1,4),(4,2,3),(5,1,1),(5,2,5),(5,3,2)]]).

test(resolve_2) :-
    puzzle(medium33, Puzzle),
    resolve(Puzzle),
    eliminaVarsPuzzle(Puzzle, PuzzleLimpo),
    assertion(PuzzleLimpo ==
        [[(1,1,v),(1,2,3),(2,1,v)],
         [(1,3,1),(1,4,2),(2,4,3),(2,5,4),(2,6,5)],
         [(1,5,1),(1,6,2)],
         [(2,2,v),(3,1,v),(3,2,v),(4,1,v),(4,2,v)],
         [(2,3,5),(3,3,1),(3,4,2),(4,3,3),(4,4,4)],
         [(3,5,1),(3,6,2),(4,5,3)],
         [(4,6,4),(5,5,v),(5,6,5),(6,5,v),(6,6,v)],
         [(5,1,v),(6,1,3),(6,2,v)],
         [(5,2,4),(5,3,v),(5,4,v),(6,3,3),(6,4,5)]]).

test(resolveTentativaErro_1) :-
    puzzle(easy33, Puzzle),
    resolveTentativaErro(Puzzle),
    eliminaVarsPuzzle(Puzzle, PuzzleLimpo),
    assertion(PuzzleLimpo ==
        [[(1,1,1),(1,2,2),(2,1,3),(2,2,4),(3,1,5)],
         [(1,3,3),(2,3,5),(3,2,1),(3,3,2),(4,3,4)],
         [(1,4,1),(1,5,2),(2,4,4),(2,5,5),(3,4,3)],
         [(3,5,2),(4,4,5),(4,5,1),(5,4,3),(5,5,4)],
         [(4,1,4),(4,2,3),(5,1,1),(5,2,5),(5,3,2)]]).

test(resolveTentativaErro_2) :-
    puzzle(medium33, Puzzle),
    resolveTentativaErro(Puzzle),
    eliminaVarsPuzzle(Puzzle, PuzzleLimpo),
    assertion(PuzzleLimpo ==
        [[(1,1,2),(1,2,3),(2,1,1)],
         [(1,3,1),(1,4,2),(2,4,3),(2,5,4),(2,6,5)],
         [(1,5,1),(1,6,2)],
         [(2,2,4),(3,1,3),(3,2,2),(4,1,1),(4,2,5)],
         [(2,3,5),(3,3,1),(3,4,2),(4,3,3),(4,4,4)],
         [(3,5,1),(3,6,2),(4,5,3)],
         [(4,6,4),(5,5,2),(5,6,5),(6,5,3),(6,6,1)],
         [(5,1,2),(6,1,3),(6,2,1)],
         [(5,2,4),(5,3,2),(5,4,1),(6,3,3),(6,4,5)]]).

test(resolveTentativaErro_3) :-
    puzzle(difficult33, Puzzle),
    resolveTentativaErro(Puzzle),
    eliminaVarsPuzzle(Puzzle, PuzzleLimpo),
    assertion(PuzzleLimpo ==
        [[(1,1,3),(1,2,1),(1,3,4),(2,2,5),(2,3,2)],
         [(1,4,5),(1,5,2),(1,6,3),(1,7,1),(2,7,4)],
         [(2,1,2),(3,1,1),(3,2,4),(4,2,3)],
         [(2,4,3),(2,5,1),(2,6,5),(3,4,4),(3,5,2)],
         [(3,3,1)],
         [(3,6,3),(3,7,1),(4,7,2)],
         [(4,1,2),(5,1,5),(6,1,1),(6,2,3),(7,1,4)],
         [(4,3,2),(4,4,3),(5,2,4),(5,3,1),(6,3,5)],
         [(4,5,1),(4,6,5),(5,4,4),(5,5,2),(5,6,3)],
         [(5,7,1),(6,7,2)],
         [(6,4,3),(7,2,2),(7,3,1),(7,4,4)],
         [(6,5,1)],
         [(6,6,4),(7,5,2),(7,6,3),(7,7,1)]]).

test(resolveTentativaErro_4) :-
    puzzle(fiendish33, Puzzle),
    resolveTentativaErro(Puzzle),
    eliminaVarsPuzzle(Puzzle, PuzzleLimpo),
    assertion(PuzzleLimpo ==
        [[(1,1,1),(1,2,2),(2,1,3),(2,2,4),(3,1,5)],
         [(1,3,1),(1,4,2),(1,5,4),(2,4,5),(2,5,3)],
         [(1,6,1),(1,7,2)],
         [(2,3,3),(3,2,1),(3,3,2)],
         [(2,6,5),(2,7,3),(3,5,2),(3,6,4),(3,7,1)],
         [(3,4,4),(4,3,5),(4,4,3),(4,5,1),(5,3,2)],
         [(4,1,2),(4,2,3),(5,1,4),(5,2,1),(6,1,5)],
         [(4,6,3),(4,7,2),(5,6,4),(5,7,1)],
         [(5,4,4),(5,5,5),(6,4,3),(6,5,1),(6,6,2)],
         [(6,2,3),(6,3,5),(7,1,1),(7,2,2),(7,3,4)],
         [(6,7,3),(7,4,2),(7,5,4),(7,6,5),(7,7,1)]]).

:- end_tests(predicates).
