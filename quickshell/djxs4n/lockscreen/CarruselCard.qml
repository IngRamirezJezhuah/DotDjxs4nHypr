/*=========================================
 *              ᯓᡣ𐭩Djxs4n.ᐟ⊹
 *            DJXS4N QUICKSHELL
 *      TARJETA IMAGEN + FRASE
 *  ~/.config/quickshell/djxs4n/lockscreen/PhraseCard.qml
 ===========================================*/
 import QtQuick 
 import QtQuick.Effects
 import Quickshell 
 import Quickshell.Io 
 import "../common/"

LockCard {
  id: root
  title: "GALERIA"
  color: LockTheme.card
  implicitHeight: 220

  readonly property string dir: Quickshell.env("HOME") + "/Imágenes/wallpapers"
  property var files: []
  property int current: 0

  function pick() {
    if (!root.files.length) return
    if (root.files.length === 1) {
      root.current = 0
      return
    }
    let next = Math.floor(Math.random() * root.files.length)
    if (next === root.current) next = (next + 1) % root.files.length
    root.current = next
  }

  Item {
    anchors.fill: parent
    //clip: true 

    Image {
      id: photo
      anchors.fill: parent
      fillMode: Image.PreserveAspectCrop
      asynchronous: true 
      source: root.files.length ? "file://" + root.dir + "/" + root.files[root.current] : ""
    }

    Rectangle {
      id: photoMask
      anchors.fill: parent 
      radius: 12
      visible: false 
      layer.enabled: true 
    }

    MultiEffect {
      anchors.fill: parent
      source: photo 
      maskEnabled: true 
      maskSource: photoMask 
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
      "(", "-iname", "*.jpg", "-o", "-iname", "*.jpeg", "-o", "-iname", "*.png", "-o", "-iname", "*.webp", ")",
      "-printf", "%f\n"
    ]

    stdout: StdioCollector {
      onStreamFinished: {
        root.files = text.split("\n").filter(f => f.length > 0)
        root.pick()
      }
    }
  }
}
