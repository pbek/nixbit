// Embedded Kwi terminal, loaded via a Loader in main.qml so that Nixbit keeps
// working with the plain text output view when the optional
// org.kde.kwi.terminal QML module is not installed
import QtQuick
import QtQuick.Controls
import org.kde.kwi.terminal as Kwi

Item {
    id: pane

    readonly property bool hasSession: terminal.session !== null
    readonly property var view: terminal.view
    property int scrollbackLines: -1
    property int currentRunId: -1

    signal copyAllRequested

    // Scrollback and screen as plain text, without the padding of blank cells and rows
    function outputText() {
        if (!terminal.session) {
            return "";
        }
        return terminal.session.historyText().replace(/[ \t]+$/gm, "").replace(/\s+$/, "");
    }

    function run(runId, program, args, workingDirectory, saveTerminalSnapshot) {
        reset();
        currentRunId = runId;

        var session = sessionComponent.createObject(pane, {
            executable: program,
            arguments: args,
            initialDirectory: workingDirectory,
            monitorSilence: saveTerminalSnapshot,
            silenceSeconds: 1,
            scrollbackLines: Math.min(Math.max(pane.scrollbackLines, -1), 100000)
        });

        // Without a raw transcript, look for a password prompt in the rendered
        // text once output settles, rather than reading the history on every update.
        if (saveTerminalSnapshot) {
            session.silenceDetected.connect(function () {
                var text = session.historyText().trim();
                processManager.terminalOutputSettled(runId, text.slice(text.lastIndexOf("\n") + 1));
            });
        }

        session.started.connect(function () {
            processManager.terminalCommandStarted(runId, session.processId);
        });
        session.exited.connect(function (code) {
            processManager.terminalCommandFinished(runId, code, session.historyText(), session.errorString);

            // Nothing useful is shown when the launch failed, so reveal the
            // error in the plain text output view instead
            if (session.state === Kwi.Session.Failed) {
                Qt.callLater(function () {
                    if (pane.currentRunId === runId) {
                        pane.reset();
                    }
                });
            }
        });

        terminal.session = session;
        terminal.forceActiveFocus();

        // A rejected launch doesn't emit exited(), report it ourselves
        if (!session.start() && !session.finished) {
            processManager.terminalCommandFinished(runId, 127, "", session.errorString || "Failed to start the terminal process");
            reset();
        }
    }

    function focusTerminal() {
        terminal.forceActiveFocus();
    }

    function closeSession(runId) {
        if (terminal.session && runId === currentRunId) {
            terminal.session.close();
        }
    }

    function reset() {
        var session = terminal.session;
        terminal.session = null;
        currentRunId = -1;
        if (session) {
            session.close();
            session.destroy();
        }
    }

    Component {
        id: sessionComponent
        Kwi.Session {}
    }

    Kwi.Terminal {
        id: terminal
        anchors.fill: parent

        // Kwi's bundled dark Breeze scheme, matching the dark plain text view
        Component.onCompleted: view.colorScheme = "dark"

        onContextMenuRequested: position => contextMenu.popup()
        onLinkActivated: url => Qt.openUrlExternally(url)
    }

    Menu {
        id: contextMenu

        MenuItem {
            action: Action {
                text: "Copy"
                icon.name: "edit-copy"
                shortcut: "Ctrl+Shift+C"
                enabled: pane.visible && pane.hasSession && terminal.view.hasSelection && (terminal.activeFocus || terminal.view.activeFocus || contextMenu.opened)
                onTriggered: terminal.view.copy()
            }
        }

        MenuItem {
            text: "Copy All Output"
            icon.name: "edit-copy"
            enabled: pane.hasSession
            onTriggered: pane.copyAllRequested()
        }

        MenuSeparator {}

        MenuItem {
            text: "Select All"
            icon.name: "edit-select-all"
            onTriggered: terminal.view.selectAll()
        }
    }
}
