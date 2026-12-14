/*=========================================
 *              ᯓᡣ𐭩Djxs4n.ᐟ⊹
 *            DJXS4N QUICKSHELL
 *     PESTAÑA CARPETAS (FILEBROWSER)
 *  ~/.config/quickshell/djxs4n/launcher/FilesTab.qml
 ===========================================*/
import Quickshell
import Quickshell.Io 
import QtQuick 
import QtQuick.Layouts 
import "../common/"

Item {
  id: root 

  property string currentDir: AppLauncherState.lastFolder
  property var rawItems: []
  readonly property var filteredItems: _filterIte,s(rawItems, AppLauncherState.searchQuery)

  function _filterItems(items, query) {
    if (!items) return []
    const q = (query || "").trim().toLowerCase()
    if (q.length === 0) return items 
    return items.filter(it => it.name === ".." || it.name.toLowerCase().indexOf(q) !== -1)
  }

  function loadDir(dirPath: string): void {
    const target = dirPath || AppLauncherState.lastFolder || Quickshell.env("HOME")
    listProc.targetDir = target 
    listProc.running = false 
    listProc.running = true 
  }

  function iconFor(item): string {
    if (item.name === "..") return "󰘌"
    if (item.isDir) return ""
    if (item.isExec) return "󰌧"
    const lower = item.name.toLowerCase()
    if (/\.(png|jpg|jpeg|webp|svg|gif)$/.test(lower)) return ""
    if (/\.(txt|md|json|qml|conf|py|sh|js|ts|lua|qmldir|pdf|docx|xml)$/.test(lower)) return "󰈙"
    return "󱔗"
  }

  function openItem(item): void {
    if (item.isDir) {
      AppLauncherState.searchQuery = ""
      AppLauncherState.selectedIndex = 0
      AppLauncherState.setLastFolder(item.path)
      loadDir(item.path)
      return
    }
    if (item.isExec) {
      Quickshell.execDetached([item.path])
    } else {
      Quickshell.execDetached(["xdg-open", item.path])
    }
    AppLauncherState.hide()
  }

  Component.onCompleted: {
    if (visible) loadDir(AppLauncherState.lastFolder)
  }

  onVisibleChanged: {
    if (visible) loadDir(AppLauncherState.lastFolder)
  }

  Connections {
    target: AppLauncherState
    function onLauncherVisibleChanged(){
      if (AppLauncherState.launcherVisible && root.visible) {
        root.loadDir(AppLauncherState.lastFolder)
      }
    }
  }
  
  Process {
    id: listProc
    property string targetDir: AppLauncherState.lastFolder
    command: [
      "python3", "-c",
      "import os, json, sys\n" +
      "p = os.path.abspath(sys.argv[1]) if len(sys.argv) > 1 else os.path.expanduser('~')\n" +
      "if not os.path.isdir(p): p = os.path.expanduser('~')\n" +
      "entries = []\n" +
      "if p != '/': entries.append({'name': '..', 'path': os.path.dirname(p), 'isDir': True, 'isExec': False})\n" +
      "items = []\n" +
      "try:\n" +
      "  for name in os.listdir(p):\n" +
      "    if name.startswith('.'): continue\n" +
      "    full = os.path.join(p, name)\n" +
      "    is_dir = os.path.isdir(full)\n" +
      "    is_exec = (not is_dir) and (os.access(full, os.X_OK) or name.lower().endswith('.appimage'))\n" +
      "    items.append({'name': name, 'path': full, 'isDir': is_dir, 'isExec': is_exec})\n" +
      "except PermissionError: pass\n" +
      "items.sort(key=lambda x: (not x['isDir'], x['name'].lower()))\n" +
      "print(json.dumps({'dir': p, 'items': entries + items}))",
      targetDir
    ]
    stdout: StdioCollector {
      onStreamFinished: {
        try {
          const parsed = JSON.parse(this.text)
          root.currentDir = parsed.dir || root.currentDir
          root.rawItems = Array.isArray(parsed.items) ? parsed.items : []
        } catch (e) {
          root.rawItems = []
        }
      }
    }
  }

  ColumnLayout {
    anchors.fill: parent
    anchors.margins: 10
    spacing: 8

    // Subcabecera: Current directory
    Rectangle {
      Layout.fillWidth: true
      Layout.preferredHeight: 30
      radius: 8
      color: Theme.alpha(Theme.island, 0.9)
      border.width: 1
      border.color: Theme.border

      RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 10
        anchors.rightMargin: 10
        spacing: 8

        Glyph {
          text: "󰉋"
          color: Theme.orange
        }

        Label {
          Layout.fillWidth: true
          text: "Current directory: " + root.currentDir
          color: Theme.text
          font.pixelSize: 11
          elide: Text.ElideMiddle
        }
      }
    }
    // Grid 2 columnas estilo Rofi
    GridView {
      id: grid
      Layout.fillWidth: true
      Layout.fillHeight: true
      clip: true
      boundsBehavior: Flickable.StopAtBounds

      cellWidth: Math.floor(width / 2)
      cellHeight: 44
      model: root.filteredItems
      currentIndex: AppLauncherState.selectedIndex

      delegate: Item {
        required property var modelData
        required property int index

        readonly property bool selected: AppLauncherState.selectedIndex === index
        readonly property bool hovered: rowMouse.containsMouse

        width: grid.cellWidth
        height: grid.cellHeight

        Rectangle {
          anchors.fill: parent
          anchors.margins: 3
          radius: 8
          color: selected
            ? Theme.pill
            : (hovered ? Theme.alpha(Theme.island, 0.95) : Theme.alpha(Theme.background, 0.78))
          border.width: 1
          border.color: selected ? Theme.accent : Theme.alpha(Theme.border, hovered ? 0.9 : 0.45)

          Behavior on color { ColorAnimation { duration: 100 } }

          RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 10
            anchors.rightMargin: 10
            spacing: 8

            Glyph {
              text: root.iconFor(modelData)
              font.pixelSize: 15
              color: selected
                ? Theme.pillText
                : (modelData.isDir ? Theme.orange : (modelData.isExec ? Theme.cyan : Theme.muted))
            }

            Label {
              Layout.fillWidth: true
              text: modelData.name
              color: selected ? Theme.pillText : Theme.text
              font.pixelSize: 11
              font.bold: selected || modelData.isDir
              elide: Text.ElideRight
            }
          }

          MouseArea {
            id: rowMouse
            anchors.fill: parent
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onEntered: AppLauncherState.selectedIndex = index
            onClicked: root.openItem(modelData)
          }
        }
      }
    }
  }
}
