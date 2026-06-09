// Entity Component System (Unity DOTS / MonoBehaviour)
public class MoveSystem : MonoBehaviour {
    void Update() {
        foreach (var p in positions)
            p.x += vel.x * Time.deltaTime;  // <-- systems iterate components
    }
}
