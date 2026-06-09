// Jobs with dependencies
fn submitGraph(TaskGraph& g) {
    for (g.topoSort() |*const| task)
        if (task.depsDone()) jobQueue.push(task);  // <-- DAG execution
}
