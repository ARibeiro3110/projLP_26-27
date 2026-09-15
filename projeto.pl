:- encoding(utf8).
:- style_check(-discontiguous).
:- set_prolog_flag(answer_write_options,[max_depth(0)]).
:- [codigoAuxiliar].
:- [spotify_kb].
:- [puzzlesSuguru_publicos].

% swipl -l projeto.pl -g run_tests -t halt testes_publicos.plt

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

% track(Id, Nome, ListaArtistas, Album, Genero, Popularidade)
% caracteristicas_audio(Id, Danceability, Energy, Loudness, Valence, Tempo, Pitch)
