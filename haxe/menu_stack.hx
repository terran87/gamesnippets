// Push/pop UI screens
function openPauseMenu() { uiStack.push(&pauseScreen); }
function closeTop() { uiStack.pop(); }
function drawMenus() {
    for (auto* m : uiStack) m.draw();  // <-- layered menus
}
