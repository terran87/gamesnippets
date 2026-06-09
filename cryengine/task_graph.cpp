// Jobs with dependencies
void CsubmitGraph::Execute(TaskGraph& g) {
    for (auto& task : g.topoSort())
        if (task.depsDone()) jobQueue.push(task);  // <-- DAG execution
}
