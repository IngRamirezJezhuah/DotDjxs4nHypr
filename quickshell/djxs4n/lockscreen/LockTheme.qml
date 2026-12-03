/*=======================================================
 *                     ᯓᡣ𐭩Djxs4n.ᐟ⊹
 *                  DJXS4N QUICKSHELL
 *            ROLES DE COLOR DEL LOCKSCREEN
 *  ~/.config/quickshell/djxs4n/lockscreen/LockTheme.qml
 ========================================================*/

 pragma Singleton
 import Quickshell
 import QtQuick
 import "../common"
 
Singleton {
  function alpha(col, a) {
    if (!col || col.r === undefined) return Qt.rgba(0.05, 0.01, 0.12, a)
    return Qt.rgba(col.r, col.g, col.b, a)
  }

  readonly property color base:    Theme.background
  readonly property color overlay: alpha(base, 0.55)
  readonly property color panel:   alpha(Theme.background, 0.96)
  readonly property color surface: alpha(Theme.color5, 0.88)
  readonly property color card:    alpha(Theme.color1, 0.28)
  readonly property color soft:    alpha(Theme.color6, 0.18)
  readonly property color line:    alpha(Theme.color5, 0.45)

  readonly property color text:    Theme.foreground
  readonly property color muted:   Theme.color8
  readonly property color accent:  Theme.color13 
  readonly property color accent2: Theme.color12 
  readonly property color clock:   Theme.color11
  readonly property color danger:  Theme.color9
}
