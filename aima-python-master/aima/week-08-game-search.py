import sys

children = {'a': ['b','c'], 'b': ['d','e'], 'c': ['f','g'],
            'd': ['i','j'], 'e': ['k','l'], 'f': ['m','n'], 'g': ['o','p']}
scores = {'i':8, 'j':6, 'k':7, 'l':5, 'm':4, 'n':3, 'o':9, 'p':2}


def reference(state, leaves, prune=False, alpha=-float('inf'), beta=float('inf')):
    # Work up from the leaves to check the value and the principal path.
    if state in scores:
        leaves.append(state)
        return scores[state], [state]
    maximise = state not in ('b', 'c')
    best = None
    for child in children[state]:
        value, path = reference(child, leaves, prune, alpha, beta)
        if best is None or (value > best if maximise else value < best):
            best, route = value, [state] + path
        if maximise:
            alpha = max(alpha, best)
        else:
            beta = min(beta, best)
        if prune and alpha >= beta:
            break
    return best, route


def run(use_aima):
    if use_aima:
        # Support both flat and packaged versions of aima-python.
        if __package__:
            from . import games
        else:
            import games

        class Week8Game(games.Game):
            initial = 'a'

            def actions(self, state):
                return children.get(state, [])

            def result(self, state, move):
                return move  # The action is the destination node.

            def terminal_test(self, state):
                return state in scores

            def to_move(self, state):
                return 'MIN' if state in ('b','c') or state in scores else 'MAX'

            def utility(self, state, player):
                self.visits.append(state)
                return scores[state] if player == 'MAX' else -scores[state]

        game = Week8Game()
        minimax = getattr(games, 'minmax_decision', None) or games.minimax_decision
        ab = getattr(games, 'alpha_beta_search', None) or games.alphabeta_search

    for pruning in (False, True):
        leaves = []
        value, route = reference('a', leaves, pruning)
        move = route[1]
        if use_aima:
            game.visits = []
            search = ab if pruning else minimax
            move = search(game.initial, game)
            assert move == route[1], (move, route)
            leaves = game.visits
        print('AIMA' if use_aima else 'Independent check',
              'Alpha-beta' if pruning else 'Minimax')
        print('Best move:', move, '| Backed-up value (reference):', value)
        print('Optimal play:', ' -> '.join(route))
        print('Leaves evaluated:', leaves)
        print('Leaves skipped:', [n for n in scores if n not in leaves])


if __name__ == '__main__':
    run('--check' not in sys.argv)
