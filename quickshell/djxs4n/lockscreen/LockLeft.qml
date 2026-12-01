/*=========================================
 *              ᯓᡣ𐭩Djxs4n.ᐟ⊹
 *            DJXS4N QUICKSHELL
 *      COLUMNA IZQUIERDA DEL LOCK
 *  ~/.config/quickshell/djxs4n/lockscreen/LockLeft.qml
 ===========================================*/

 import QtQuick 
 import QtQuick.Layouts

 Item {
   id: root

   ColumnLayout {
     anchors.fill: parent
     spacing: 10

     WeatherCard {
       Layout.fillWidth: true
       Layout.fillHeight: true 
     }

     FastfetchCard {
       Layout.fillWidth: true
       Layout.fillHeight: true 
     }

     MusicCard {
       Layout.fillWidth: true 
       Layout.fillHeight: true
     }

     /*PhraseCard {
       Layout.fillWidth: true
       Layout.fillHeight: true 
     }*/ 
   }
 }
