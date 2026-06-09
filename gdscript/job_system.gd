# Worker threads process job queue
func job_system_worker() -> void:
	while (running)
	Job j = queue.pop()
	j.function(j.data)  # <-- parallel work stealing
