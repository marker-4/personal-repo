import Foundation

// compile full project: swiftc (Get-ChildItem -Filter *.swift).Name -o RunningTracker.exe
var manager = RunManager()

do {
    try manager.loadRuns()

    print("Loaded \(manager.getRuns().count) runs.")

    // if let run = Run(
    //     distance: 10,
    //     duration: 60,
    //     date: Date(),
    //     notes: "Anotha run"
    // ) {
    //     try manager.addRun(run)
    // }

} catch {
    print("Persistence error: \(error)")
}


// if let run1 = Run(
//     distance: 6.2,
//     duration: 32.5,
//     date: Date(),
//     notes: "Easy recovery run"
// ) {
//     manager.addRun(run1)
// }

// if let run2 = Run(
//     distance: 3.1,
//     duration: 25.0,
//     date: Date(),
//     notes: "Morning run"
// ) {
//     manager.addRun(run2)
// }

var menu = Menu(runManager: manager)
menu.start()
