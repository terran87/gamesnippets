# Plan sequence of actions to satisfy goal
def plan(WorldState start, WorldState goal):  # -> std::vector<Action>
    auto path = aStar(stateSpace, start, goal, actionCost)  # <-- action planning
    def extract_actions(path):  # -> return
