from inspect import signature
from searchGeneric import AStarSearcher
from searchProblem import Arc, Search_problem_from_explicit_graph

# Each arc contains its start, destination and actual cost.
arcs = [
    Arc('a','b',5), Arc('a','c',5),
    Arc('b','d',5), Arc('b','e',2),
    Arc('e','c',2), Arc('e','g',3),
    Arc('c','f',2), Arc('c','g',5),
    Arc('f','g',1)
]
# The table lists f twice. Use 2 first, then try 3.
hmap = {'a':7, 'b':3, 'c':4, 'd':2, 'e':3, 'f':2, 'g':0}
nodes = set(hmap)

options = dict(nodes=nodes, arcs=arcs, start='a', goals={'g'}, hmap=hmap)
for key in ('title','name'):
    if key in signature(Search_problem_from_explicit_graph).parameters:
        options[key] = 'Week 6'
problem = Search_problem_from_explicit_graph(**options)

if __name__ == '__main__':
    searcher = AStarSearcher(problem)
    searcher.max_display_level = 4  # Show the selected paths.
    solution = searcher.search()
    if solution is None:
        print('No route found')
    else:
        path = list(solution.nodes())
        if path[0] != 'a':
            path.reverse()
        print('Path', ' -> '.join(path))
        print('Cost', solution.cost)
        print('Paths selected', searcher.num_expanded)
