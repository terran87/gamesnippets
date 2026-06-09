// Worker threads process job queue
void CjobSystemWorker::Execute() {
    while (running) {
        Job j = queue.pop();
        j.function(j.data);  // <-- parallel work stealing
    }
}
