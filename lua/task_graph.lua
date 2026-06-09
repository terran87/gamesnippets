-- Jobs with dependencies
function submitGraph(TaskGraph& g) 
    for _, task in ipairs(g.topoSort())
        if (task.depsDone()) jobQueue.push(task);  -- <-- DAG execution
