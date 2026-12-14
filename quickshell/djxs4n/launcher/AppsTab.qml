/*=========================================
 *              ᯓᡣ𐭩Djxs4n.ᐟ⊹
 *            DJXS4N QUICKSHELL
 *      PESTAÑA TODAS (GRID ESTILO GNOME)
 *  ~/.config/quickshell/djxs4n/launcher/AppsTab.qml
 ===========================================*/

import Quickshell 
import QtQuick 
import QtQuick.Layouts 
import "../common/"

Item {
  id: root

  readonly property int columns: Math.max(2, Math.floor(width / 155))

  GridView {
    id: grid 
    anchors.fill: parent
    anchors.margins: 10
    clip: true 
    boundsBehavior: Flickable.StopAtBounds 

    cellWidth: Math.floor(width / root.columns)
    cellHeight: 112
    model: AppLauncherState.filteredApps 
    currentIndex: AppLauncherState.selectedIndex

    delegate: Item {
      id: cell 
      required property var modelData 
      required property int index 

      readonly property bool selected: AppLauncherState.selectedIndex === index 
      readonly property bool hovered: cellMouse.containsMouse

      width: grid.cellWidth
      height: grid.cellHeight

      Rectangle {
        anchors.fill: parent 
        anchors.margins: 5
        radius: 12 
        color: selected 
          ? Theme.pill 
          : (hovered ? Theme.alpha(Theme.island, 0.95) : Theme.alpha(Theme.background, 0.72))
        border.width: 1
        border.color: selected ? Theme.accent : Theme.alpha(Theme.border, hovered ? 0.9 : 0.45)

        Behavior on color { ColorAnimation { duration: 110} }

        ColumnLayout {
          anchors.fill: parent 
          anchors.margins: 10 
          spacing: 8 

          Item {
            Layout.alignment: Qt.AlignHCenter 
            Layout.preferredWidth: 44
            Layout.preferredHeight: 44

            Image {
              id: appIcon

              anchors.fill: parent
              source: modelData.icon ? Quickshell.iconPath(modelData.icon, true) : ""
              sourceSize: Qt.size(44, 44)
              fillMode: Image.PreserveAspectFit 
              smooth: true 
              asynchronous: true
              visible: status === Image.Ready 
            }

            Glyph {
              anchors.centerIn: parent 
              text: "󰣆"
              font.pixelSize: 28
              color: selected ? Theme.pillText : Theme.muted 
              visible: appIcon.status !== Image.Ready 
            }
          }

          Label {
            Layout.fillWidth: true
            text: modelData.name || ""
            color: selected ? Theme.pillText : Theme.text
            font.pixelSize: 11
            font.bold: selected 
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignTop 
            elide: Text.ElideRight 
            maximumLineCount: 2
            wrapMode: Text.WordWrap
          }
        }

        MouseArea {
          id: cellMouse 
          anchors.fill: parent 
          hoverEnabled: true
          cursorShape: Qt.PointingHandCursor
          onEntered: AppLauncherState.selectedIndex = index
          onClicked: AppLauncherState.launchApp(modelData)
        }
      }
    }
  }

  Label {
    anchors.centerIn: parent
    visible: grid.count === 0
    text: AppLauncherState.searchQuery 
      ? "Sin aplicaiones para \" " + AppLauncherState.searchQuery + "\" "
      : "No se encontraron aplicaciones"
    color: Theme.muted
  }
}
