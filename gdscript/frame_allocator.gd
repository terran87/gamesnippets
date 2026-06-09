# Per-frame temp memory, reset each tick
void* frameAlloc(size_t n)
return bumpAlloc(&frameArena, n)
func end_frame() -> void:
	frameArena.offset = 0  # <-- wipe all frame temps at once
