// Jobs with dependencies
fn submitGraph(TaskGraph& g) {
    for task in &mut g.topoSort()
        if (task.depsDone()) jobQueue.push(task);  // <-- DAG execution
}
