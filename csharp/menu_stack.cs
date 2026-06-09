// Push/pop UI screens
void openPauseMenu() { uiStack.push(&pauseScreen); }
void closeTop() { uiStack.pop(); }
void drawMenus() {
    foreach (var m in uiStack) m.draw();  // <-- layered menus
}
