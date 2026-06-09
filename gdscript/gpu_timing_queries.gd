# Measure GPU pass duration
func time_pass(const char* name, std::function<void()> pass) -> void:
	GLuint q; glGenQueries(1, &q)
	glBeginQuery(GL_TIME_ELAPSED, q)
	pass()
	glEndQuery(GL_TIME_ELAPSED)  # <-- GPU timestamp
