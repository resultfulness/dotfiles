pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland
import Quickshell.Widgets

import qs.services
import qs.style

WrapperMouseArea {
    onWheel: e => {
        const mod = e.angleDelta.y < 0 ? "+" : "-";
        Hyprland.dispatch(`hl.dsp.focus({ workspace = "e${mod}1" })`);
    }

    RowLayout {
        spacing: 4

        Repeater {
            model: Niri.workspaces

            WrapperMouseArea {
                id: box

                required property int index
                required property var modelData
                readonly property var workspace: modelData

                onPressed: Niri.goto_workspace(workspace.id)
                cursorShape: Qt.PointingHandCursor

                Behavior on Layout.preferredWidth {
                    NumberAnimation {
                        duration: 200
                        easing.type: Easing.OutExpo
                    }
                }

                readonly property int labelSpacing: 8
                readonly property int labelMargin: 8
                readonly property int unfocusedWidth: workspace_id.width + labelMargin * 2
                readonly property int focusedWidth: workspace_id.width + workspace_label.width + labelSpacing + labelMargin * 2

                Layout.preferredWidth: workspace.is_focused ? focusedWidth : unfocusedWidth

                ClippingWrapperRectangle {
                    color: box.workspace.is_focused ? Colors.primary : Colors.surface
                    margin: 2
                    radius: 4
                    leftMargin: box.labelMargin
                    rightMargin: box.labelMargin

                    RowLayout {
                        spacing: box.labelSpacing

                        StyledText {
                            id: workspace_id
                            text: box.workspace.id
                            color: box.workspace.is_focused ? Colors.surface : Colors.foreground
                            font.weight: box.workspace.is_focused ? 600 : 400
                        }
                        StyledText {
                            id: workspace_label
                            text: box.workspace.name
                            color: box.workspace.is_focused ? Colors.surface : Colors.foreground
                            font.weight: box.workspace.is_focused ? 600 : 400
                        }
                    }
                }
            }
        }
    }
}
