# Only replicate nearby/relevant entities
func replicate(Client& c) -> void:
	for e in entities:
		if (dist(c.pos, e.pos) < c.interestRadius)
		c.sendUpdate(e)  # <-- AOI filter
