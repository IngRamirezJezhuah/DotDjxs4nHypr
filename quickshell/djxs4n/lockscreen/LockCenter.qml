/*=========================================
 *              ᯓᡣ𐭩Djxs4n.ᐟ⊹
 *            DJXS4N QUICKSHELL
 *      CONTENIDO CENTRAL DEL LOCK
 *  ~/.config/quickshell/djxs4n/lockscreen/LockCenter.qml
 ===========================================*/
 import Quickshell 
 import Quickshell.Services.Pam 
 import QtQuick 
 import QtQuick.Effects
 import QtQuick.Layouts
 import "../common"

 Item {
   id: root
   signal unlocked()

   readonly property string home: Quickshell.env("HOME")
   property bool failed: false 

   function focusInput() {
     input.forceActiveFocus()
   }

   function submit() {
     if (pam.active) return
     root.failed = false
     pam.start()
   }

   ColumnLayout {
     anchors.centerIn: parent
     width: Math.min(parent.width - 40, 430)
     spacing: 10

     Text {
       Layout.alignment: Qt.AlignHCenter
       text: Qt.formatDateTime(clk.date, "HH:mm")
       font.family: Theme.fontFamily
       font.pixelSize: 92
       font.bold: true
       color: LockTheme.clock 
     }

     Text {
       Layout.alignment: Qt.AlignHCenter
       text: clk.date.toLocaleDateString(Qt.locale("es_MX"), "dddd, d 'de' MMMM")
       font.family: Theme.fontFamily
       font.pixelSize: 22
       font.bold: true
       color: LockTheme.accent2 
     }

     Item { Layout.preferredHeight: 20 }

     // Avatar Circular
     Item {
      Layout.alignment: Qt.AlignHCenter
      Layout.preferredWidth: 150
      Layout.preferredHeight: 150

      Image {
        id: avatar
        anchors.fill: parent
        source: "file://" + root.home + "/.face"
        sourceSize: Qt.size(300, 300)
        fillMode: Image.PreserveAspectCrop
        visible: false
        layer.enabled: true
      }

      Rectangle {
        id: avatarMask
        anchors.fill: parent
        radius: width / 2
        visible: false
        layer.enabled: true
      }

      MultiEffect {
        anchors.fill: parent
        source: avatar
        maskEnabled: true
        maskSource: avatarMask
      }

      Rectangle {
        anchors.fill: parent
        radius: width / 2
        color: "transparent"
        border.width: 4
        border.color: LockTheme.accent
      }
    }

    Item { Layout.preferredHeight: 16 }

    // Campo de contraseña con candado y flecha
    Rectangle {
      Layout.alignment: Qt.AlignHCenter
      Layout.preferredWidth: 320
      Layout.preferredHeight: 50
      radius: 25
      color: LockTheme.card
      border.width: 2
      border.color: root.failed ? LockTheme.danger : LockTheme.muted

      Glyph {
        id: lockGlyph
        anchors.left: parent.left
        anchors.leftMargin: 18
        anchors.verticalCenter: parent.verticalCenter
        text: "\uf023"
        color: LockTheme.text
      }

      TextInput {
        id: input
        anchors.left: lockGlyph.right
        anchors.right: arrow.left
        anchors.leftMargin: 10
        anchors.rightMargin: 8
        anchors.verticalCenter: parent.verticalCenter
        echoMode: TextInput.Password
        passwordCharacter: "\ueb6f"
        font.family: Theme.fontFamily
        font.pixelSize: 15
        color: LockTheme.text
        enabled: !pam.active
        focus: true
        onAccepted: root.submit()

        Text {
          visible: input.text.length === 0
          text: root.failed ? "contraseña incorrecta" : "contraseña"
          color: root.failed ? LockTheme.danger : LockTheme.muted
          font.family: Theme.fontFamily
          font.pixelSize: 15
          font.italic: true
        }
      }

      Rectangle {
        id: arrow
        anchors.right: parent.right
        anchors.rightMargin: 6
        anchors.verticalCenter: parent.verticalCenter
        width: 32
        height: 32
        radius: 8
        color: LockTheme.accent

        Glyph {
          anchors.centerIn: parent
          text: "\uf061"
          color: LockTheme.panel
        }

        MouseArea {
          anchors.fill: parent
          cursorShape: Qt.PointingHandCursor
          onClicked: root.submit()
        }
      }

    }
  }

  SystemClock {
    id: clk
    precision: SystemClock.Minutes
  }

  PamContext {
    id: pam
    config: "hyprlock"
    onPamMessage: { if (responseRequired) respond(input.text) }
    onCompleted: result => {
      if (result === PamResult.Success) {
        root.unlocked()
      } else {
        input.text = ""
        root.failed = true
        input.forceActiveFocus()
      }
    }
   }
 }
