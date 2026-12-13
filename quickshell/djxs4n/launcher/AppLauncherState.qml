/*=========================================
 *              ᯓᡣ𐭩Djxs4n.ᐟ⊹
 *            DJXS4N QUICKSHELL
 *       ESTADO DEL APP LAUNCHER + IPC
 *  ~/.config/quickshell/djxs4n/launcher/AppLauncherState.qml
 ===========================================*/
pragma Singleton
import QtQuick
import QtCore
import Quickshell

QtObject {
  id: root

  property bool launcherVisible: false 
  property string searchQuery: ""
  property int activeTab: 0
  property var recentIds: []

  property Settings _settings: Settings {
    category: "Applauncher"
    property string recentIdsSerialized: "[]"
  }

  Component.onCompleted: {
    try {
      const parsed = JSON.parse(_settings.recentIdsSerialized)
      recentIds = Array.isArray(parsed) ? parsed: []
    } catch (e) {
      recentIds = []
    }
  }

  function toggle(): void {
    if (launcherVisible) hide()
    else show()
  }

  function show(): void {
    searchQuery = ""
    launcherVisible = true
  }

  function hide(): void {
    launcherVisible = false 
    searchQuery = ""
  }

  function recordLaunch(id: string): void {
    if (!id) return
    let list = recentIds.slice()
    const idx = list.indexOf(id)
    if (idx !== -1) list.splice(idx, 1)
    list.unshift(id)
    if (list.length > 12) list = list.slice(0, 12)

    recentIds = list
    _settings.recentIdsSerialized = JSON.stringify(list)
  }
}

