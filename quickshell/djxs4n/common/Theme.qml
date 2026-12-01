/*=========================================
 *              ᯓᡣ𐭩Djxs4n.ᐟ⊹ 
 *            DJXS4N QUICKSHELL
 *          BASE REFERENCIA TEMA
 *    ~/.config/quickshell/djxs4n/theme.qml
 ===========================================*/
pragma Singleton
import Quickshell 
import Quickshell.Io 
import QtQuick

Singleton {
  id: root

  readonly property string fontFamily: "JetBrainsMono Nerd Font"
  readonly property int fontSize: 12
  
  readonly property int barHeight: 34
  readonly property int barMargin: 6
  readonly property int radius: 17
  readonly property int spacing: 10

  readonly property string colorFile: Quickshell.shellPath("djxs4n/common/qml_color.json")

  // paleta base con wallus de refe 
  property color background: "#0D001B"
  property color foreground: "#DCF6FD"
  property color cursor: "#A5B1F3"

  property color color0: "#130220"
  property color color1: "#5251b0" 
  property color color2: "#526dc6" 
  property color color3: "#6d48b0"
  property color color4: "#af48b0"
  property color color5: "#a97fbb"
  property color color6: "#74abba"
  property color color7: "#c5e9f3"
  property color color8: "#8aa3aa"
  property color color9: "#6d6cea"
  property color color10: "#6d8fad"
  property color color11: "#9260e9" 
  property color color12: "#e960eb" 
  property color color13: "#e1a9f9" 
  property color color14: "#9be4f8" 
  property color color15: "#c5e9f3" 

  function alpha(col, a) {
    if (!col || col.r === undefined) return Qt.rgba(0.05, 0.01, 0.12, a)
    return Qt.rgba(col.r, col.g, col.b, a)
  }
  readonly property color island:   alpha(background, 0.88)
  readonly property color popup:    alpha(background, 0.95)
  readonly property color border:   alpha(color5, 0.45)
  readonly property color text:     foreground
  readonly property color muted:    color8
  readonly property color cyan:     color14
  readonly property color orange:   color11
  readonly property color accent:   color13
  readonly property color pill:     color7
  readonly property color pillText: background
  readonly property color pillOff:  alpha(color8, 0.35)

  function parse(txt) {
      let o
      try {
          o = JSON.parse(txt)
      } catch (e) {
          console.warn("theme: JSON invalido, se conserva la paleta anterior")
          return
      }
      if (!o || typeof o !== "object") return

      if (o.background) background = o.background
      if (o.foreground) foreground = o.foreground
      if (o.cursor)     cursor     = o.cursor

      if (o.color0)  color0  = o.color0
      if (o.color1)  color1  = o.color1
      if (o.color2)  color2  = o.color2
      if (o.color3)  color3  = o.color3
      if (o.color4)  color4  = o.color4
      if (o.color5)  color5  = o.color5
      if (o.color6)  color6  = o.color6
      if (o.color7)  color7  = o.color7
      if (o.color8)  color8  = o.color8
      if (o.color9)  color9  = o.color9
      if (o.color10) color10 = o.color10
      if (o.color11) color11 = o.color11
      if (o.color12) color12 = o.color12
      if (o.color13) color13 = o.color13
      if (o.color14) color14 = o.color14
      if (o.color15) color15 = o.color15
  }

  FileView {
      path: root.colorFile
      preload: true
      watchChanges: true
      printErrors: true
      onFileChanged: reload()
      onLoaded: root.parse(text())
  }
}

