// Plan sequence of actions to satisfy goal
List<Action> plan(WorldState start, WorldState goal) {
    auto path = aStar(stateSpace, start, goal, actionCost);  // <-- action planning
    return extractActions(path);
}
