// Jobs with dependencies
void UsubmitGraph::Run(TaskGraph& g) {
    for (auto& task : g.topoSort())
        if (task.depsDone()) jobQueue.push(task);  // <-- DAG execution
}
