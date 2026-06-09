// Jobs with dependencies
// CPU-side — pseudo HLSL comment form
// void submitGraph(TaskGraph& g) {
//     for (auto& task : g.topoSort())
//         if (task.depsDone()) jobQueue.push(task);  // <-- DAG execution
// }
