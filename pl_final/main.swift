import Foundation

// compile full project: swiftc (Get-ChildItem -Filter *.swift).Name -o RunningTracker.exe
// this command is for me, on Windows

var manager = RunManager()

do {
    try manager.loadRuns()

    print("Loaded \(manager.getRuns().count) runs.")
    
    // du syntaxe important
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

var menu = Menu(runManager: manager)
menu.start()
