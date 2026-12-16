import Foundation

struct RunManager {
    private var runs: [Run] = []        // arrée d'activités
    private let storage = RunStorage()  // donne accès au gestionnaire de stockage

    mutating func loadRuns() throws {
        runs = try storage.load()
    }

    func saveRuns() throws {
        try storage.save(runs: runs)
    }

    mutating func addRun(_ run: Run) throws {
        runs.append(run)
        try saveRuns()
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
            print("================================\n")

            print("Run #\(i + 1)")
            print("Distance: \(run.distance) miles")
            print("Time: \(run.formattedTime)")
            print("Pace: \(run.formattedPace)")
            
            formatter.dateStyle = .long

            print("Date: \(formatter.string(from: run.date))")
            print("Notes: \(run.notes)\n")

        }
    }

    mutating func removeRun(at: Int) throws {
        runs.remove(at: at)
        try saveRuns()
    }
}