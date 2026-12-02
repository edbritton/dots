import QtQuick
import QtQuick.Controls
import Quickshell
import qs.Commons
import qs.Ui
import "Model.js" as Model

Panel {
  id: root
  moduleName: "ted.window-spacing"
  property var anchorItem: null
  property var hostWidget: null
  readonly property var service: localService
  readonly property color foreground: bar ? bar.foreground : Color.foreground
  readonly property string fontFamily: bar ? bar.fontFamily : Style.font.family
  readonly property real optionWidth: Style.space(68)
  readonly property real optionHeight: Style.space(26)

  Service {
    id: localService
  }

  visible: true
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: ""
    iconComponent: windowIcon
    slotSize: Style.bar.iconSlot
    tooltipText: "Window Spacing"
    onPressed: function(b) { root.toggle() }
  }

  Component {
    id: windowIcon
    Item {
      anchors.fill: parent
      Rectangle {
        anchors.fill: parent
        anchors.margins: Style.space(1)
        radius: root.service ? Style.space(Model.cornerStyles[root.service.cornerIndex].rounding > 0 ? 4 : 1) : Style.space(1)
        color: "transparent"
        border.width: Style.space(2)
        border.color: root.foreground
      }
      Rectangle {
        width: Style.space(14)
        height: Style.space(5)
        anchors.verticalCenter: parent.verticalCenter
        anchors.horizontalCenter: parent.horizontalCenter
        radius: Style.space(1)
        color: root.foreground
      }
    }
  }

  KeyboardPanel {
    id: popup; anchorItem: button; owner: root; bar: root.bar; open: root.opened
    focusTarget: catcher; contentWidth: popup.fittedContentWidth(Style.space(400)); contentHeight: popup.fittedContentHeight(body.implicitHeight)
    PanelKeyCatcher { id: catcher; anchors.fill: parent; onCloseRequested: root.close(); onTabRequested: function(direction) { root.switchPanel(direction) }
      Column { id: body; width: parent.width; spacing: Style.space(9)
        Row { width: parent.width; spacing: Style.space(12)
          Text { text: "◇"; color: root.foreground; font.family: root.fontFamily; font.pixelSize: Style.font.display }
          Column { Text { text: "Window Spacing"; color: root.foreground; font.family: root.fontFamily; font.pixelSize: Style.font.title; font.bold: true }
            Text { text: root.service ? root.service.status : "Window appearance"; color: Qt.darker(root.foreground, 1.4); font.family: root.fontFamily; font.pixelSize: Style.font.caption } }
        }
        PanelSeparator { foreground: root.foreground }
        PanelSectionHeader { text: "CORNER STYLE"; foreground: root.foreground; fontFamily: root.fontFamily }
        Row { width: parent.width; spacing: Style.space(8)
          Text { text: "Style"; width: Style.space(46); verticalAlignment: Text.AlignVCenter; color: Qt.darker(root.foreground, 1.3); font.family: root.fontFamily; font.pixelSize: Style.font.body }
          PanelSlider {
            id: cornerSlider
            width: parent.width - Style.space(46) - Style.space(52) - Style.space(16)
            anchors.verticalCenter: parent.verticalCenter
            bar: root.bar
            value: root.service ? root.service.cornerIndex : 0
            liveValue: root.service ? root.service.cornerIndex : 0
            minimum: 0
            maximum: Model.cornerStyles.length - 1
            step: 1
            integer: true
            tickCount: Model.cornerStyles.length
            onReleased: function(v) { root.service.setCornerStyle(v) }
          }
          Text { width: Style.space(52); horizontalAlignment: Text.AlignRight; verticalAlignment: Text.AlignVCenter; text: root.service ? Model.cornerStyles[root.service.cornerIndex].name : ""; color: root.foreground; font.family: root.fontFamily; font.pixelSize: Style.font.body }
        }
        Text { width: parent.width; text: "Radius 10px on every on position; the power shapes the curve — 2.0 circle · 4.0 squircle · 5.0 macOS continuous corners."; color: Qt.darker(root.foreground, 1.55); font.family: root.fontFamily; font.pixelSize: Style.font.caption; wrapMode: Text.WordWrap }
        PanelSectionHeader { text: "WINDOW PADDING (SCREEN EDGES)"; foreground: root.foreground; fontFamily: root.fontFamily }
        Row { width: parent.width; spacing: Style.space(8)
          Text { text: "Top"; width: Style.space(58); verticalAlignment: Text.AlignVCenter; color: Qt.darker(root.foreground, 1.3); font.family: root.fontFamily; font.pixelSize: Style.font.body }
          PanelSlider {
            width: parent.width - Style.space(58) - Style.space(30) - Style.space(16)
            anchors.verticalCenter: parent.verticalCenter
            bar: root.bar
            value: root.service ? root.service.padTop : 10
            liveValue: root.service ? root.service.padTop : 10
            minimum: Model.padFloor
            maximum: Model.padCeil
            step: Model.gapStep
            integer: true
            tickCount: 9
            onReleased: function(v) { root.service.setPadTop(v) }
          }
          Text { width: Style.space(30); horizontalAlignment: Text.AlignRight; verticalAlignment: Text.AlignVCenter; text: root.service ? root.service.padTop : ""; color: root.foreground; font.family: root.fontFamily; font.pixelSize: Style.font.body }
        }
        Row { width: parent.width; spacing: Style.space(8)
          Text { text: "Right"; width: Style.space(58); verticalAlignment: Text.AlignVCenter; color: Qt.darker(root.foreground, 1.3); font.family: root.fontFamily; font.pixelSize: Style.font.body }
          PanelSlider {
            width: parent.width - Style.space(58) - Style.space(30) - Style.space(16)
            anchors.verticalCenter: parent.verticalCenter
            bar: root.bar
            value: root.service ? root.service.padRight : 10
            liveValue: root.service ? root.service.padRight : 10
            minimum: Model.padFloor
            maximum: Model.padCeil
            step: Model.gapStep
            integer: true
            tickCount: 9
            onReleased: function(v) { root.service.setPadRight(v) }
          }
          Text { width: Style.space(30); horizontalAlignment: Text.AlignRight; verticalAlignment: Text.AlignVCenter; text: root.service ? root.service.padRight : ""; color: root.foreground; font.family: root.fontFamily; font.pixelSize: Style.font.body }
        }
        Row { width: parent.width; spacing: Style.space(8)
          Text { text: "Bottom"; width: Style.space(58); verticalAlignment: Text.AlignVCenter; color: Qt.darker(root.foreground, 1.3); font.family: root.fontFamily; font.pixelSize: Style.font.body }
          PanelSlider {
            width: parent.width - Style.space(58) - Style.space(30) - Style.space(16)
            anchors.verticalCenter: parent.verticalCenter
            bar: root.bar
            value: root.service ? root.service.padBottom : 10
            liveValue: root.service ? root.service.padBottom : 10
            minimum: Model.padFloor
            maximum: Model.padCeil
            step: Model.gapStep
            integer: true
            tickCount: 9
            onReleased: function(v) { root.service.setPadBottom(v) }
          }
          Text { width: Style.space(30); horizontalAlignment: Text.AlignRight; verticalAlignment: Text.AlignVCenter; text: root.service ? root.service.padBottom : ""; color: root.foreground; font.family: root.fontFamily; font.pixelSize: Style.font.body }
        }
        Row { width: parent.width; spacing: Style.space(8)
          Text { text: "Left"; width: Style.space(58); verticalAlignment: Text.AlignVCenter; color: Qt.darker(root.foreground, 1.3); font.family: root.fontFamily; font.pixelSize: Style.font.body }
          PanelSlider {
            width: parent.width - Style.space(58) - Style.space(30) - Style.space(16)
            anchors.verticalCenter: parent.verticalCenter
            bar: root.bar
            value: root.service ? root.service.padLeft : 10
            liveValue: root.service ? root.service.padLeft : 10
            minimum: Model.padFloor
            maximum: Model.padCeil
            step: Model.gapStep
            integer: true
            tickCount: 9
            onReleased: function(v) { root.service.setPadLeft(v) }
          }
          Text { width: Style.space(30); horizontalAlignment: Text.AlignRight; verticalAlignment: Text.AlignVCenter; text: root.service ? root.service.padLeft : ""; color: root.foreground; font.family: root.fontFamily; font.pixelSize: Style.font.body }
        }
        PanelSectionHeader { text: "GAPS BETWEEN WINDOWS"; foreground: root.foreground; fontFamily: root.fontFamily }
        Row { width: parent.width; spacing: Style.space(8)
          Text { text: "Gaps"; width: Style.space(58); verticalAlignment: Text.AlignVCenter; color: Qt.darker(root.foreground, 1.3); font.family: root.fontFamily; font.pixelSize: Style.font.body }
          PanelSlider {
            width: parent.width - Style.space(58) - Style.space(30) - Style.space(16)
            anchors.verticalCenter: parent.verticalCenter
            bar: root.bar
            value: root.service ? root.service.gapsIn : 5
            liveValue: root.service ? root.service.gapsIn : 5
            minimum: 0
            maximum: Model.maxGap
            step: Model.gapStep
            integer: true
            tickCount: 9
            onReleased: function(v) { root.service.setGapsIn(v) }
          }
          Text { width: Style.space(30); horizontalAlignment: Text.AlignRight; verticalAlignment: Text.AlignVCenter; text: root.service ? root.service.gapsIn : ""; color: root.foreground; font.family: root.fontFamily; font.pixelSize: Style.font.body }
        }
        PanelSeparator { foreground: root.foreground }
        Item { width: parent.width; height: Style.space(22)
          Text {
            text: "INTERNAL FULLSCREEN APPS"
            anchors.left: parent.left
            anchors.right: internalMasterSwitch.left
            anchors.rightMargin: Style.space(8)
            anchors.verticalCenter: parent.verticalCenter
            elide: Text.ElideRight
            color: Qt.darker(root.foreground, 1.4)
            font.family: root.fontFamily
            font.pixelSize: Style.font.caption
            font.bold: true
            verticalAlignment: Text.AlignVCenter
          }
          ToggleSwitch {
            id: internalMasterSwitch
            anchors.right: parent.right
            anchors.rightMargin: Style.space(14)
            anchors.verticalCenter: parent.verticalCenter
            checked: root.service ? root.service.internalFsEnabled : true
            foreground: root.foreground
            onToggled: if (root.service) root.service.setInternalFsEnabled(!root.service.internalFsEnabled)
          }
        }
        Text { width: parent.width; text: "When these apps request fullscreen, Hyprland keeps it internal — the window fills instead of the whole screen (e.g. YouTube)."; color: Qt.darker(root.foreground, 1.55); font.family: root.fontFamily; font.pixelSize: Style.font.caption; wrapMode: Text.WordWrap }
        Row { width: parent.width; spacing: Style.space(8)
          TextField {
            id: internalFsInput
            width: parent.width - Style.space(58) - Style.space(30) - Style.space(12)
            anchors.verticalCenter: parent.verticalCenter
            foreground: root.foreground
            enabled: root.service ? root.service.internalFsEnabled : false
            placeholderText: "class regex (RE2)"
            onAccepted: { if (root.service) root.service.addInternalApp(text); text = "" }
          }
          Text { width: Style.space(58); horizontalAlignment: Text.AlignLeft; verticalAlignment: Text.AlignVCenter; text: "Class"; color: Qt.darker(root.foreground, 1.3); font.family: root.fontFamily; font.pixelSize: Style.font.body }
          PanelActionButton {
            width: Style.space(30)
            anchors.verticalCenter: parent.verticalCenter
            iconText: "+"
            foreground: root.foreground
            tooltipText: "Add class"
            focusable: true
            enabled: root.service ? root.service.internalFsEnabled : false
            onClicked: { if (root.service) root.service.addInternalApp(internalFsInput.text); internalFsInput.text = "" }
          }
        }
        Column { width: parent.width; spacing: Style.space(4)
          Repeater {
            model: root.service ? root.service.internalFsApps : []
            delegate: Row {
              required property string modelData
              width: parent.width
              spacing: Style.space(8)
              Text {
                width: parent.width - Style.space(30) - Style.space(12)
                elide: Text.ElideRight
                verticalAlignment: Text.AlignVCenter
                text: modelData
                color: Qt.darker(root.foreground, 1.2)
                font.family: root.fontFamily
                font.pixelSize: Style.font.body
              }
              PanelActionButton {
                width: Style.space(30)
                anchors.verticalCenter: parent.verticalCenter
                iconText: "×"
                foreground: root.foreground
                hoverColor: root.bar ? root.bar.urgent : root.foreground
                tooltipText: "Remove class"
                onClicked: if (root.service) root.service.removeInternalApp(modelData)
              }
            }
          }
          Text {
            width: parent.width
            visible: root.service && root.service.internalFsApps.length === 0
            text: "No apps yet — add one above."
            color: Qt.darker(root.foreground, 1.55)
            font.family: root.fontFamily
            font.pixelSize: Style.font.caption
            wrapMode: Text.WordWrap
          }
        }
        Text { width: parent.width; text: "Changes apply instantly and survive reboot."; color: Qt.darker(root.foreground, 1.55); font.family: root.fontFamily; font.pixelSize: Style.font.caption; wrapMode: Text.WordWrap }
      }
    }
  }
}