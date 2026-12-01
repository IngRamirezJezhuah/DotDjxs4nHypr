/*=========================================
 *              ᯓᡣ𐭩Djxs4n.ᐟ⊹
 *            DJXS4N QUICKSHELL
 *      TARJETA DE ANILLOS (PREVIEW)
 *  ~/.config/quickshell/djxs4n/lockscreen/RingsCard.qml
 ==========================================*/ 

import QtQuick 
import QtQuick.Layouts

LockCard {
  id: root

  title: "RECURSOS - PREVIEW"
  implicitHeight: 146

  RowLayout {
    anchors.fill: parent
    spacing: 8

    RingGauge {
      Layout.fillWidth: true 
      Layout.alignment: Qt.AlignCenter 
      value: 0.28
      label: "CPU" 
      ringColor: LockTheme.accent
    }

    RingGauge {
      Layout.fillWidth: true 
      Layout.alignment: Qt.AlignCenter
      value: 0.44
      label: "RAM"
      ringColor: LockTheme.accent2 
    }

    RingGauge {
      Layout.fillWidth: true 
      Layout.alignment: Qt.AlignCenter
      value: 0.61
      label: "DISCO"
      ringColor: LockTheme.clock 
    }
  }
}
