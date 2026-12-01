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

  readonly property string dir: Quickshell.env("HOME") + "/Imágenes/Pins"
  property var files: []
  property int current: 0

  property var phrases: [
    "Hoy Tambien, una linea al frente.",
    "No Sueltes el ritmo.",
    "Otra mas y a darle",
    "Hoy es un buen dia para morir y volver a nacer",
    "Que Maravlla vamos a construir hoy"
  ]

  function pick() {
    if (!root.files.length) return
    root.current = Math.floor(Math.random() * root.files.length)
  }

  Image {
    anchors.fill: parent
    fillMode: Image.PreserveAspectCrop
    source: root.files.length
      ? "file://" + root.dir + "/" + root.files[root.current]
      : ""
  }

  Rectangle {
    anchors.fill: parent
    radius: 12
    color: LockTheme.overlay
  }

  Text {
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.bottom: parent.bottom
    anchors.margins: 12
    text: root.phrases[root.current % root.phrases.length]
    font.family: Theme.fontFamily
    font.pixelSize: 12
    font.bold: true
    color: Palette.foreground
    wrapMode: Text.WordWrap
    horizontalAlignment: Text.AlignHCenter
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
      "-printf", "%f\n"
    ]

    stdout: SplitParser {
      splitMarker: "\n"
      onRead: data => {
        if (data && data.length) {
          root.files = root.files.concat(data)
          root.pick()
        }
      }
    }
  }
}
