# Stretch center, keep corners fixed
func draw_nine_slice(Texture& t, Rect dst, int border) -> void:
	blit(t, cornerTL, dst.cornerTL(border))
	blitStretch(t, edgeTop, dst.topEdge(border))  # <-- 9 regions
	blitStretch(t, center, dst.center(border))
