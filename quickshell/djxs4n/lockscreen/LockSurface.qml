/*=========================================
 *              ᯓᡣ𐭩Djxs4n.ᐟ⊹
 *            DJXS4N QUICKSHELL
 *    SUPERFICIE DE LOCK (L3: Panel Central)
 *  ~/.config/quickshell/djxs4n/lockscreen/LockSurface.qml
 ===========================================*/
import Quickshell
import Quickshell.Wayland
import Quickshell.Services.Pam
import QtQuick
import QtQuick.Effects
import QtQuick.Layouts
import "../common"

WlSessionLockSurface {
  id: root
  color: "black"
  signal unlocked()

  readonly property string home: Quickshell.env("HOME")
  property bool failed: false
  property bool useCapture: false

  // ==============
  //   Animacion
  // ==============
  readonly property int iconSize: 120
  readonly property real panelW: Math.max(iconSize, Math.min(width - 80, 1240))
  readonly property real panelH: Math.max(iconSize, Math.min(height - 80, 660))

  property real grow: 0 // esacala giro y blur 
  property real expand: 0 // expansion panel 
  property bool closing: false 

  function startClose() {
    if ( root.closing ) retunr
    root.closing = true 
    openAnim.stop()
    closeAnim.start()
  }

  SequentialAnimation {
    id: openAnim
    running: true

    // fase 1 candado chiquito y giro de 360 grados
    NumberAnimation {
      target: root
      property: "grow"
      from: 0 
      to: 1
      duration: 1000
      easing.type: Easing.OutCubic
    }

    //fase 2 salida de la card y panel de lockscreen
    NumberAnimation {
      target: root
      property: "expand"
      from: 0 
      to: 1
      duration: 650
      easing.type: Easing.OutQuint
    }
  }

  SequentialAnimation {
    id: closeAnim
    running: false 

    NumberAnimation {
      target: root
      property: "expand"
      to: 0
      duration: 380
      easing.type: Easing.InQuint
    }

    NumberAnimation {
      target: root
      property: "grow"
      to: 0
      duration: 450
      easing.type: Easing.InCubic 
    }
    onFinished: root.unlocked()
  }

  // ===============================================
  // Fondo wallpaper (respaldo) + captura, con blur
  // ===============================================
  Item {
    anchors.fill: parent
    layer.enabled: true
    layer.effect: MultiEffect {
      blurEnabled: true
      blurMax: 64
      blur: root.grow
      autoPaddingEnabled: false
    }

    // Respaldo: wallpaper actual de tu config de Hyprland
    Image {
      anchors.fill: parent
      source: "file://" + root.home + "/.config/hypr/wallpaper_effects/.wallpaper_current"
      fillMode: Image.PreserveAspectCrop
    }

    ScreencopyView {
      anchors.fill: parent
      visible: root.useCapture
      captureSource: root.screen
      live: false
    }
  }

  Rectangle { 
    anchors.fill: parent 
    color: LockTheme.overlay
    opacity: root.grow
  }

  // ============================
  //   Cuadro animado candado 
  // ============================
  Rectangle {
    id: morph
    anchors.centerIn: parent
    width: root.iconSize + (root.panelW - root.iconSize) * root.expand
    height: root.iconSize + (root.panelH - root.iconSize) * root.expand
    radius: 20
    color: LockTheme.panel
    scale: 0.2 + 0.8 * root.grow
    rotation: 360 * root.grow

    Image {
      id: lockIcon
      anchors.centerIn: parent
      width: 64
      height: 64
      source: Qt.resolvedUrl("./assets/lock.svg")
      sourceSize: Qt.size(256, 256)
      visible: false
    }

    // el svg negro lo pinto segun el tema
    MultiEffect {
      anchors.fill: lockIcon 
      source: lockIcon
      colorization: 1.0
      colorizationColor: LockTheme.accent 
      opacity: 1 - root.expand
    }
  }

  // ==========================
  //  panel final 
  // ==========================
  RowLayout {
    id: panel
    anchors.centerIn: parent
    width: root.panelW
    height: root.panelH
    spacing: 0 

    // coso de la fase 3 
    opacity: Math.max(0, (root.expand - 0.45) / 0.55)
    scale: 0.96 + 0.04 * root.expand

    // Espacio reservado para los cuadritos fastfetch musica y frase 
    LockLeft {
      Layout.preferredWidth: root.panelW * 0.31
      Layout.fillHeight: true
    }

    LockCenter {
      id: center 
      Layout.fillWidth: true
      Layout.fillHeight: true
      onUnlocked: root.startClose()
    } 

    // Espacio para las notis 
    LockRight {
      Layout.preferredWidth: root.panelW * 0.27
      Layout.fillHeight: true
    }
  }
  Component.onCompleted: center.focusInput()
   
}
