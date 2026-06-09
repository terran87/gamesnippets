// Jobs with dependencies
void submitGraph(TaskGraph& g) {
    foreach (var task in g.topoSort())
        if (task.depsDone()) jobQueue.push(task);  // <-- DAG execution
}
