/*=========================================
 *              ᯓᡣ𐭩Djxs4n.ᐟ⊹
 *            DJXS4N QUICKSHELL
 *         TARJETA MUSICA MPRIS
 *  ~/.config/quickshell/djxs4n/lockscreen/MusicCard.qml
 ===========================================*/
import QtQuick
import QtQuick.Layouts
import Quickshell 
import Quickshell.Services.Mpris 
import "../common/"

LockCard {
  id: root
  title: "MÚSICA"
  color: LockTheme.card

  property var player: null
  readonly property string fallbackCover:
    "file://" + Quickshell.env("HOME") + "/Imágenes/music-cover.png"

  function pick() {
    const all = Mpris.players.values
    return all.find(p => p.isPlaying) || all.find(p => p.trackTitle) || all[0] || null
  }

  Component.onCompleted: root.player = root.pick()

  Timer {
    interval: 1200
    running: true
    repeat: true
    onTriggered: root.player = root.pick()
  }

  RowLayout {
    anchors.fill: parent
    spacing: 10

    Image {
      Layout.preferredWidth: 56
      Layout.preferredHeight: 56
      fillMode: Image.PreserveAspectCrop
      source: root.player && root.player.trackArtUrl
        ? root.player.trackArtUrl
        : root.fallbackCover
    }

    ColumnLayout {
      Layout.fillWidth: true
      spacing: 2

      Text {
        Layout.fillWidth: true
        text: root.player
          ? (root.player.trackTitle || root.player.identity || "—")
          : "Sin reproducción"
        font.family: Theme.fontFamily
        font.pixelSize: 12
        font.bold: true
        color: LockTheme.text
        elide: Text.ElideRight
      }

      Text {
        Layout.fillWidth: true
        text: root.player ? (root.player.trackArtist || "") : ""
        font.family: Theme.fontFamily
        font.pixelSize: 10
        color: LockTheme.muted
        elide: Text.ElideRight
      }

      Row {
        spacing: 12

        Glyph {
          text: "\uf048"
          color: LockTheme.accent
          MouseArea {
            anchors.fill: parent
            cursorShape: Qt.PointingHandCursor
            onClicked: if (root.player && root.player.canControl) root.player.previous()
          }
        }

        Glyph {
          text: root.player && root.player.isPlaying ? "\uf04c" : "\uf04b"
          color: LockTheme.accent
          MouseArea {
            anchors.fill: parent
            cursorShape: Qt.PointingHandCursor
            onClicked: if (root.player && root.player.canControl) root.player.togglePlaying()
          }
        }

        Glyph {
          text: "\uf04e"
          color: LockTheme.accent
          MouseArea {
            anchors.fill: parent
            cursorShape: Qt.PointingHandCursor
            onClicked: if (root.player && root.player.canControl) root.player.next()
          }
        }
      }
    }
  }
}
