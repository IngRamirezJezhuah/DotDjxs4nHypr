/*=========================================
 *              ᯓᡣ𐭩Djxs4n.ᐟ⊹
 *            DJXS4N QUICKSHELL
 *       PALETA WALLUST (qml_color.json)
 *  ~/.config/quickshell/djxs4n/common/Palette.qml
 ===========================================*/ 
pragma Singleton
import Quickshell
import Quickshell.Io
import QtQuick 

Singleton {
  id: root

  readonly property string file: Quickshell.shellPath("qml_color.json")
  property var map: ({})

  function c(name, fb) {
    if (!map || typeof map !== "object") return fb
    const v = map[name]
    return (typeof v === "string" && v.length > 0) ? v : fb
  }

  function parse(txt) {
    try {
      const obj = JSON.parse(txt)
      if (obj && typeof obj === "object") map = obj
    } catch (e) {
      console.warn("palette: JSON invalido, se conserva la paleta anterior")
    }
  }

  readonly property string background: c("background", "#29242A")
  readonly property string foreground: c("foreground", "#F7E1D2")
  readonly property string cursor:     c("cursor",     "#CC8E85")

  readonly property string color0:  c("color0",  "#4F4A50")
  readonly property string color1:  c("color1",  "#782C29")
  readonly property string color2:  c("color2",  "#792C29")
  readonly property string color3:  c("color3",  "#79312E")
  readonly property string color4:  c("color4",  "#7F5E60")
  readonly property string color5:  c("color5",  "#827479")
  readonly property string color6:  c("color6",  "#AD7E5F")
  readonly property string color7:  c("color7",  "#EBCBB7")
  readonly property string color8:  c("color8",  "#A48E80")
  readonly property string color9:  c("color9",  "#A03B37")
  readonly property string color10: c("color10", "#A13B37")
  readonly property string color11: c("color11", "#A1413E")
  readonly property string color12: c("color12", "#AA7D80")
  readonly property string color13: c("color13", "#AE9BA1")
  readonly property string color14: c("color14", "#E7A87F")
  readonly property string color15: c("color15", "#EBCBB7")

  FileView {
    path: root.file
    watchChanges: true
    printErrors: true
    onFileChanged: reload()
    onLoaded: root.parse(text())
  }
}
