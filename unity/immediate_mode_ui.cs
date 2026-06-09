// Screen-space ortho UI layer (Unity UI Toolkit / uGUI)
public class HUD : MonoBehaviour {
    void OnGUI() {
        foreach (var w in widgets)
            GUI.DrawTexture(w.bounds, w.texture);  // <-- HUD on top
    }
}
