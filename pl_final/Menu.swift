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
            print("5) Remove a run")
            print("\n================================")

            let choice = (readLine() ?? "").lowercased() // convert nil en "" s'il faut + s'occupe des maj/min
            

            switch choice {
            case "1":
                logRun()
            case "2":
                runManager.displayRuns()
            case "3":
                print(" Getting conversions...")
            case "4":
                print("Getting run suggestion...")
            case "5":
                removeRun()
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
        print("\"q\" to cancel at any time!")
        print("Enter distance (miles):")        // demande la distance de l'utilisateur
        var distance: Double

        while true {
            let inp = readLine() ?? ""
            if inp == "q" {
                print("Cancelled run addition.")
                return
            }
            guard let val = Double(inp), val < 300, val > 0 else {
                print("Invalid distance, please try again!")
                continue
            }
            distance = val
            break
        }

        print("Enter time (minutes):")
        var duration: Double                // demande la durée de l'utilisateur
        while true {
            let inp = readLine() ?? ""
            if inp == "q" {
                print("Cancelled run addition.")
                return
            }
            guard let val = Double(inp), val < 4320, val > 0 else {
                print("Invalid time, please try again!")
                continue
            }
            duration = val
            break
        }
        
        print("Enter date (YYYY-MM-DD):")       // demande la date de l'utilisateur
        var date: Date
        
        while true {
            let inp = readLine() ?? ""
            if inp == "q" {
                print("Cancelled run addition.")
                return
            }

            let formatter = DateFormatter()   
            formatter.dateFormat = "yyyy-MM-dd"     // préciser le format de la date
            guard let val = formatter.date(from: inp) else {
                print("Invalid date, please try again!")
                continue
            }

            date = val
            break
        }

        print("(Optional) Enter notes / title: ")        // demande des notes de l'utilisateur
        let notes = readLine() ?? ""

        if let newRun = Run(
            distance: distance,
            duration: duration,
            date: date,
            notes: notes

        ) {
            do {
                try runManager.addRun(newRun)
                print("Run added!")
            } catch {
                print("Failed to add run: \(error)")
            }
        }
    }

    mutating func removeRun() {    // appelle avec at, mais utilise index à l'intérieur de la fonction
        print("Removing run...")
        let curNumRuns = runManager.getRuns().count
        var ind: Int

        while true {
            print("What run number would you like to remove? ")
            let runNumCh = readLine() ?? ""
            if runNumCh.lowercased() == "q" {
                print("Action cancelled.")
                return
            }
            guard let runNum = Int(runNumCh), runNum <= curNumRuns else {
                print("Invalid run number. Please try again!\n")
                continue
            }
            ind = runNum-1
            break
        }
        do {
            try runManager.removeRun(at: ind)
            print("Run removed successfully!")
        } catch {
            print("Failed to remove run: \(error)")
        }
    }
}