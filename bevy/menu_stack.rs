// Push/pop UI screens
fn openPauseMenu() { uiStack.push(&pauseScreen); }
fn closeTop() { uiStack.pop(); }
fn drawMenus() {
    for (auto* m : uiStack) m.draw();  // <-- layered menus
}
