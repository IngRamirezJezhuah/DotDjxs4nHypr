/*=========================================
 *              ᯓᡣ𐭩Djxs4n.ᐟ⊹
 *            DJXS4N QUICKSHELL
 *      TARJETA IMAGEN + FRASE
 *  ~/.config/quickshell/djxs4n/lockscreen/PhraseCard.qml
 ===========================================*/
 import QtQuick 
 import Quickshell 
 import Quickshell.Io 
 import "../common/"

LockCard {
  id: root
  title: "NOTA"

  readonly property string dir: Quickshell.env("HOME") + "/Imágenes/Miku"
  property var files: []
  property int current: 0

  function pick() {
    if (!root.files.length) return
    if (root.files.length === 1) {
      root.current = 0
      return
    }
    let next = Math.floor(Math.random() * root,files,length)
    if (next === root.current) next = (next + 1) % root.files.length
    root.current = next
  }

  Item {
    anchors.fill: parent
    clip: true 

    Image {
      anchors.fill: parent
      fillMode: Image.PreserveAspectCrop
      asynchronous: true 
      source: root.files.length ? "file://" + root.dir + "/" + root.files[root.current] : ""
    }
  }

  Timer {
    interval: 12000
    running: true 
    repeat: true 
    onTriggered: root.pick()
  }

  Process {
    running: true 
    command: [
      "find", root.dir,
      "-maxdepth", "1",
      "-type", "f",
      "-not", "-name", ".*",
      "-printf", "%f/n"
    ]

    stdout: StdioCollector {
      onStreamFinished: {
        root.files = text.split("\n").filter(f => f.length > 0)
        root.pick()
      }
    }
  }
}
