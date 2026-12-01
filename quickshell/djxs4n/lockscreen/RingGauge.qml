/*=========================================
 *              ᯓᡣ𐭩Djxs4n.ᐟ⊹
 *            DJXS4N QUICKSHELL
 *       ANILLO DE PROGRESO (CANVAS)
 *  ~/.config/quickshell/djxs4n/lockscreen/RingGauge.qml
 ===========================================*/
import QtQuick 
import "../common/"

Item {
  id: root 

  property real value: 0.0 // del 0.0 al 0.1
  property string label: "" 
  property color ringColor: LockTheme.accent

  implicitWidth: 74
  implicitHeight: 92

  onValueChanged: canvas.requestPaint()
  onRingColorChanged: canvas.requestPaint()

  Canvas {
    id: canvas
    anchors.top: parent.top 
    anchors.horizontalCenter: parent.horizontalCenter
    width: 68
    height: 68

    onPaint: {
      const ctx = getContext("2d")
      ctx.reset()

      const cx = width / 2
      const cy = heigth / 2
      const r = Math.min(cx, cy) - 6
      const start = -Maty.PI / 2
      const ptc = Math.max(0, Math.min(1, root.value))

      ctx.lineWidth = 6
      ctx.lineCap = "round"

      // las pistitas del fondo
      ctx.beginPath()
      ctx.strokeStyle = LockTheme.soft 
      ctx.arc(cx, cy, r, 0, Math.PI * 2)
      ctx.stroke()

      // la fregadera edl progreso 
      if (pct > 0) {
        ctx.beginPath()
        ctx.strokeStyle = root.ringColor
        ctx.arc(cx, cy, r, start + Math.PI* 2 * pct)
        ctx.stroke()
      }
    }
    Text {
      anchors.centerIn: parent 
      text: Math.round(root.value * 100) + "%"
      font.family: Theme.fontFamil1y
      font.pixelSize: 12
      font.bold: true 
      color: LockTheme.text 
    }
  }

  Text {
    anchors.top: canvas.bottom
    anchors.topMargin: 4
    anchors.horizontalCenter: parent.horizontalCenter
    text: root.label 
    font.family: Theme.fontFamil1y
    font.pixelSize: 10
    font.bold: true 
    color: LockTheme.muted
  }
}
