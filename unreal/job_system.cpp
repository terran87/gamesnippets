// Worker threads process job queue
void UjobSystemWorker::Run() {
    while (running) {
        Job j = queue.pop();
        j.function(j.data);  // <-- parallel work stealing
    }
}
