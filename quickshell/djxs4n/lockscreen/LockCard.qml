/*=========================================
 *              ᯓᡣ𐭩Djxs4n.ᐟ⊹
 *            DJXS4N QUICKSHELL
 *         MARCO COMUN DE TARJETA
 *  ~/.config/quickshell/djxs4n/lockscreen/LockCard.qml
 ===========================================*/

 import QtQuick 
 import "../common/"

 Rectangle {
   id: root
   property string title: ""
   default property alias content: body.data 
   
   radius: 18
   color: LockTheme.surface 
   border.width: 1
   border.color: LockTheme.line

   Text {
     id: titleText
     anchors.top: parent.top
     anchors.left: parent.left
     anchors.margins: 14
     text: root.title
     font.family: Theme.fontFamily
     font.bold: true
     color: LockTheme.accent2
   }

   Item {
     id: body
     anchors.top: titleText.bottom
     anchors.left: parent.left
     anchors.right: parent.right
     anchors.bottom: parent.bottom 
     anchors.margins: 14
     anchors.topMargin: 6
   }
 }
