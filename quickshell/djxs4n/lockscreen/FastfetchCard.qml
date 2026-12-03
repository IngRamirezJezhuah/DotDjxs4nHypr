/*=========================================
 *              ᯓᡣ𐭩Djxs4n.ᐟ⊹
 *            DJXS4N QUICKSHELL
 *         TARJETA FASTFETCH REAL
 *  ~/.config/quickshell/djxs4n/lockscreen/FastfetchCard.qml
 ===========================================*/

import QtQuick 
import QtQuick.Layouts
import Quickshell.Io 
import "../common"

LockCard {
  id: root
  title: "SYSTEM"
  color: LockTheme.card

  property var info: ({})

  function humanBytes(v) {
    const b = Number(v || 0)
    return b >= 1073741824
      ? (b / 1073741824).toFixed(1) + " GiB"
      : (b / 1048576).toFixed(0) + " MiB"
  }

  function parse(txt) {
    try {
      const arr = JSON.parse(txt)
      const m = {}

      for (const e of arr) {
        const r = e.result
        if (!r) continue

        if (e.type === "OS")     m.os = r.prettyName || r.name
        if (e.type === "Kernel") m.kernel = r.release || r.name
        if (e.type === "WM")     m.wm = r.prettyName || r.processName
        if (e.type === "Shell")  m.shell = r.exeName || r.prettyName
        if (e.type === "CPU")    m.cpu = r.cpu || r.codeName
        if (e.type === "GPU") {
          const gpus = Array.isArray(r) ? r : [r]
          const pick = gpus.find(g => g.type === "Discrete") || gpus[0]
          if (pick) m.gpu = pick.name
        }
        if (e.type === "Memory") m.memory = humanBytes(r.used) + " / " + humanBytes(r.total)
      }

      info = m
    } catch (err) {
      info = { os: "fastfetch" }
    }
  }

  RowLayout {
    anchors.fill: parent
    spacing: 12

    // Logo de la distro
    Text {
      Layout.alignment: Qt.AlignVCenter
      text: "\uf32f"
      font.family: Theme.fontFamily
      font.pixelSize: 44
      color: LockTheme.accent2
    }

    ColumnLayout {
      Layout.fillWidth: true
      Layout.fillHeight: true
      spacing: 2

      Repeater {
        model: ["os", "kernel", "wm", "shell", "cpu", "gpu", "memory"]

        RowLayout {
          Layout.fillWidth: true
          spacing: 6

          Text {
            text: modelData.toUpperCase()
            font.family: Theme.fontFamily
            font.pixelSize: 10
            font.bold: true
            color: LockTheme.muted
            Layout.preferredWidth: 46
          }

          Text {
            Layout.fillWidth: true
            text: root.info[modelData] || "…"
            font.family: Theme.fontFamily
            font.pixelSize: 11
            color: LockTheme.text
            elide: Text.ElideRight
          }
        }
      }
    }
  }

  Process {
    id: fetchProc
    running: true
    command: ["fastfetch", "--format", "json"]

    stdout: StdioCollector {
      onStreamFinished: root.parse(text)
    }
  }
}
/*
LockCard {
  id: root
  title: "SYSTEM"
  color: LockTheme.card

  property var info: ({})

  function humanBytes(v) {
    const b = Number(v || 0)
    return b >= 1073741824
      ? (b / 1073741824).toFixed(1) + " GiB"
      : (b / 1048576).toFixed(0) + " MiB"
  }

  function parse(txt) {
    try {
      const arr = JSON.parse(txt)
      const m = {}

      for (const e of arr) {
        const r = e.result
        if (!r) continue

        if (e.type === "OS")     m.os = r.prettyName || r.name
        if (e.type === "Kernel") m.kernel = r.release || r.name
        if (e.type === "WM")     m.wm = r.prettyName || r.processName
        if (e.type === "Shell")  m.shell = r.exeName || r.prettyName
        if (e.type === "CPU")    m.cpu = r.cpu || r.codeName
        if (e.type === "GPU") {
          const gpus = Array.isArray(r) ? r : [r]
          const pick = gpus.fing(g => g.type == "Discrete") || gpus[0]
          if (pick) m.gpu = pick.name
        }
        if (e.type === "Memory") m.memory = humanBytes(r.used) + " / " + humanBytes(r.total)
      }

      info = m
    } catch (err) {
      info = { os: "fastfetch" }
    }
  }

  RowLayout {
    anchors.fill: parent 
    spacing: 12

    // Logo de la distro
    Text {
      Layout.alignment: Qt.AlignVCenter
      text: "\uf32f"
      font.family: Theme.fontFamily
      font.pixelSize: 44 
      color: LockTheme.accent2 
    }

    ColumnLayout {
      Layout.fillWidth: true 
      Layout.fillHeight: true 
      spacing: 2 

      Repeater {
        model: ["os", "kernel", "wm", "shell", "cpu", "gpu", "memory"]

        RowLayout {
          Layout.fillWidth: true 
          spacing: 6
          Text {
            text: modelData.toUpperCase
            font.family: Theme.fontFamily
            font.bold: true 
            color: LockTheme.muted 
            Layout.preferredWidth: 46
          }

          Text {
            Layout.fillWidth: true 
            text: root.info[modelData] || "..."
            font.family: Theme.fontFamily
            font.pixelSize: 11
            color: LockTheme.text 
            elide: Text.ElideRight
          }
        }
      }
    }

    Process {
      id: fetchProc
      running: true 
      command: ["fastfetch", "--format", "json"]

      stdout: StdioCollector {
        onStreamFinished: root.parse(text)
      }
    }
  }
}
*/ 
