pragma Singleton

import Quickshell
import Quickshell.Io

Singleton {
    id: niri

    property var workspaces: []

    Process {
        running: true
        command: ["niri", "msg", "-j", "event-stream"]
        stdout: SplitParser {
            onRead: d => {
                const event = JSON.parse(d);
                if (event.WorkspaceActivated) {
                    const {
                        id,
                        focused
                    } = event.WorkspaceActivated;
                    if (focused) {
                        for (const workspace of niri.workspaces) {
                            workspace.is_focused = false;
                        }
                        const active = niri.workspaces.find(w => w.id === id);
                        if (active) {
                            active.is_active = true;
                            active.is_focused = focused;

                            for (const workspace of niri.workspaces) {
                                if (workspace.id !== id && workspace.output === active.output) {
                                    workspace.is_active = false;
                                }
                            }
                        }
                        niri.workspacesChanged();
                    }
                }
                if (event.WorkspacesChanged) {
                    niri.workspaces = event.WorkspacesChanged.workspaces.sort((a, b) => a.id - b.id);
                }
            }
        }
    }

    function goto_workspace(id) {
        sh.exec({
            command: ["niri", "msg", "action", "focus-workspace", id]
        });
    }

    Process {
        id: sh
    }

    Process {
        running: true
        command: ["niri", "msg", "-j", "workspaces"]
        stdout: StdioCollector {
            onStreamFinished: () => {
                niri.workspaces = JSON.parse(this.text).sort((a, b) => a.id - b.id).filter(v => v.name !== null);
            }
        }
    }
}
