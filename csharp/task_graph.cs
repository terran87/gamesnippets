// Jobs with dependencies
void submitGraph(ref TaskGraph g) {
    foreach (var task in g.topoSort())
        if (task.depsDone()) jobQueue.push(task);  // <-- DAG execution
}
