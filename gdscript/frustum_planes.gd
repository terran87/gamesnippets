# Extract 6 planes from view-projection matrix
func extract_frustum(mat4 vp, Plane planes[6]) -> void:
	planes[0] = planeFromRow(vp, 3, 0)  # left
	planes[1] = planeFromRow(vp, 3, 1)  # right  <-- for culling
	  # ... top, bottom, near, far
