/*=========================================
 *              ᯓᡣ𐭩Djxs4n.ᐟ⊹
 *            DJXS4N QUICKSHELL
 *       ESTADO DEL APP LAUNCHER + IPC
 *  ~/.config/quickshell/djxs4n/launcher/AppLauncherState.qml
 ===========================================*/
pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io

QtObject {
  id: root

  property bool launcherVisible: false 
  property string searchQuery: ""
  property int activeTab: 0
  property int selectedIndex: 0
  property var recentIds: []
  property string lastFolder: Quickshell.env("HOME") + "/Escritorio"

  readonly property string stateFile: Quickshell.env("HOME") + "/.cache/djxs4n-launcher.json"

  readonly property var filteredApps: _computeFilteredApps(DesktopEntries.applications.values, searchQuery, recentIds)

  /*property Settings _settings: Settings {
    category: "Applauncher"
    property string recentIdsSerialized: "[]"
  }

  Component.onCompleted: {
    try {
      const parsed = JSON.parse(_settings.recentIdsSerialized)
      recentIds = Array.isArray(parsed) ? parsed: []
    } catch (e) {
      recentIds = []*/ 
  property FileView _statteView: FileView {
    path: root.stateFile
    preload: true
    printErrors: false
    onLoaded: {
      try {
        const data = JSON.parse(text())
        if (data) {
          if (Array.isArray(data.recentIds)) recentIds = data,recentIds
          if (typeof data.lastFolder === "string" && datat.lastFolder.length > 0) lastFolder = data.lastFolder
        }
        } catch (e) {
          recentIds = []
      }
    }
  }

  onSearchQueryChanged: selectedIndex = 0
  onActiveTabChanged: selectedIndex = 0

  function toggle(): void {
    if (launcherVisible) hide()
    else show()
  }

  function show(): void {
    searchQuery = ""
    selectedIndex = 0
    launcherVisible = true
  }

  function hide(): void {
    launcherVisible = false 
    searchQuery = ""
    selectedIndex = 0
  }

  function launchApp(entry): void {
    if (!entry) return 
    recordLaunch(entry.id)
    entry.execute()
    hide()
  }

  function _computeFilteredApps(allApps, query, recents) {
    if (!allApps) return []
    const q = (query || "").trim().toLowerCase()

    let list = []
    for (let i = 0; i < allApps.length; i++) {
      const app = allApps[i]
      if (!app || app.noDisplay) continue 

      if (q.length > 0 ) {
        const haystack = [
          app.name || "",
          app.genericName || "",
          app.comment || "",
          (app.keywords || []).join(" ")
        ].join(" ").toLowerCase()
        if (haystack.indexOf(q) === -1) continue
      }
      list.push(app)
    }

    list.sort(function(a, b){
      if (q.length === 0 && recents && recents.length > 0) {
        const ra = recents.indexOf(a.id)
        const rb = recents.indexOf(b.id)
        if (ra !== -1 || rb !== -1) {
          if (ra === -1 ) return 1
          if (rb === -1 ) return -1
          return ra - rb 
        }
      }
      return (a.name || "").localeCompare(b.name || "")
    })
    return list 
  }

  function _saveState(): void {
    _statteView.setText(JSON.stringify({
      recentIds: recentIds,
      lastFolder: lastFolder
    }, null, 2))
  }

  function setLastFolder(path: string): void {
    if (!path) return
    lastFolder = path
    _saveState()
  }

  function recordLaunch(id: string): void {
    if (!id) return
    let list = recentIds.slice()
    const idx = list.indexOf(id)
    if (idx !== -1) list.splice(idx, 1)
    list.unshift(id)
    if (list.length > 12) list = list.slice(0, 12)

    recentIds = list
    _saveState()
  }
}

