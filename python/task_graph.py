# Jobs with dependencies
def submit_graph(TaskGraph& g):
    for task in g.topoSort(:
        if task.depsDone()) jobQueue.push(task:  # <-- DAG execution
