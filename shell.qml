import Quickshell
import QtQuick
import QtQuick.Layouts
import Quickshell.Services.UPower

import "./services/" as Services

ShellRoot {
    Variants {
        model: Quickshell.screens;
        delegate: PanelWindow {
            required property var modelData
            screen: modelData

            anchors {
                top: true
                left: false
                right: false
            }

            color: '#1a1b26'
            implicitHeight: 30
            implicitWidth: 900

            RowLayout {
                anchors.centerIn: parent
                spacing: 8

                Text {
                    text: Services.Time.simpleTime
                    color: "#ffffff"
                }
            }

        }
    }

}