// Push/pop UI screens
fn openPauseMenu() { uiStack.push(&pauseScreen); }
fn closeTop() { uiStack.pop(); }
fn drawMenus() {
    for m in &uiStack m.draw();  // <-- layered menus
}
