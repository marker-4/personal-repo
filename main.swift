import Foundation

// compile full project: swiftc (Get-ChildItem -Filter *.swift).Name -o RunningTracker.exe
var manager = RunManager()
if let run1 = Run(
    distance: 6.2,
    duration: 32.5,
    date: Date(),
    notes: "Easy recovery run"
) {
    manager.addRun(run1)
}

if let run2 = Run(
    distance: 3.1,
    duration: 25.0,
    date: Date(),
    notes: "Morning run"
) {
    manager.addRun(run2)
}

var menu = Menu(runManager: manager)
menu.start()
