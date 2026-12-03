% ARTI 401 - Lab 12
% Graphs - Task 1: finding the path between cities (directed graph)

% Facts
edge('Makkah', 'Madinah').
edge('Makkah', 'Riyadh').
edge('Madinah', 'Makkah').
edge('Madinah', 'Taif').
edge('Madinah', 'Tabuk').
edge('Taif', 'Tabuk').
edge('Taif', 'Dammam').
edge('Tabuk', 'Taif').
edge('Riyadh', 'Dammam').
edge('Dammam', 'Qatif').
edge('Dammam', 'Riyadh').
edge('Qatif', 'Madinah').
edge('Qatif', 'Dammam').

% Rules
% travel(From, To, Path_List)
travel(From, To, Path) :-
    path(From, To, [From], P),
    reverse(P, Path).

% path(From, To, Visited_List, Path_List)
path(X, X, P, P).
path(X, Y, V, P) :-
    edge(X, Z),
    not(member(Z, V)),
    path(Z, Y, [Z|V], P).

% Test queries (press ; to get the next answer)
% ?- travel('Dammam', 'Madinah', P).
% ?- travel('Riyadh', 'Makkah', P).
% ?- travel('Makkah', 'Riyadh', P).
% ?- travel('Makkah', 'Madinah', P).
