import Foundation

struct Menu {
    var runManager: RunManager

    mutating func start() {
        var running = true

        while running {
            print("================================")
            print("\nRunning Manager")
            print("Select from the following (\"Quit\" to end):")

            print("1) Log a run")
            print("2) View running history")
            print("3) Get pace conversions")
            print("4) Get distance suggestion")
            print("\n================================")

            let choice = (readLine() ?? "").lowercased() // convert nil en "" s'il faut + s'occupe des maj/min
            

            switch choice {
            case "1":
                logRun()
            case "2":
                runManager.displayRuns()
            case "3":
                print(" Getting conversions...")
            case "quit", "q":
                print("Closing Running Management Tool.")
                running = false
            default:
                print("Invalid option. Did you mean to type \"Quit\"?")
            }
        }
    }

    mutating func logRun() {  
        print("Attempting to add run...")

        print("Enter distance (miles):")        // demande la distance de l'utilisateur
        let distInp = readLine() ?? ""
        guard let distance = Double(distInp) else {
        print("Invalid distance.")
        return
        }

        print("Enter time (minutes):")          // demande la durée de l'utilisateur
        let durInp = readLine() ?? ""
        guard let duration = Double(durInp) else {
            print("Invalid duration.")
            return
        }

        print("Enter date (YYYY-MM-DD):")       // demande la date de l'utilisateur
        let dateInp = readLine() ?? ""

        let formatter = DateFormatter()   
        formatter.dateFormat = "yyyy-MM-dd"     // préciser le format de la date
        guard let date = formatter.date(from: dateInp) else {
            print("Invalid date.")
            return
        }

        print("(Optional) Enter notes / title: ")        // demande des notes de l'utilisateur
        let notes = readLine() ?? ""

        if let newRun = Run(
            distance: distance,
            duration: duration,
            date: date,
            notes: notes

        ) {
            runManager.addRun(newRun)
            print("Run added!")
        }
    }

    mutating func removeRun(at index: Int) {    // appelle avec at, mais utilise index à l'intérieur de la fonction
        runManager.removeRun(at: index)
    }
}