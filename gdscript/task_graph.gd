# Jobs with dependencies
func submit_graph(TaskGraph& g) -> void:
	for task in g.topoSort(:
		if (task.depsDone()) jobQueue.push(task)  # <-- DAG execution
