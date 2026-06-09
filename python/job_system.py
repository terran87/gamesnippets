# Worker threads process job queue
def job_system_worker():
    while running:
        Job j = queue.pop()
        j.function(j.data)  # <-- parallel work stealing
