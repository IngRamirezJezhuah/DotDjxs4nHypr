/*=========================================
 *              ᯓᡣ𐭩Djxs4n.ᐟ⊹
 *            DJXS4N QUICKSHELL
 *      COLUMNA DERECHA DEL LOCK
 *  ~/.config/quickshell/djxs4n/lockscreen/LockRight.qml
 ===========================================*/
import QtQuick
import QtQuick.Layouts

Item {
  id: root

  ColumnLayout {
    anchors.fill: parent 
    anchors.margins: 14
    spacing: 10

    CarruselCard {
      Layout.fillWidth: true
    }

    NotificationsCard {
      Layout.fillWidth: true 
      Layout.fillHeight: true
    }
  }
}
