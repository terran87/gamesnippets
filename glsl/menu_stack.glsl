// Push/pop UI screens
// CPU-side technique — pseudo-code in shader comment form
// void openPauseMenu() { uiStack.push(&pauseScreen); }
// void closeTop() { uiStack.pop(); }
// void drawMenus() {
//     for (auto* m : uiStack) m->draw();  // <-- layered menus
// }