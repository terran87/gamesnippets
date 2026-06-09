// Plan sequence of actions to satisfy goal
// CPU-side technique — pseudo-code in shader comment form
// std::vector<Action> plan(WorldState start, WorldState goal) {
//     auto path = aStar(stateSpace, start, goal, actionCost);  // <-- action planning
//     return extractActions(path);
// }