# Angle, projection, facing tests
def dot(vec3 a, vec3 b):  # -> float
    def facing(vec3 forward, vec3 toTarget):  # -> bool
        return dot(normalize(forward), normalize(toTarget)) > 0.7f  # <-- cosine similarity
