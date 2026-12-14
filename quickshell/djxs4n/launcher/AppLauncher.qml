/*=========================================
 *              ᯓᡣ𐭩Djxs4n.ᐟ⊹
 *            DJXS4N QUICKSHELL
 *       VENTANA DE APP LAUNCHER (ROFI)
 *  ~/.config/quickshell/djxs4n/launcher/AppLauncher.qml
 ===========================================*/
import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import "../common"

PanelWindow {
  id: root

  visible: AppLauncherState.launcherVisible
  color: "transparent"

  anchors  {
    top: true
    bottom: true
    left: true
    right: true
  }

  WlrLayershell.layer: WlrLayer.Overlay
  WlrLayershell.keyboardFocus: AppLauncherState.launcherVisible
    ? WlrKeyboardFocus.Exclusive
    : WlrKeyboardFocus.None
    exclusionMode: ExclusionMode.Ignore

    IpcHandler {
      target: "launcher"
      function toggle(): void {AppLauncherState.toggle() }
      function show(): void { AppLauncherState.show() }
      function hide(): void { AppLauncherState.hide() }
    }

    // ===========================================================
    //la cosa de fodno y el cierre al usar esc o clikear afuerita 
    //============================================================
    Item {
      anchors.fill: parent 
      focus: AppLauncherState.launcherVisible
      Keys.onEscapePressed: AppLauncherState.hide()

    Rectangle {
      anchors.fill: parent
      color: Qt.rgba(0.04, 0.03, 0.06, 0.45 )

      MouseArea {
        anchors.fill: parent 
        onClicked: AppLauncherState.hide()
      }
    }

    // ===================
    //Tarjeta de las apps 
    //====================
    
    Rectangle {
      id: card
      anchors.centerIn: parent 
      width: Math.min(parent.width - 80, 720)
      height: Math.min(parent.height - 80, 520)
      radius: 16
      color: Theme.popup
      border.width: 1
      border.color: Theme.border 

      // ============================
      // coso pa los click internos 
      // ============================
      
      MouseArea {
        anchors.fill: parent 
      }

      ColumnLayout {
        anchors.fill: parent
        anchors.margins: 18
        spacing: 12

        // =========================
        // coso barrita de busqueda 
        // =========================

        Rectangle{
          Layout.fillWidth: true 
          Layout.preferredHeight: 42
          radius: 10
          color: Theme.island
          border.width: 1
          border.color: Theme.border

          RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 12
            anchors.rightMargin: 12
            spacing:  10

            Glyph {
              text: "󰍉"
              color: Theme.color14 
            }

            TextInput {
              id: searchInput
              Layout.fillWidth: true 
              color: Theme.text
              font.family: Theme.fontFamily 
              font.pixelSize: Theme.fontSize
              clip: true 
              text: AppLauncherState.searchQuery
              onTextChanged: AppLauncherState.searchQuery = text

              Connections {
                target: AppLauncherState
                function onLauncherVisibleChanged() {
                  if (AppLauncherState.launcherVisible) {
                    searchInput.forceActiveFocus()
                  }
                }
              }

              Label {
                anchors.fill: parent 
                text: "Buscar aplicacion..."
                color: Theme.muted 
                font.bold: false 
                visible: searchInput.text.length === 0
              }
            }
          }
        }

        // ======================================
        // Selector de pestañitas independientes  
        // ======================================

        RowLayout{
          Layout.fillWidth: true
          spacing: 8

          Repeater {
            model: [
              { label: "Todas" , icon: "󰃇" },
              { label: "Carpetas" , icon: "󰉋" },
              { label: "Comandos" , icon: "󰆍" },
              { label: "Segundo plano" , icon: "󱂬" }
            ]

            Rectangle {
              required property var modelData 
              required property int index 
              readonly property bool active: AppLauncherState.activeTab === index 

              Layout.fillWidth: true 
              Layout.preferredHeight: 32
              radius: 8
              color: active ? Theme.pill : Theme.island 
              border.width: 1 
              border.color: active ? Theme.accent: Theme.border 

              Row {
                anchors.centerIn: parent 
                spacing: 6 

                Glyph {
                  text: modelData.icon 
                  color: active ? Theme.pillText : Theme.muted 
                }
                Label {
                  text: modelData.label 
                  color: active ? Theme.pillText : Theme.text
                  font.pixelSize: 11 
                }
              }

              MouseArea {
                anchors.fill: parent 
                cursorShape: Qt.PointingHandCursor 
                onClicked: AppLauncherState.activeTab = index
              }
            }
          }
        }

        // ======================
        // Area de aplicaciones 
        // ======================
        Rectangle {
          Layout.fillWidth: true
          Layout.fillHeight: true 
          radius: 12
          clip: true 
          color: Theme.background
          border.width: 1 
          border.color: Theme.border

          Image {
            id: bgWallpaper
            property int wallVersion: 0

            anchors.fill: parent
            cache: false
            source: "file://" + Quickshell.env("HOME") +"/.config/hypr/wallpaper_effects/.wallpaper_current?v=" + wallVersion
            fillMode: Image.PreserveAspectCrop
            asynchronous: true 
            opacity: 0.42

            Connections {
              target: AppLauncherState
              function onLauncherVisibleChanged() {
                if ( AppLauncherState.launcherVisible) bgWallpaper.wallVersion++
              }
            }

            Connections {
              target: Theme
              function onBackgroundChanged() { bgWallpaper.wallVersion++ }
            }
          }

          AppsTab {
            anchors.fill: parent
            visible: AppLauncherState.activeTab === 0
          }

          FilesTab {
            anchors.fill: parent
            visible: AppLauncherState.activeTab === 1 
          }

          Label {
            anchors.centerIn: parent
            visible: AppLauncherState.activeTab > 1 
            text: "Vista pestaña " + (AppLauncherState.activeTab +1 )
            + (AppLauncherState.searchQuery ? " - filtro: " + AppLauncherState.searchQuery : "")
            color: Theme.muted
          }
        }
      }
    }
  }
}
