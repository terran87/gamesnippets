// Push/pop UI screens
void openPauseMenu() { uiStack.push(&pauseScreen); }
void closeTop() { uiStack.pop(); }
void drawMenus() {
    for (auto* m : uiStack) m->draw();  // <-- layered menus
}
