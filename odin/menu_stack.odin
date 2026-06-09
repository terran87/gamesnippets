// Push/pop UI screens
openPauseMenu :: proc() { uiStack.push(&pauseScreen); }
closeTop :: proc() { uiStack.pop(); }
drawMenus :: proc() {
    for (auto* m : uiStack) m.draw();  // <-- layered menus
}
