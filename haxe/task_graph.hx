// Jobs with dependencies
function submitGraph(TaskGraph& g) {
    for (task in g.topoSort())
        if (task.depsDone()) jobQueue.push(task);  // <-- DAG execution
}
