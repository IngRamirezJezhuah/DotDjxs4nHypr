/*=========================================
 *              ᯓᡣ𐭩Djxs4n.ᐟ⊹
 *            DJXS4N QUICKSHELL
 *   PANEL DE NOTIFICACIONES (PREVIEW)
 *  ~/.config/quickshell/djxs4n/lockscreen/NotificationsCard.qml
 ===========================================*/

import QtQuick 
import QtQuick.Layouts 
import "../common/"

LockCard {
  id: root
  title: "NOTIFICACIONES - PREVIEW" 
  color: LockTheme.card


  property var items: [
    { app: "Discord", title: "Equipo Dev", body: "Revision de Pr lista en main.", time: "2m" },
    { app: "YouTubeMusic", title: "Reproduciendo", body: "Lista nocturna - en curso", time: "12m" },
    { app: "Sistema", title: "Actualizacion", body: "# paquetes listos para instalar", time: "1h" },
  ]

  ColumnLayout {
    anchors.fill: parent
    spacing: 8

    Repeater {
      model: root.items

      Rectangle {
        required property var modelData
        Layout.fillWidth: true 
        implicitHeight: col.implicitHeight + 16
        radius: 12
        color: LockTheme.soft 
        border.width: 1
        border.color: LockTheme.line 

        ColumnLayout {
          id: col 
          anchors.fill: parent
          anchors.margins: 8
          spacing: 2

          RowLayout {
            Layout.fillWidth: true 
            
            Text {
              text: modelData.app.toUpperCase()
              font.family: Theme.fontFamily 
              font.pixelSize: 10 
              font.bold: true 
              color: LockTheme.accent2 
            }

            Item { Layout.fillWidth: true }

            Text {
              text: modelData.time
              font.family: Theme.fontFamily
              font.pixelSize: 10 
              color: LockTheme.muted 
            }
          }

          Text {
            Layout.fillWidth: true 
            text: modelData.title
            font.pixelSize: 12 
            font.bold: true 
            color: LockTheme.text 
            elide: Text.ElideRight 
          }

          Text {
            Layout.fillWidth: true 
            text: modelData.body 
            font.family: Theme.fontFamily
            font.pixelSize: 11
            color: LockTheme.muted 
            elide: Text.ElideRight 
          }
        }
      }
    }
    Item { Layout.fillHeight: true }
  }
}
