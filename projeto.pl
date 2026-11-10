:- encoding(utf8).
:- style_check(-discontiguous).
:- set_prolog_flag(answer_write_options,[max_depth(0)]).
:- [codigoAuxiliar].
:- [spotify_kb].
:- [puzzles].

% swipl -l projeto.pl -g run_tests -t halt testes_publicos.plt



% Parte 1


numGenerosDistintos(N) :-
    findall(Genero, track(_, _, _, _, Genero, _), Generos),
    sort(Generos, GenerosDistintos),
    length(GenerosDistintos, N).


numFaixasArtista(Artista, N) :-
    findall(Id,
            (
                track(Id, _, ListaArtistas, _, _, _),
                member(Artista, ListaArtistas)
            ),
            Faixas),
    length(Faixas, N).


generosDoArtista(Artista, Generos) :-
    findall(Genero,
            (
                track(_, _, ListaArtistas, _, Genero, _),
                member(Artista, ListaArtistas)
            ),
            GenerosOriginal),
    GenerosOriginal \== [],
    sort(GenerosOriginal, Generos).


faixaMaisPopularArtista(Artista, Nome, Popularidade) :-
    findall((Popularidade1, Nome1),
            (
                track(_, Nome1, ListaArtistas, _, _, Popularidade1),
                member(Artista, ListaArtistas)
            ),
            FaixasArtista),
    sort(FaixasArtista, FaixasOrdenadas),
    length(FaixasOrdenadas, N),
    nth1(N, FaixasOrdenadas, (Popularidade, Nome)).


faixaMaisEnergeticaArtista(Artista, Nome, Energy) :-
    findall((Energy1, Nome1),
            (
                track(Id, Nome1, ListaArtistas, _, _, _),
                member(Artista, ListaArtistas),
                caracteristicas_audio(Id, _, Energy1, _, _, _, _)
            ),
            FaixasArtista),
    sort(FaixasArtista, FaixasOrdenadas),
    length(FaixasOrdenadas, N),
    nth1(N, FaixasOrdenadas, (EnergyOriginal, Nome)),
    arredonda(EnergyOriginal, Energy).


valenceMediaArtista(Artista, Media) :-
    findall(Valence,
            (
                track(Id, _, ListaArtistas, _, _, _),
                member(Artista, ListaArtistas),
                caracteristicas_audio(Id, _, _, _, Valence, _, _)
            ),
            Valences),
    length(Valences, N),
    N > 0,
    sum_list(Valences, Soma),
    MediaOriginal is Soma/N,
    arredonda(MediaOriginal, Media).


faixasDancaveisEnergeticasArtista(Artista, Faixas, Valor) :-
    findall(Nome,
            (
                track(Id, Nome, ListaArtistas, _, _, _),
                member(Artista, ListaArtistas),
                caracteristicas_audio(Id, Danceability, Energy, _, _, _, _),
                Danceability > Valor,
                Energy > Valor
            ),
            Faixas).


artistasMaisPopulares(MinFaixas, N, ListaTop) :-
    findall(Popularidade-Artista,
            (
                track(_, _, ListaArtistas, _, _, Popularidade),
                member(Artista, ListaArtistas)
            ),
            ListaFaixas),
    processa(MinFaixas, ListaFaixas, ListaProcessada),
    sort(0, @>=, ListaProcessada, ListaOrdenada),
    length(ListaTop, N),
    append(ListaTop, _, ListaOrdenada).


sameArtist(Artista, _-Artista).

processa(_, [], []) :- !.

processa(MinFaixas, Lista1, [MediaArred-Artista|T]) :-
    nth1(1, Lista1, _-Artista),
    findall(Popularidade,
            member(Popularidade-Artista, Lista1),
            Popularidades),
    length(Popularidades, N),
    MinFaixas =< N, !,
    sum_list(Popularidades, Soma),
    Media is Soma/N,
    arredonda(Media, MediaArred),
    exclude(sameArtist(Artista), Lista1, Lista2),
    processa(MinFaixas, Lista2, T).

processa(MinFaixas, Lista1, T) :-
    nth1(1, Lista1, _-Artista),
    exclude(sameArtist(Artista), Lista1, Lista2),
    processa(MinFaixas, Lista2, T).



% Parte 2


obtemCelula((L, C), [[(L, C, Num)|_]|_], (L, C, Num)) :- !.
obtemCelula((L, C), [[_|T1]|T2], Celula) :- obtemCelula((L, C), [T1|T2], Celula), !.
obtemCelula((L, C), [[]|T2], Celula) :- obtemCelula((L, C), T2, Celula).


obtemRegiao((L, C), [Regiao|_], Regiao) :- member((L, C, _), Regiao), !.
obtemRegiao(Celula, [_|T1], Regiao) :- obtemRegiao(Celula, T1, Regiao).


naoPode(_, (L, C), Puzzle) :-
    obtemCelula((L, C), Puzzle, (L, C, Num)),
    nonvar(Num), !.

naoPode(Num1, (L, C), Puzzle) :-
    obtemRegiao((L, C), Puzzle, Regiao),
    member((_, _, Num2), Regiao),
    Num1 == Num2, !.

naoPode(Num1, (L, C), Puzzle) :-
    findall((L1, C1),
            (
                (L1 is L ; L1 is L - 1 ; L1 is L + 1),
                (C1 is C ; C1 is C - 1 ; C1 is C + 1)
            ),
            Vizinhas),
    member(Celula, Vizinhas),
    obtemCelula(Celula, Puzzle, (_, _, Num2)),
    Num1 == Num2, !.


pode(Num, (L, C), Puzzle) :- \+ naoPode(Num, (L, C), Puzzle).

pode((L, C), Puzzle, Num) :- pode(Num, (L, C), Puzzle).


insereNumero(Num1, (L, C), Puzzle) :-
    obtemCelula((L, C), Puzzle, (L, C, Num2)),
    ( nonvar(Num2), ! ; Num2 = Num1 ).


unicoCandidato(Coord, Puzzle) :-
    obtemRegiao(Coord, Puzzle, Regiao),
    length(Regiao, Max),
    findall(N, between(1, Max, N), Numeros),
    include(pode(Coord, Puzzle), Numeros, [Num]),
    insereNumero(Num, Coord, Puzzle).


regiaoQuaseCompleta(Regiao, Puzzle) :-
    length(Regiao, K),
    findall(Num, between(1, K, Num), Possiveis),
    findall(Num,
            (
                member((_, _, Num), Regiao),
                nonvar(Num)
            ),
            Existentes),
    subtract(Possiveis, Existentes, [Falta]),
    member((L, C, Valor), Regiao), var(Valor), !,
    insereNumero(Falta, (L, C), Puzzle).


unicoSitioPossivel(Regiao, Num, Puzzle) :-
    findall((L, C),
            (
                member((L, C, _), Regiao),
                pode(Num, (L, C), Puzzle)
            ),
            [Coord]),
    insereNumero(Num, Coord, Puzzle).


resolve(Puzzle) :-
    dimensao(Puzzle, Max),
    findall((L, C),
            (
                between(1, Max, L),
                between(1, Max, C)
            ),
            Coords),
    resolveAux(Coords, Puzzle).


resolveAux(Coords, Puzzle) :-
    numeroPorPreencher(Puzzle, P),
    aplicaHeuristica1(Coords, Puzzle),
    aplicaHeuristica2(Puzzle, Puzzle),
    aplicaHeuristica3(Puzzle, Puzzle),
    numeroPorPreencher(Puzzle, Q),
    (P =:= Q, ! ; resolveAux(Coords, Puzzle)).


aplicaHeuristica1([], _).

aplicaHeuristica1([Coord|T], Puzzle) :-
    unicoCandidato(Coord, Puzzle), !,
    aplicaHeuristica1(T, Puzzle).

aplicaHeuristica1([_|T], Puzzle) :-
    aplicaHeuristica1(T, Puzzle).


aplicaHeuristica2([], _).

aplicaHeuristica2([Regiao|T], Puzzle) :-
    regiaoQuaseCompleta(Regiao, Puzzle), !,
    aplicaHeuristica2(T, Puzzle).

aplicaHeuristica2([_|T], Puzzle) :-
    aplicaHeuristica2(T, Puzzle).


aplicaHeuristica3([], _).

aplicaHeuristica3([Regiao|T], Puzzle) :-
    length(Regiao, L),
    findall(Num, between(1, L, Num), Numeros),
    aplicaHeuristica3Aux(Regiao, Numeros, Puzzle),
    aplicaHeuristica3(T, Puzzle).


aplicaHeuristica3Aux(_, [], _) :- !.

aplicaHeuristica3Aux(Regiao, [Num|T], Puzzle) :-
    unicoSitioPossivel(Regiao, Num, Puzzle), !,
    aplicaHeuristica3Aux(Regiao, T, Puzzle).

aplicaHeuristica3Aux(Regiao, [_|T], Puzzle) :-
    aplicaHeuristica3Aux(Regiao, T, Puzzle).



% Parte 3


resolveTentativaErro(Puzzle) :-
    resolve(Puzzle),
    grelhaValida(Puzzle),
    ( numeroPorPreencher(Puzzle, 0), ! ; resolveTentativaErroAux(Puzzle, Puzzle) ).


grelhaValida(Puzzle) :- \+ existemVizinhasIguais(Puzzle).


existemVizinhasIguais(Puzzle) :-
    member(Regiao, Puzzle),
    member((L, C, Num), Regiao),
    vizinhas((L, C), Vizinhas),
    member(Vizinha, Vizinhas),
    obtemCelula(Vizinha, Puzzle, (_, _, NumVizinha)),
    Num == NumVizinha.


resolveTentativaErroAux([Regiao|_], Puzzle) :-
    numeroPorPreencher([Regiao], N),
    N > 0, !,
    length(Regiao, L),
    findall(Num, between(1, L, Num), Numeros),
    resolveTentativaErroRegiao(Regiao, Numeros, Puzzle).

resolveTentativaErroAux([_|T], Puzzle) :-
    resolveTentativaErroAux(T, Puzzle).


resolveTentativaErroRegiao([(L, C, Num)|_], Numeros, Puzzle) :-
    var(Num), !,
    resolveTentativaErroCoord((L, C), Numeros, Puzzle).

resolveTentativaErroRegiao([_|T], Numeros, Puzzle) :-
    resolveTentativaErroRegiao(T, Numeros, Puzzle).


resolveTentativaErroCoord(Coord, [Num|_], Puzzle) :-
    pode(Num, Coord, Puzzle),
    insereNumero(Num, Coord, Puzzle),
    resolveTentativaErro(Puzzle), !.

resolveTentativaErroCoord(Coord, [_|T], Puzzle) :-
    resolveTentativaErroCoord(Coord, T, Puzzle).
