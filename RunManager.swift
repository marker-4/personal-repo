import Foundation

struct RunManager {
    private var runs: [Run] = []

    mutating func addRun(_ run: Run) {
        runs.append(run)

    }

    func getRuns() -> [Run] {
    runs
    }
    
    func displayRuns() {
        if runs.isEmpty {
            print("You have no runs logged yet!")
            return 
        }

        let formatter = DateFormatter()             // normalise les dates
        formatter.dateStyle = .long

        print("Showing running history...")
        for (i, run) in runs.enumerated() {         // donne accès à l'index et à la valeur
            print("================================")

            print("Run #\(i + 1)")
            print("Distance: \(run.distance) miles")
            print("Time: \(run.duration) minutes")
            print("Pace: \(run.formattedPace)")
            
            formatter.dateStyle = .long

            print("Date: \(formatter.string(from: run.date))")
            print("Notes: \(run.notes)\n")

        }
    }

    func removeRun(at: Int) {
        runs.remove(at: at)
    }
}