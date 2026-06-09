// Jobs with dependencies
submitGraph :: proc(TaskGraph& g) {
    for &task in g.topoSort()
        if (task.depsDone()) jobQueue.push(task);  // <-- DAG execution
}
