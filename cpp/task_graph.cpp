// Jobs with dependencies
void submitGraph(TaskGraph& g) {
    for (auto& task : g.topoSort())
        if (task.depsDone()) jobQueue.push(task);  // <-- DAG execution
}
