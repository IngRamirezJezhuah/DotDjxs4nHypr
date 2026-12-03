/*=========================================
 *              ᯓᡣ𐭩Djxs4n.ᐟ⊹
 *            DJXS4N QUICKSHELL
 *         TARJETA CLIMA (PREVIEW)
 *  ~/.config/quickshell/djxs4n/lockscreen/WeatherCard.qml
 ===========================================*/
 import QtQuick 
 import QtQuick.Layouts 
 import "../common/"

LockCard {
  id: root
  title: "CLIMA · PREVIEW"
  //color: LockTheme.card

  property string city: "Zorin City"
  property string temp: "24°"
  property string condition: "Parcialmente nublado"
  property string range: "18° / 27°"

  ColumnLayout {
    anchors.fill: parent
    spacing: 2

    RowLayout {
      Layout.fillWidth: true
      spacing: 8

      Text {
        text: root.temp
        font.family: Theme.fontFamily
        font.pixelSize: 34
        font.bold: true
        color: LockTheme.text
      }

      ColumnLayout {
        Layout.fillWidth: true
        spacing: 0

        Text {
          Layout.fillWidth: true
          text: root.city
          font.family: Theme.fontFamily
          font.pixelSize: 13
          font.bold: true
          color: LockTheme.text
          elide: Text.ElideRight
        }

        Text {
          Layout.fillWidth: true
          text: root.condition
          font.family: Theme.fontFamily
          font.pixelSize: 11
          color: LockTheme.muted
          wrapMode: Text.Wrap
        }
      }
    }

    Text {
      Layout.topMargin: 4
      text: root.range
      font.family: Theme.fontFamily
      font.pixelSize: 11
      color: LockTheme.accent2
    }
  }
}
