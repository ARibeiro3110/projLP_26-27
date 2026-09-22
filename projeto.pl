:- encoding(utf8).
:- style_check(-discontiguous).
:- set_prolog_flag(answer_write_options,[max_depth(0)]).
:- [codigoAuxiliar].
:- [spotify_kb].
:- [puzzlesSuguru_publicos].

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
    sort(GenerosOriginal, Generos).


faixaMaisPopularArtista(Artista, Nome, Popularidade) :-
    findall((Popularidade, Nome),
            (
                track(_, Nome, ListaArtistas, _, _, Popularidade),
                member(Artista, ListaArtistas)
            ),
            FaixasArtista),
    sort(FaixasArtista, FaixasOrdenadas),
    length(FaixasOrdenadas, N),
    nth1(N, FaixasOrdenadas, (Popularidade, Nome)).


faixaMaisEnergeticaArtista(Artista, Nome, Energy) :-
    findall((Energy, Nome),
            (
                track(Id, Nome, ListaArtistas, _, _, _),
                member(Artista, ListaArtistas),
                caracteristicas_audio(Id, _, Energy, _, _, _, _)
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

processa(MinFaixas, Lista1, [_-Artista|T]) :-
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


insereNumero(Num1, (L, C), Puzzle) :-
    obtemCelula((L, C), Puzzle, (L, C, Num2)),
    ( nonvar(Num2), ! ; Num2 = Num1 ).
