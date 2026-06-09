// Push/pop UI screens
fn openPauseMenu() { uiStack.push(&pauseScreen); }
fn closeTop() { uiStack.pop(); }
fn drawMenus() {
    for (uiStack) |*| m m.draw();  // <-- layered menus
}
