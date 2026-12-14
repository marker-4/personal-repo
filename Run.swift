import Foundation

struct Run {

    var distance: Double
    var duration: Double
    var date: Date
    var notes: String

    var pace: Double {
    return duration / distance
    }

    var formattedPace: String {
        let totalSeconds = Int((pace * 60).rounded())
        let minutes = totalSeconds / 60
        let seconds = totalSeconds % 60
        
        return String(format: "%d:%02d min/mile", minutes, seconds)
    }

    init?(distance: Double, duration: Double, date: Date, notes: String) {
    guard distance > 0 else {
        return nil
    }

    guard duration > 0 else {
        return nil
    }
    
    self.distance = distance
    self.duration = duration
    self.date = date
    self.notes = notes
    }
}