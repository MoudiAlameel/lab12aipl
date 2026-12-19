% Directed edges from the graph
edge('Makkah', 'Madinah').
edge('Makkah', 'Riyadh').

edge('Madinah', 'Makkah').
edge('Madinah', 'Taif').
edge('Madinah', 'Tabuk').

edge('Taif', 'Dammam').
edge('Taif', 'Tabuk').

edge('Tabuk', 'Taif').

edge('Al-Qatif', 'Madinah').
edge('Al-Qatif', 'Dammam').

edge('Dammam', 'Al-Qatif').
edge('Dammam', 'Riyadh').

edge('Riyadh', 'Dammam').

% Main rule: find a simple (cycle-free) path from Start to Goal
travel(Start, Goal, Path) :-
    dfs(Start, Goal, [Start], RevPath),
    reverse(RevPath, Path).

% Base case: destination reached
dfs(Goal, Goal, Visited, Visited).

% Recursive step: follow an edge to an unvisited city
dfs(Current, Goal, Visited, Path) :-
    edge(Current, Next),
    \+ member(Next, Visited),
    dfs(Next, Goal, [Next | Visited], Path).
